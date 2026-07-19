# AssetLite — Spec-Driven Development

This folder is the **source of truth** for product behavior. Code should follow specs; when behavior changes, update the spec first (or in the same PR).

## How to use

1. **Before building** — Read the relevant feature spec under `features/`.
2. **While building** — Implement against acceptance criteria; link spec IDs in commit messages (e.g. `feat(F003): swipe assign uses last-used asset`).
3. **After building** — Update `IMPLEMENTATION_STATUS.md` and the feature spec's `status` field.
4. **Reviewing** — Check implementation against spec, not against memory of the docx.

## Spec index

| ID | Document | Summary |
|----|----------|---------|
| — | [00-overview.md](00-overview.md) | Goals, non-goals, UX constraints |
| — | [2026-07-19-assetlite-logo-design.md](2026-07-19-assetlite-logo-design.md) | Launcher logo (shield + A) design |
| — | [01-architecture.md](01-architecture.md) | Stack, modules, privacy |
| — | [02-data-model.md](02-data-model.md) | Drift schema, enums, capture fields |
| F001 | [features/F001-assets.md](features/F001-assets.md) | Asset creation (anchor photo) |
| F002 | [features/F002-event-capture.md](features/F002-event-capture.md) | Event capture + attachments |
| F003 | [features/F003-attach-flow.md](features/F003-attach-flow.md) | Attach sheet + auto-attach |
| F004 | [features/F004-unsorted-inbox.md](features/F004-unsorted-inbox.md) | Inbox, swipe, batch assign |
| F005 | [features/F005-retrieval.md](features/F005-retrieval.md) | Last service / timeline |
| F006 | [features/F006-settings.md](features/F006-settings.md) | Settings + delete all + retention |
| F007 | [features/F007-screens.md](features/F007-screens.md) | Screen map (MVP) |
| F008 | [features/F008-permissions-privacy.md](features/F008-permissions-privacy.md) | Android permissions |
| — | [acceptance/AC-v1.md](acceptance/AC-v1.md) | v1 acceptance test checklist |
| — | [IMPLEMENTATION_STATUS.md](IMPLEMENTATION_STATUS.md) | Live gap matrix vs code |
| — | [backlog/v2.md](backlog/v2.md) | Deferred / v2 items |

## Status legend

| Status | Meaning |
|--------|---------|
| `done` | Meets spec; no known gaps |
| `partial` | Core flow works; known gaps listed |
| `missing` | Not implemented |
| `deferred` | Explicitly out of v1 scope |

## Source documents

- **Primary:** `AssetLite-Offline_Build_Spec_v1.docx` (product owner spec)
- **Secondary:** Current codebase audit (2026-05-31)
