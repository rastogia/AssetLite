import 'dart:io';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/app_constants.dart';
import '../core/database/app_database.dart';
import '../core/domain/event_logic.dart';
import '../core/utils/file_storage.dart';
import '../core/utils/hash_utils.dart';
import '../core/utils/location_service.dart';
import 'settings_repository.dart';

const _uuid = Uuid();

class EventRepository {
  EventRepository(this._db, this._settings, {LocationService? locationService})
      : _locationService = locationService ?? LocationService();

  final AppDatabase _db;
  final SettingsRepository _settings;
  final LocationService _locationService;

  Stream<int> watchUnsortedCount() async* {
    yield await _db.countUnsortedEvents();
    await for (final _ in _db.watchUnsortedEvents()) {
      yield await _db.countUnsortedEvents();
    }
  }

  Stream<List<Event>> watchUnsortedEvents() => _db.watchUnsortedEvents();

  Stream<List<Event>> watchEventsForAsset(String assetId) =>
      _db.watchEventsForAsset(assetId);

  Future<List<Attachment>> getAttachments(String eventId) =>
      _db.getAttachmentsForEvent(eventId);

  Future<Attachment?> getFirstAttachment(String eventId) =>
      _db.getFirstAttachment(eventId);

  Future<Event?> getEvent(String id) => _db.getEvent(id);

  Future<String?> getLastUsedAssetId() => _settings.getLastUsedAssetId();

  Future<String?> getLastSelectedAssetId() =>
      _settings.getLastSelectedAssetId();

  /// F004-GAP1: lastSelected ?? lastUsed for swipe assign.
  Future<String?> getSwipeAssignAssetId() async {
    final selected = await _settings.getLastSelectedAssetId();
    if (selected != null) return selected;
    return _settings.getLastUsedAssetId();
  }

  /// Creates an event with one attachment from a local file.
  Future<String> createEventFromFile({
    required File file,
    required AttachmentType attachmentType,
    String? mime,
    EventType? defaultEventType,
    bool inUnsorted = true,
  }) async {
    final storage = await FileStorage.create();
    final storedPath = await storage.persistAttachment(file);
    final storedFile = File(storedPath);
    final hash = await sha256File(storedFile);
    final size = await storedFile.length();
    final now = DateTime.now().millisecondsSinceEpoch;
    final eventId = _uuid.v4();
    final attachmentId = _uuid.v4();

    final locationEnabled = await _settings.getLocationCapture();
    final location = await _locationService.captureIfEnabled(locationEnabled);

    await _db.insertEvent(EventsCompanion.insert(
      id: eventId,
      createdTs: now,
      timezone: localTimezone(),
      locationLat: Value(location?.lat),
      locationLng: Value(location?.lng),
      locationAcc: Value(location?.acc),
      eventType: Value(defaultEventType?.name),
      inUnsorted: Value(inUnsorted),
    ));

    await _db.insertAttachment(AttachmentsCompanion.insert(
      id: attachmentId,
      eventId: eventId,
      createdTs: Value(now),
      type: attachmentType.name,
      mime: mime ?? _guessMime(storedPath),
      localPath: storedPath,
      sha256: hash,
      sizeBytes: size,
    ));

    return eventId;
  }

  /// F001-GAP1: Create photo event and link directly to asset (e.g. extra anchor photos).
  Future<void> createLinkedPhotoEvent({
    required String assetId,
    required File file,
    AttachmentType attachmentType = AttachmentType.photo,
  }) async {
    final eventId = await createEventFromFile(
      file: file,
      attachmentType: attachmentType,
      inUnsorted: false,
    );
    await attachToAsset(eventId: eventId, assetId: assetId);
  }

  /// Attach event to asset; clears unsorted flag.
  Future<void> attachToAsset({
    required String eventId,
    required String assetId,
    EventType? eventType,
  }) async {
    final exists = await _db.linkExists(assetId, eventId);
    if (!exists) {
      await _db.insertLink(AssetEventLinksCompanion.insert(
        assetId: assetId,
        eventId: eventId,
        linkedTs: DateTime.now().millisecondsSinceEpoch,
      ));
    }

    await _db.updateEvent(
      eventId,
      EventsCompanion(
        inUnsorted: const Value(false),
        eventType: eventType != null ? Value(eventType.name) : const Value.absent(),
      ),
    );

    await _settings.setLastUsedAssetId(assetId);
    await _settings.setLastSelectedAssetId(assetId);
  }

  Future<void> leaveUnsorted(String eventId) async {
    await _db.updateEvent(
      eventId,
      const EventsCompanion(inUnsorted: Value(true)),
    );
  }

  Future<bool> handlePostCaptureAttach({
    required String eventId,
    EventType? eventType,
  }) async {
    final autoAttach = await _settings.getAutoAttach();
    final prompt = await _settings.getPromptOnCapture();
    final lastUsed = await _settings.getLastUsedAssetId();

    if (autoAttach && !prompt && lastUsed != null) {
      await attachToAsset(
        eventId: eventId,
        assetId: lastUsed,
        eventType: eventType,
      );
      return true;
    }
    return false;
  }

  Future<bool> shouldShowAttachSheet() async {
    final autoAttach = await _settings.getAutoAttach();
    final prompt = await _settings.getPromptOnCapture();
    return !autoAttach || prompt || await _settings.getLastUsedAssetId() == null;
  }

  Future<String?> getSuggestedAssetId() => _settings.getLastUsedAssetId();

  Future<void> batchAssignToAsset({
    required List<String> eventIds,
    required String assetId,
  }) async {
    for (final eventId in eventIds) {
      await attachToAsset(eventId: eventId, assetId: assetId);
    }
  }

  Future<LastDateResult?> getLastDateForAsset(String assetId) async {
    final rows = await _db.getLinkedEventsForAsset(assetId);
    final views = rows
        .map((r) => LinkedEventView(
              eventId: r.eventId,
              createdTs: r.createdTs,
              eventType: r.eventType != null
                  ? EventType.values.byName(r.eventType!)
                  : null,
            ))
        .toList();
    return computeLastDate(views);
  }

  Future<void> deleteAllData() async {
    final storage = await FileStorage.create();
    await _db.deleteAllData();
    await storage.deleteAll();
  }

  Future<void> applyRetentionPolicy() async {
    final retention = await _settings.getRetention();
    final days = retention.days;
    if (days == null) return;

    final cutoff = DateTime.now()
        .subtract(Duration(days: days))
        .millisecondsSinceEpoch;
    final paths = await _db.getAttachmentPathsBeforeCutoff(cutoff);
    await _db.applyRetention(days);

    final storage = await FileStorage.create();
    for (final path in paths) {
      await storage.deleteFile(path);
    }
  }

  String _guessMime(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
      return 'image/jpeg';
    }
    if (lower.endsWith('.pdf')) return 'application/pdf';
    if (lower.endsWith('.mp3')) return 'audio/mpeg';
    if (lower.endsWith('.m4a')) return 'audio/mp4';
    if (lower.endsWith('.wav')) return 'audio/wav';
    return 'application/octet-stream';
  }
}
