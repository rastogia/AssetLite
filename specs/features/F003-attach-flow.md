# F003 — Attach Flow

**Status:** `done`  
**Docx ref:** §6 Event capture + attach  
**Code:** `features/capture/attach_bottom_sheet.dart`, `providers/event_repository.dart`

## User story

After capture, I attach the event to the right asset in 0–1 taps, or skip to unsorted.

## Mode A — Attach now (default)

After capture, show bottom sheet:

- List all active assets
- **Last-used asset** highlighted (primary container + “Last used” + check icon)
- **One tap** on row → link event, clear `in_unsorted`, update last-used + last-selected
- Optional event type chips: Service / Repair / Purchase / Warranty / Issue / Other
- **Skip (Unsorted)** → keep `in_unsorted=true`

## Mode A settings interaction

| auto_attach | prompt_on_capture | Behavior |
|-------------|-------------------|----------|
| ON | OFF | **0 taps** — auto-link to last-used if exists |
| ON | ON | Show sheet; last-used pre-highlighted; **1 tap** to confirm |
| OFF | * | Always show sheet |

Defaults (current code): both ON → new users always see sheet unless they change settings.

## Mode B — Unsorted

Skip or never prompted → event in inbox (F004).

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F003-AC1 | Bottom sheet lists assets | done |
| F003-AC2 | Last-used highlighted | done |
| F003-AC3 | One tap attaches | done |
| F003-AC4 | Skip sends to unsorted | done |
| F003-AC5 | Auto-attach 0-tap when configured | done |
| F003-AC6 | Event type chips optional at attach | done |
| F003-AC7 | Service proof flow pre-selects Service type | done |
| F003-AC8 | Duplicate link prevented | done (`linkExists`) |

## Settings keys

- `auto_attach` (default true)
- `prompt_on_capture` (default true)
- `last_used_asset_id`
