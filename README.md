# AssetLite

Offline-first Flutter app for tracking asset service proofs (AC, car, appliances) with zero mandatory typing.

## Features

- **Asset anchors** — Create assets with a one-time photo (auto-named e.g. "AC #1")
- **Fast capture** — Photo, gallery upload, PDF/file, or audio; attach in 0–1 taps
- **Auto-attach** — Optionally attach to last-used asset with no prompts
- **Unsorted inbox** — Batch-assign receipts via swipe or multi-select
- **Last service date** — Asset detail shows latest SERVICE event, or last activity
- **Privacy-first** — No login, no network, no analytics; no `INTERNET` permission

## Stack

- Flutter + Riverpod
- Drift (SQLite) + sqlite3_flutter_libs
- image_picker, file_picker, crypto (SHA-256)

## Spec-driven development

Product specs live in [`specs/`](specs/README.md). Read specs before implementing features; update [`specs/IMPLEMENTATION_STATUS.md`](specs/IMPLEMENTATION_STATUS.md) when done.

**v1 status:** Core MVP implemented (~85%). See gap register for remaining items vs Build Spec v1 docx.

## Getting started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Project structure

```
lib/
  core/           # Database, constants, pure logic
  features/       # Home, assets, capture, inbox, settings
  providers/      # Riverpod providers and repositories
  shared/         # Common widgets
```

## Settings

- Auto-attach to last used asset
- Prompt on capture (attach bottom sheet)
- Retention: 7 / 14 / 30 days / Forever
- Delete all data (wipes DB + local files)

## Tests

```bash
flutter test
```

Unit tests cover last-service computation and link validation logic.

## Android permissions

- Camera (capture)
- Media/files (gallery & file picker via system picker)
- **Not requested:** INTERNET, accessibility, contacts, SMS

## Acceptance criteria (v1)

See full checklist: [`specs/acceptance/AC-v1.md`](specs/acceptance/AC-v1.md)

| Criteria | Status |
|----------|--------|
| Create asset with 1 photo, zero typing | ✓ |
| Attach to last used asset in ≤1 tap | ✓ |
| Auto-attach with 0 taps when enabled | ✓ |
| Unsorted inbox with swipe + multi-select | ✓ |
| Last service / last activity on asset detail | ✓ |
| No INTERNET permission | ✓ |
| Delete all wipes DB and files | ✓ |
