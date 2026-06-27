/// Application-wide constants and enum string values stored in SQLite.
library;

enum AssetType { ac, car, appliance, other }

enum EventType { service, repair, purchase, warranty, issue, other }

enum AttachmentType { photo, screenshot, audio, file }

enum RetentionOption { days7, days14, days30, forever }

extension AssetTypeLabel on AssetType {
  String get label => switch (this) {
        AssetType.ac => 'AC',
        AssetType.car => 'Car',
        AssetType.appliance => 'Appliance',
        AssetType.other => 'Other',
      };

  String get iconName => name;
}

extension EventTypeLabel on EventType {
  String get label => switch (this) {
        EventType.service => 'Service',
        EventType.repair => 'Repair',
        EventType.purchase => 'Purchase',
        EventType.warranty => 'Warranty',
        EventType.issue => 'Issue',
        EventType.other => 'Other',
      };
}

class SettingsKeys {
  static const autoAttach = 'auto_attach';
  static const promptOnCapture = 'prompt_on_capture';
  static const retention = 'retention';
  static const locationCapture = 'location_capture';
  static const lastUsedAssetId = 'last_used_asset_id';
  static const lastSelectedAssetId = 'last_selected_asset_id';
}

extension RetentionOptionExt on RetentionOption {
  String get storageValue => switch (this) {
        RetentionOption.days7 => '7',
        RetentionOption.days14 => '14',
        RetentionOption.days30 => '30',
        RetentionOption.forever => 'forever',
      };

  static RetentionOption fromStorage(String? value) => switch (value) {
        '7' => RetentionOption.days7,
        '14' => RetentionOption.days14,
        '30' => RetentionOption.days30,
        _ => RetentionOption.forever,
      };

  int? get days => switch (this) {
        RetentionOption.days7 => 7,
        RetentionOption.days14 => 14,
        RetentionOption.days30 => 30,
        RetentionOption.forever => null,
      };

  String get label => switch (this) {
        RetentionOption.days7 => '7 days',
        RetentionOption.days14 => '14 days',
        RetentionOption.days30 => '30 days',
        RetentionOption.forever => 'Forever',
      };
}
