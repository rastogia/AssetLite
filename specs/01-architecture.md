# 01 — Architecture

**Status:** `done` (core) · PDF export `deferred`

## Stack (required)

| Layer | Package / choice |
|-------|------------------|
| UI | Flutter (Material 3) |
| State | `flutter_riverpod` |
| DB | `drift` + `sqlite3_flutter_libs` |
| Files | `path_provider`, local app documents dir |
| Capture | `image_picker`, `file_picker` |
| Hashing | `crypto` (SHA-256) |
| IDs | `uuid` |
| Dates | `intl` |

## Optional v1 (docx)

| Feature | Package | Status |
|---------|---------|--------|
| PDF export | `pdf` + `printing` | `deferred` |

## Module layout

```
lib/
  main.dart, app.dart
  core/
    constants/     # enums, settings keys
    database/      # Drift tables + AppDatabase
    domain/        # pure logic (event_logic.dart)
    utils/         # file storage, hashing
  features/
    home/
    assets/        # create + detail
    capture/       # capture + attach sheet
    inbox/
    settings/
  providers/       # repositories + Riverpod providers
  shared/widgets/
```

## Privacy architecture

- All data stored locally: SQLite + app documents directory
- **No** `INTERNET` permission in release `AndroidManifest.xml`
- **No** analytics SDKs
- **No** authentication layer
- Delete-all must wipe DB **and** attachment files (see F006)

## Code ↔ spec traceability

| Spec | Primary code |
|------|----------------|
| F001 | `providers/asset_repository.dart`, `features/assets/create_asset_screen.dart` |
| F002 | `providers/event_repository.dart`, `features/capture/capture_screen.dart` |
| F003 | `features/capture/attach_bottom_sheet.dart`, `event_repository.handlePostCaptureAttach` |
| F004 | `features/inbox/unsorted_inbox_screen.dart` |
| F005 | `core/domain/event_logic.dart`, `features/assets/asset_detail_screen.dart` |
| F006 | `features/settings/settings_screen.dart`, `providers/settings_repository.dart` |
