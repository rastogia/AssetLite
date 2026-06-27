# F008 — Permissions & Privacy

**Status:** `done` (release)  
**Docx ref:** §11 Permissions

## Android manifest (release)

| Permission | Required? | Status |
|------------|-----------|--------|
| CAMERA | Yes (camera capture) | declared |
| INTERNET | **Must NOT** be in release | absent from main manifest |
| READ_MEDIA_* / broad storage | Avoid; use system picker | not declared |
| ACCESS_FINE/COARSE_LOCATION | Optional opt-in only | not declared (location not built) |
| Accessibility, Contacts, SMS | Must NOT request | absent |

**Note:** Flutter debug manifest may add `INTERNET` for tooling — acceptable for dev builds only.

## Privacy requirements

- No login, no analytics SDKs, no network calls in app code
- All proofs stored locally
- Delete-all must be complete (F006)

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F008-AC1 | Release APK has no INTERNET permission | done |
| F008-AC2 | Camera permission declared | done |
| F008-AC3 | No location until user opts in (future) | done (feature absent) |
