# AssetLite launcher logo — design

**Date:** 2026-07-19  
**Scope:** Logo / launcher icon only. Product name stays **AssetLite**.  
**Status:** Implemented (launcher icons via `flutter_launcher_icons`).

## Goal

Replace the default Flutter launcher icon with a custom mark that reads as AssetLite: privacy-first, offline asset service proofs.

## Decisions (confirmed)

| Topic | Choice |
|-------|--------|
| Rename | No — keep AssetLite |
| Mark style | Hybrid: geometric **A** inside a soft shield outline |
| Color | Match app seed blue `#1565C0` |
| Delivery | Vector SVG source + `flutter_launcher_icons` for platform mipmaps |

## Visual spec

- **Shield:** Rounded soft shield outline (not a hard crest); even stroke weight; closed shape.
- **Letter:** Geometric capital **A** centered in the shield; no serifs; stroke weight similar to the shield so both read as one mark.
- **Palette:** Single blue family based on `#1565C0`. Adaptive icon: blue mark on light/white foreground layer, or white mark on solid `#1565C0` background — pick one consistent pair during implementation so the icon is legible at 48dp.
- **Style:** Flat vector. No gradients, glow, multi-layer shadows, or emboss.
- **Safe zone:** Keep the full shield+A inside the Android adaptive safe area (~66% of the canvas) so round/squircle masks do not clip the mark.

## Technical approach

1. Add source asset(s) under something like `assets/branding/` (e.g. `logo.svg` and/or a master PNG exported at ≥1024px if the icon tooling needs raster).
2. Add `flutter_launcher_icons` as a dev dependency and configure `image_path` (and adaptive icon background/foreground as needed for Android).
3. Run the generator to refresh Android launcher resources (and iOS if/when an `ios/` tree exists).
4. Leave `android:label` / `MaterialApp.title` as **AssetLite**.

## Out of scope

- App rename, package id, or domain/trademark filing
- Full brand system (wordmark, splash redesign beyond icon if not required)
- In-app illustration set beyond using the same mark if a home/splash asset is trivial to reuse

## Success criteria

- Home-screen icon shows the shield+A mark (not the default Flutter logo).
- Mark remains clear at small sizes.
- Theme blue `#1565C0` is recognizable in the icon.
- Name and application id unchanged.

## Name note (context only)

Earlier availability skim for **AssetLite** found company/domain overlap (`assetlite.com` for sale; Assetlite Equipment India). Logo work does not depend on renaming; rename remains optional later.
