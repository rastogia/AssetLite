# 00 — Product Overview

**Product:** AssetLite (Offline)  
**Platform:** Android-first Flutter  
**Spec version:** 1.0 (aligned with Build Spec v1 docx)

## One-line summary

Privacy-first offline app: create assets (AC, car, fridge) with a one-time photo anchor, attach service proofs (receipts/photos/voice/PDFs) in 0–1 taps, retrieve “AC last service date” instantly without OCR or vendors.

## Goals (v1)

| ID | Goal |
|----|------|
| G1 | Reliable **item-based retrieval** (e.g. last service date) without vendor/OCR |
| G2 | **Minimal typing** — no mandatory text fields; taps + photo primary |
| G3 | **Offline-only** — no login, server, analytics, or network calls |
| G4 | **Fast attach** — default to last-used asset; ≤1 tap in common case |
| G5 | **Unsorted inbox** for deferred assignment |
| G6 | Export asset timeline as PDF — **optional in v1** (recommended, deferred) |

## Non-goals (v1)

- OCR as primary method
- Vendor-based inference
- Real-time interception / overlays
- Cloud sync

## Core UX rules (hard constraints)

| ID | Rule |
|----|------|
| UX1 | Capture flow target: **< 5 seconds** to save an event |
| UX2 | “Attach to asset” must be **0–1 taps** in the common case |
| UX3 | Must work when: 2–3 vendors, handwritten/blurry receipts, receipt-only captures, user doesn’t remember dates |

## Core concepts

| Concept | Definition |
|---------|------------|
| **Asset** | A thing you care about (e.g. AC #1). Created once with anchor photo. |
| **Event** | Any proof/capture: receipt photo, invoice PDF, object photo, voice note. |
| **Link** | Manual relation between Event and Asset (1-tap attach). |

## Milestones (from docx — reference only)

| Milestone | Scope | Target status |
|-----------|--------|---------------|
| M1 | App shell + DB + asset list | done |
| M2 | Capture + attachments + hashing | done |
| M3 | Attach sheet + linking + last-used memory | done |
| M4 | Unsorted inbox + batch assign | partial |
| M5 | Asset timeline + last service | done |
| M6 | Settings + delete all + optional PDF | partial |
