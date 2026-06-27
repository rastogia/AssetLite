# F002 — Event Capture

**Status:** `done` (pick-based) · in-app voice record `deferred`  
**Docx ref:** §4, §12 Capture screen  
**Code:** `features/capture/capture_screen.dart`, `providers/event_repository.dart`

## User story

As a user, I capture a service proof (photo, file, or audio) in under 5 seconds without typing.

## Capture modes

| Mode | Source | Attachment type | Status |
|------|--------|-----------------|--------|
| Photo | Camera | photo | done |
| Upload photo | Gallery | photo | done |
| Upload file/PDF | File picker | file or photo | done |
| Voice / audio | File picker (mp3, m4a, wav, aac) | audio | partial (pick only, no record) |

## On save (always)

1. Copy file to managed storage (`FileStorage.persistAttachment`)
2. Compute SHA-256, mime, size
3. Insert `events` row: id, created_ts, timezone, event_type (from flow default), in_unsorted=true
4. Insert `attachments` row
5. Hand off to F003 attach flow

## Acceptance criteria

| ID | Criterion | Status |
|----|-----------|--------|
| F002-AC1 | Camera photo capture works | done |
| F002-AC2 | Gallery pick works | done |
| F002-AC3 | PDF pick stored as file attachment | done |
| F002-AC4 | Audio file pick stored | done |
| F002-AC5 | SHA-256 stored per attachment | done |
| F002-AC6 | No vendor/OCR/tags captured | done |
| F002-AC7 | Screenshot type used for gallery when appropriate | missing |
| F002-AC8 | In-app voice recording | deferred |
| F002-AC9 | Location capture when opted in | deferred |

## Flow entry points

- Home → **Capture Service Proof** → default `EventType.service`
- Home → **Capture Issue** → default `EventType.issue`
