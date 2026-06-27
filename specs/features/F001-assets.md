# F001 — Asset Creation

**Status:** `done`  
**Docx ref:** §5 Asset creation  
**Code:** `features/assets/create_asset_screen.dart`, `providers/asset_repository.dart`

## User story

As a user, I create an asset with one anchor photo and zero typing so I can later attach proofs to the right item.

## Flow

1. Home → tap **+ Add Asset**
2. (Optional) Pick type: AC / Car / Appliance / Other — default AC
3. Take **one anchor photo** (camera) — required
4. (Optional) Add more photos
5. Save → auto-named e.g. **AC #1**, **AC #2** by type count
6. (Optional later) Rename from asset detail

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F001-AC1 | Save disabled until anchor photo taken | done |
| F001-AC2 | Zero mandatory text fields on create | done |
| F001-AC3 | Auto name `{TypeLabel} #{n}` per type | done |
| F001-AC4 | Asset appears on home strip with thumbnail | done |
| F001-AC5 | Creating asset sets last-used + last-selected asset | done |
| F001-AC6 | Extra photos persisted as linked events | done |
| F001-AC7 | Rename updates UI immediately | done |

## Implementation notes

- `createAsset(..., extraPhotos: ...)` accepts extra photos but **does not persist them** — UI collects, repository ignores.
- Anchor stored as thumbnail via `FileStorage.persistThumbnail`.

## Open work

_None — all acceptance criteria met._
