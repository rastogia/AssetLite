import '../core/constants/app_constants.dart';
import '../core/database/app_database.dart';

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Future<bool> getAutoAttach() =>
      _db.getBoolSetting(SettingsKeys.autoAttach, defaultValue: true);

  Future<void> setAutoAttach(bool value) =>
      _db.setBoolSetting(SettingsKeys.autoAttach, value);

  Future<bool> getPromptOnCapture() =>
      _db.getBoolSetting(SettingsKeys.promptOnCapture, defaultValue: true);

  Future<void> setPromptOnCapture(bool value) =>
      _db.setBoolSetting(SettingsKeys.promptOnCapture, value);

  Future<bool> getLocationCapture() =>
      _db.getBoolSetting(SettingsKeys.locationCapture, defaultValue: false);

  Future<void> setLocationCapture(bool value) =>
      _db.setBoolSetting(SettingsKeys.locationCapture, value);

  Future<RetentionOption> getRetention() async {
    final value = await _db.getSetting(SettingsKeys.retention);
    return RetentionOptionExt.fromStorage(value);
  }

  Future<void> setRetention(RetentionOption option) =>
      _db.setSetting(SettingsKeys.retention, option.storageValue);

  Future<String?> getLastUsedAssetId() =>
      _db.getSetting(SettingsKeys.lastUsedAssetId);

  Future<void> setLastUsedAssetId(String assetId) =>
      _db.setSetting(SettingsKeys.lastUsedAssetId, assetId);

  Future<String?> getLastSelectedAssetId() =>
      _db.getSetting(SettingsKeys.lastSelectedAssetId);

  Future<void> setLastSelectedAssetId(String assetId) =>
      _db.setSetting(SettingsKeys.lastSelectedAssetId, assetId);
}
