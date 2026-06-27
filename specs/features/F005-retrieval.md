# F005 — Retrieval (Asset Detail)

**Status:** `done` · PDF export `deferred`  
**Docx ref:** §7 Retrieval, §12 Asset Detail  
**Code:** `features/assets/asset_detail_screen.dart`, `core/domain/event_logic.dart`

## User story

I open an asset and instantly see when it was last serviced and browse proof timeline.

## Header — last date logic

Pure function `computeLastDate(linkedEvents)`:

1. If any linked event has `event_type == service` → label **“Last service”**, date = newest SERVICE event
2. Else → label **“Last activity”**, date = newest linked event

## Timeline

- All linked events, newest first
- Filter chips: **All**, **Service**, **Issue**, **Warranty** (docx also mentions Repair/Purchase — not in filter UI)
- Row: thumbnail (if image), event type label, timestamp

## Optional (v1 docx)

- [ ] Export timeline as PDF — **deferred** (F007 export button absent)

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F005-AC1 | Last service from latest SERVICE event | done |
| F005-AC2 | Fallback to last activity | done |
| F005-AC3 | Timeline sorted newest first | done |
| F005-AC4 | Filter chips work | done |
| F005-AC5 | Unit tests for computeLastDate | done (`test/event_logic_test.dart`) |
| F005-AC6 | Tap event to view PDF/audio/full image | missing |
| F005-AC7 | PDF export | deferred |

## Open work

- [ ] F005-GAP1: Event detail viewer (image fullscreen, PDF via open_file, audio player)
- [ ] F005-GAP2: Add Repair / Purchase filter chips per docx
- [ ] F005-GAP3: PDF export feature spec (new F009 when prioritized)
