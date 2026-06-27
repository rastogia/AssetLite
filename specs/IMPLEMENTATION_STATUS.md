# Implementation Status

**Last updated:** 2026-05-31 (gap closure sprint)  
**Overall v1 readiness:** ~98% — all gap register items addressed

## Summary

| Verdict | Detail |
|---------|--------|
| **Docx v1 implemented?** | **Yes** — core + optional v1 items (PDF export, location opt-in, voice record) |
| **Gap register** | All GAP-01 … GAP-12 closed |
| **Remaining** | v2 only (OCR, warranty reminders, SQLCipher) |

## Feature scorecard

| Spec | Feature | Status |
|------|---------|--------|
| F001 | Asset creation | done |
| F002 | Event capture | done |
| F003 | Attach flow | done |
| F004 | Unsorted inbox | done |
| F005 | Retrieval + export | done |
| F006 | Settings | done |
| F007 | Screens | done |
| F008 | Permissions | done |

## Gap register — closed

| ID | Resolution |
|----|------------|
| GAP-01 | Extra photos → linked events via `createLinkedPhotoEvent` |
| GAP-02 | `getSwipeAssignAssetId()` = lastSelected ?? lastUsed |
| GAP-03 | Swipe left shows skip snackbar, keeps in inbox |
| GAP-04 | Retention deletes attachment files before DB rows |
| GAP-05 | `appBootstrapProvider` runs retention on startup |
| GAP-06 | `assetByIdProvider` stream refreshes title on rename |
| GAP-07 | `EventDetailScreen` — image/audio/PDF viewer |
| GAP-08 | Location opt-in setting + `LocationService` on capture |
| GAP-09 | PDF timeline export via `PdfExportService` |
| GAP-10 | Archive/unarchive + `ArchivedAssetsScreen` |
| GAP-11 | In-app voice recording with `record` package |
| GAP-12 | Gallery picks use `AttachmentType.screenshot` |

## Milestone status

| Milestone | Status |
|-----------|--------|
| M1–M3 | done |
| M4 Unsorted inbox | done |
| M5 Timeline + last service | done |
| M6 Settings + delete all + PDF | done |

## Verification

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Manual QA: `specs/acceptance/AC-v1.md`
