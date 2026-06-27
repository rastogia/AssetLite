# F006 — Settings

**Status:** `done`  
**Docx ref:** §12 Settings  
**Code:** `features/settings/settings_screen.dart`, `providers/settings_repository.dart`

## Settings

| Setting | Key | Default | Status |
|---------|-----|---------|--------|
| Auto-attach to last used asset | `auto_attach` | true | done |
| Prompt on capture (attach sheet) | `prompt_on_capture` | true | done |
| Retention | `retention` | forever | partial |
| Delete all data | — | — | done |

### Retention options

- 7 days / 14 days / 30 days / Forever

**Spec:** Old events beyond retention window are removed.

**Current behavior:**
- Runs when user **changes** retention radio (not on app launch)
- Deletes DB rows only — **orphan attachment files may remain**

## Delete all data

Must:
1. Delete all DB tables (assets, events, attachments, links, settings)
2. Delete all files under app managed storage directory

Confirmation dialog required before wipe.

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F006-AC1 | Auto-attach toggle persists | done |
| F006-AC2 | Prompt-on-capture toggle persists | done |
| F006-AC3 | Retention options 7/14/30/forever | done |
| F006-AC4 | Delete all wipes DB + files | done |
| F006-AC5 | Retention deletes attachment files from disk | **missing** |
| F006-AC6 | Retention runs on app startup | **missing** |

## Open work

- [ ] F006-GAP1: Before deleting events in `applyRetention`, delete attachment files via `FileStorage`
- [ ] F006-GAP2: Call `applyRetentionPolicy()` on app init in `main.dart`
