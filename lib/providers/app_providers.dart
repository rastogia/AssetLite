import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/utils/file_storage.dart';
import 'asset_repository.dart';
import 'event_repository.dart';
import 'settings_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final fileStorageProvider = FutureProvider<FileStorage>((ref) async {
  return FileStorage.create();
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(databaseProvider));
});

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return EventRepository(
    ref.watch(databaseProvider),
    ref.watch(settingsRepositoryProvider),
  );
});

final assetRepositoryProvider = Provider<AssetRepository>((ref) {
  return AssetRepository(
    ref.watch(databaseProvider),
    ref.watch(settingsRepositoryProvider),
    ref.watch(eventRepositoryProvider),
  );
});

final activeAssetsProvider = StreamProvider((ref) {
  return ref.watch(assetRepositoryProvider).watchActiveAssets();
});

final archivedAssetsProvider = StreamProvider((ref) {
  return ref.watch(assetRepositoryProvider).watchArchivedAssets();
});

final assetByIdProvider = StreamProvider.family<Asset?, String>((ref, id) {
  return ref.watch(assetRepositoryProvider).watchAsset(id);
});

final unsortedCountProvider = StreamProvider<int>((ref) {
  return ref.watch(eventRepositoryProvider).watchUnsortedCount();
});

final unsortedEventsProvider = StreamProvider((ref) {
  return ref.watch(eventRepositoryProvider).watchUnsortedEvents();
});

final assetEventsProvider =
    StreamProvider.family<List<Event>, String>((ref, assetId) {
  return ref.watch(eventRepositoryProvider).watchEventsForAsset(assetId);
});

/// Runs retention cleanup on app startup (GAP-05).
final appBootstrapProvider = FutureProvider<void>((ref) async {
  await ref.read(eventRepositoryProvider).applyRetentionPolicy();
});
