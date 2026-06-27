import 'dart:io';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/app_constants.dart';
import '../core/database/app_database.dart';
import '../core/utils/file_storage.dart';
import '../core/utils/hash_utils.dart';
import 'event_repository.dart';
import 'settings_repository.dart';

const _uuid = Uuid();

class AssetRepository {
  AssetRepository(
    this._db,
    this._settings,
    this._events,
  );

  final AppDatabase _db;
  final SettingsRepository _settings;
  final EventRepository _events;

  Stream<List<Asset>> watchActiveAssets() => _db.watchActiveAssets();

  Stream<List<Asset>> watchArchivedAssets() => _db.watchArchivedAssets();

  Stream<Asset?> watchAsset(String id) => _db.watchAsset(id);

  Future<Asset?> getAsset(String id) => _db.getAsset(id);

  Future<String> createAsset({
    required AssetType type,
    required File anchorPhoto,
    List<File> extraPhotos = const [],
  }) async {
    final storage = await FileStorage.create();
    final thumbPath = await storage.persistThumbnail(anchorPhoto);
    final hash = await sha256File(anchorPhoto);
    final now = DateTime.now().millisecondsSinceEpoch;
    final count = await _db.countAssetsByType(type.name);
    final displayName = '${type.label} #${count + 1}';
    final id = _uuid.v4();

    await _db.insertAsset(AssetsCompanion.insert(
      id: id,
      createdTs: now,
      updatedTs: now,
      displayName: displayName,
      type: type.name,
      anchorThumbPath: thumbPath,
      anchorHash: hash,
    ));

    for (final photo in extraPhotos) {
      await _events.createLinkedPhotoEvent(assetId: id, file: photo);
    }

    await _settings.setLastUsedAssetId(id);
    await _settings.setLastSelectedAssetId(id);
    return id;
  }

  Future<void> renameAsset(String id, String name) async {
    await _db.updateAsset(
      id,
      AssetsCompanion(
        displayName: Value(name),
        updatedTs: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> archiveAsset(String id) => _db.setAssetArchived(id, true);

  Future<void> unarchiveAsset(String id) => _db.setAssetArchived(id, false);
}
