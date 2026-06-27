# F004 — Unsorted Inbox

**Status:** `done`  
**Docx ref:** §8 Unsorted inbox  
**Code:** `features/inbox/unsorted_inbox_screen.dart`

## User story

I batch-assign many receipts to an asset without typing — swipe or multi-select.

## UI

- List events **newest first**
- Large thumbnail + date per row
- Home shows unsorted **count** badge

## Batch assign (no typing)

### Swipe actions (docx)

| Gesture | Spec behavior | Current behavior | Status |
|---------|---------------|------------------|--------|
| Swipe right | Assign to **last selected asset** (e.g. AC #1) | Uses `lastSelectedAssetId` | partial |
| Swipe left | Skip | UI shown; dismiss returns false | **missing** |

### Multi-select

1. Toggle checklist mode
2. Select multiple events
3. Tap link icon → pick asset from sheet → assign all
4. Sets `lastSelectedAssetId` for future swipes

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F004-AC1 | Newest-first list with thumbnail + date | done |
| F004-AC2 | Multi-select batch assign | done |
| F004-AC3 | Swipe right assigns to last selected asset | partial |
| F004-AC4 | Swipe right works after first asset create (uses last-used) | **missing** |
| F004-AC5 | Swipe left skip | missing |
| F004-AC6 | Assign 20 events in ≤30s (manual QA) | partial (multi-select OK; swipe fragile) |

## Known gap (spec vs code)

Docx says swipe assigns to “last selected asset (e.g. AC #1)”. After creating AC #1, `lastUsedAssetId` is set but swipe reads `lastSelectedAssetId` — only aligned after batch assign or attach. **Fix:** swipe should fall back to `lastUsedAssetId`.

## Open work

- [ ] F004-GAP1: `_swipeAssign` → `lastSelected ?? lastUsed`
- [ ] F004-GAP2: Implement swipe-left skip (dismiss without assign)
- [ ] F004-GAP3: Align subtitle copy with actual behavior until fixed
