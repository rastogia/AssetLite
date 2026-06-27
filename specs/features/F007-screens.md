# F007 — Screens (MVP)

**Status:** `partial` (export screen absent)  
**Docx ref:** §12 Screens

## Screen map

| # | Screen | Route / entry | Status |
|---|--------|---------------|--------|
| 1 | Home | `HomeScreen` | done |
| 2 | Asset Detail | `AssetDetailScreen(assetId)` | partial |
| 3 | Capture | `CaptureScreen` | done |
| 4 | Unsorted Inbox | `UnsortedInboxScreen` | partial |
| 5 | Settings | `SettingsScreen` | done |
| — | Create Asset | `CreateAssetScreen` | partial |
| — | Attach bottom sheet | modal | done |

## 1. Home

- [x] Asset strip (thumbnails + names + **+**)
- [x] Capture Service Proof
- [x] Capture Issue
- [x] Unsorted (count badge)
- [x] Settings icon

## 2. Asset Detail

- [x] Last service / last activity header
- [x] Timeline list
- [x] Filter chips: Service / Issue / Warranty / All
- [ ] Export (optional v1) — **deferred**
- [x] Rename (optional)

## 3. Capture

- [x] Photo / Upload / Voice (pick) / File
- [x] After save → attach bottom sheet (or auto-attach)

## 4. Unsorted Inbox

- [x] List + multi-select assign
- [~] Swipe assign — partial (see F004)

## 5. Settings

- [x] All toggles per F006
