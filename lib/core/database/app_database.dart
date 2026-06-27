import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Assets,
  Events,
  Attachments,
  AssetEventLinks,
  Settings,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  // --- Assets ---

  Stream<List<Asset>> watchActiveAssets() {
    return (select(assets)..where((a) => a.archived.equals(false)))
        .watch()
        .map((rows) => rows
          ..sort((a, b) => a.createdTs.compareTo(b.createdTs)));
  }

  Future<List<Asset>> getActiveAssets() {
    return (select(assets)..where((a) => a.archived.equals(false))).get();
  }

  Future<Asset?> getAsset(String id) {
    return (select(assets)..where((a) => a.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertAsset(AssetsCompanion entry) => into(assets).insert(entry);

  Future<void> updateAsset(String id, AssetsCompanion entry) {
    return (update(assets)..where((a) => a.id.equals(id))).write(entry);
  }

  Future<int> countAssetsByType(String type) async {
    final rows = await (select(assets)
          ..where((a) => a.type.equals(type) & a.archived.equals(false)))
        .get();
    return rows.length;
  }

  Stream<Asset?> watchAsset(String id) {
    return (select(assets)..where((a) => a.id.equals(id)))
        .watchSingleOrNull();
  }

  Stream<List<Asset>> watchArchivedAssets() {
    return (select(assets)..where((a) => a.archived.equals(true)))
        .watch()
        .map((rows) => rows..sort((a, b) => b.updatedTs.compareTo(a.updatedTs)));
  }

  Future<void> setAssetArchived(String id, bool archived) async {
    await updateAsset(
      id,
      AssetsCompanion(
        archived: Value(archived),
        updatedTs: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  /// Returns local file paths for attachments on events older than [cutoffMs].
  Future<List<String>> getAttachmentPathsBeforeCutoff(int cutoffMs) async {
    final oldEvents = await (select(events)
          ..where((e) => e.createdTs.isSmallerThanValue(cutoffMs)))
        .get();
    if (oldEvents.isEmpty) return [];
    final paths = <String>[];
    for (final event in oldEvents) {
      final atts = await getAttachmentsForEvent(event.id);
      paths.addAll(atts.map((a) => a.localPath));
    }
    return paths;
  }

  // --- Events ---

  Stream<List<Event>> watchUnsortedEvents() {
    return (select(events)..where((e) => e.inUnsorted.equals(true)))
        .watch()
        .map((rows) => rows..sort((a, b) => b.createdTs.compareTo(a.createdTs)));
  }

  Future<int> countUnsortedEvents() async {
    final rows =
        await (select(events)..where((e) => e.inUnsorted.equals(true))).get();
    return rows.length;
  }

  Future<Event?> getEvent(String id) {
    return (select(events)..where((e) => e.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertEvent(EventsCompanion entry) => into(events).insert(entry);

  Future<void> updateEvent(String id, EventsCompanion entry) {
    return (update(events)..where((e) => e.id.equals(id))).write(entry);
  }

  Future<List<Event>> getEventsForAsset(String assetId) async {
    final links = await (select(assetEventLinks)
          ..where((l) => l.assetId.equals(assetId)))
        .get();
    if (links.isEmpty) return [];
    final ids = links.map((l) => l.eventId).toSet();
    final rows = await select(events).get();
    return rows
        .where((e) => ids.contains(e.id))
        .toList()
      ..sort((a, b) => b.createdTs.compareTo(a.createdTs));
  }

  Stream<List<Event>> watchEventsForAsset(String assetId) {
    return select(assetEventLinks)
        .watch()
        .asyncMap((_) => getEventsForAsset(assetId));
  }

  // --- Attachments ---

  Future<int> insertAttachment(AttachmentsCompanion entry) =>
      into(attachments).insert(entry);

  Future<List<Attachment>> getAttachmentsForEvent(String eventId) {
    return (select(attachments)..where((a) => a.eventId.equals(eventId))).get();
  }

  Future<Attachment?> getFirstAttachment(String eventId) async {
    final rows = await getAttachmentsForEvent(eventId);
    return rows.isEmpty ? null : rows.first;
  }

  Future<List<Attachment>> getAllAttachments() => select(attachments).get();

  // --- Links ---

  Future<int> insertLink(AssetEventLinksCompanion entry) =>
      into(assetEventLinks).insert(entry);

  Future<bool> linkExists(String assetId, String eventId) async {
    final row = await (select(assetEventLinks)
          ..where(
              (l) => l.assetId.equals(assetId) & l.eventId.equals(eventId)))
        .getSingleOrNull();
    return row != null;
  }

  Future<List<AssetEventLink>> getLinksForEvent(String eventId) {
    return (select(assetEventLinks)..where((l) => l.eventId.equals(eventId)))
        .get();
  }

  Future<List<LinkedEventViewRow>> getLinkedEventsForAsset(String assetId) async {
    final eventRows = await getEventsForAsset(assetId);
    return eventRows
        .map((e) => LinkedEventViewRow(
              eventId: e.id,
              createdTs: e.createdTs,
              eventType: e.eventType,
            ))
        .toList();
  }

  // --- Settings ---

  Future<String?> getSetting(String key) async {
    final row =
        await (select(settings)..where((s) => s.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) async {
    await into(settings).insertOnConflictUpdate(
      SettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<bool> getBoolSetting(String key, {bool defaultValue = false}) async {
    final value = await getSetting(key);
    if (value == null) return defaultValue;
    return value == 'true';
  }

  Future<void> setBoolSetting(String key, bool value) =>
      setSetting(key, value.toString());

  // --- Maintenance ---

  Future<void> deleteAllData() async {
    await delete(assetEventLinks).go();
    await delete(attachments).go();
    await delete(events).go();
    await delete(assets).go();
    await delete(settings).go();
  }

  Future<void> applyRetention(int retentionDays) async {
    final cutoff = DateTime.now()
        .subtract(Duration(days: retentionDays))
        .millisecondsSinceEpoch;
    final oldEvents = await (select(events)
          ..where((e) => e.createdTs.isSmallerThanValue(cutoff)))
        .get();
    for (final event in oldEvents) {
      await (delete(assetEventLinks)..where((l) => l.eventId.equals(event.id)))
          .go();
      await (delete(attachments)..where((a) => a.eventId.equals(event.id))).go();
      await (delete(events)..where((e) => e.id.equals(event.id))).go();
    }
  }
}

class LinkedEventViewRow {
  LinkedEventViewRow({
    required this.eventId,
    required this.createdTs,
    this.eventType,
  });

  final String eventId;
  final int createdTs;
  final String? eventType;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'assetlite.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
