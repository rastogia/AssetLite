# 02 — Data Model

**Status:** `partial` — schema complete; location, archive, extra-photos not fully wired

## Tables (Drift)

Implementation: `lib/core/database/tables.dart`, `app_database.dart`

### assets

| Column | Type | Notes |
|--------|------|-------|
| id | TEXT PK | UUID |
| created_ts | INT | ms epoch |
| updated_ts | INT | ms epoch |
| display_name | TEXT | Auto: "AC #1", "Car #2" |
| type | TEXT | `ac` \| `car` \| `appliance` \| `other` |
| anchor_thumb_path | TEXT | Local thumbnail path |
| anchor_hash | TEXT | SHA-256 of anchor |
| archived | BOOL | Default false — **no archive UI yet** |

### events

| Column | Type | Notes |
|--------|------|-------|
| id | TEXT PK | UUID |
| created_ts | INT | ms epoch |
| timezone | TEXT | Device TZ name at capture |
| location_lat/lng/acc | REAL nullable | **Optional v1 — not captured yet** |
| event_type | TEXT nullable | service, repair, purchase, warranty, issue, other |
| in_unsorted | BOOL | true until linked to asset |

### attachments

| Column | Type | Notes |
|--------|------|-------|
| id | TEXT PK | UUID |
| event_id | TEXT FK → events | |
| created_ts | INT nullable | |
| type | TEXT | photo, screenshot, audio, file |
| mime | TEXT | |
| local_path | TEXT | Managed under app documents |
| sha256 | TEXT | |
| size_bytes | INT | |

### asset_event_links

| Column | Type | Notes |
|--------|------|-------|
| asset_id | TEXT FK | |
| event_id | TEXT FK | |
| linked_ts | INT | PK (asset_id, event_id) |

### settings

| Column | Type | Notes |
|--------|------|-------|
| key | TEXT PK | See F006 |
| value | TEXT | |

## Event capture payload (docx §4)

### Always captured

- [x] event_id
- [x] created_timestamp
- [x] timezone
- [x] attachments[] with: type, local_path, created_ts, sha256, mime, size

### Optional (permissions)

- [ ] location (coarse) + accuracy — **deferred**

### Never captured (v1)

- [x] No vendor name
- [x] No OCR text
- [x] No mandatory tags/notes

## Enums

Defined in `lib/core/constants/app_constants.dart`:

- `AssetType`: ac, car, appliance, other
- `EventType`: service, repair, purchase, warranty, issue, other
- `AttachmentType`: photo, screenshot, audio, file

### Known enum gaps

| Enum value | Status |
|------------|--------|
| screenshot | Defined but gallery capture uses `photo` |
| archived assets | Column exists; no UI |
