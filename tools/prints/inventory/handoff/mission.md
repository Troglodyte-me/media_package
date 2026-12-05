# Camera Inventory Print: Mission

## Goal

Maintain a clear, accurate, bilingual (English/German) camera and gear
inventory print, generated from the YAML source of truth with Typst. Keep data,
localization, layout, and inventory sections maintainable and reusable.

## Requirements and guardrails

- Keep the selected inventory YAML at schema version 1 unless the renderers
  are deliberately updated with it. `cameras_inventory.yaml` is the
  non-ignored example input; the dated local inventory is separate and
  Git-ignored.
- Keep English as the source language; support German output and English
  fallback for missing translations.
- Preserve stable, unique gear IDs in the current uppercase, unhyphenated
  format (for example `CAM01`) and explicit availability. The print omits
  unavailable gear by default.
- Use natural accessory groupings and represent generic gear as quantities,
  not invented per-unit IDs.
- Keep the lens chart illustrative and based on photographic angle-of-view
  references, with a practical fixed range. Do not describe it as a literal
  model of human vision.
- Preserve the bilingual print, readable table/chart layout, and a working
  project feedback link. Review rendered output in both locales after layout
  or copy changes.
- Keep the implementation economical and staged; ask for user input when an
  unresolved choice materially changes behavior or presentation.

## Current architecture

- Standalone `.typ` documents live outside `support/`; the Action discovers
  all of them under `tools/prints/`. Keep helper modules, examples that are
  not meant to produce PDFs, and the checklist template in `support/`.
  Otherwise a new helper will be treated as a printable document.
- `inventory_cards.typ` and `inventory_overview.typ` import
  `support/inventory_common.typ`. It resolves `--input inventory=FILENAME`
  relative to the inventory directory, loads the YAML once, and supplies
  localization, visible items and the shared palette. Both use the example
  YAML by default. Keep the dated ignored input local.
- `tools/prints/support/design_tokens.typ` is the shared source for print
  colors and font fallbacks. Inventory, checklist, notice and rights-card
  modules import it. Static SVGs mirror its palette in their own source.
- `support/inventory_cards_copy.yaml` contains the cards' localized
  missing-asset labels. Gear records and overview translations remain in the
  selected inventory YAML to preserve schema version 1 and the existing
  `--input inventory=...` contract.
- Cards use either a duplex sheet grid or one card per A4 page. Grid backs
  reverse each padded row; the single-card layout centers matching sides.
  The optional two-page notice leaves a blank reverse and keeps fronts on odd
  pages. Retest incomplete sheets, both layouts and physical duplex settings
  whenever page size or imposition changes.
- The notice modules in `inventory/support/` and
  `checklist_equipment/support/` are intentionally duplicated so direct
  builds do not need a shared project root. Keep their contents synchronized,
  and preserve the checklist's blank, white notice reverse.
- `.github/workflows/main.yml` runs for changes under `tools/prints/` or to
  itself, on pushes and pull requests, and can be started manually. It uses
  Typst 0.14.2, sets the Typst project root to `tools/prints` for shared imports,
  builds standalone documents, and uploads `print-pdfs` rather than committing
  PDFs. It checks imported dependencies through compilation; unused support
  files and templates are not compiled independently.

## Scope decisions still needing care

- Battery-capacity filtering is deferred; do not introduce a threshold or
  change how generic gear is counted without confirming the desired rule.
- `support/inventory_common.typ` defaults `print-locale` to `"en"` and accepts
  `--input locale=de`; preserve the selected locale when implementing layout
  changes.
- Missing availability currently defaults to `true`. A prior report said all
  40 records had explicit values; preserve that invariant or make any new
  fallback/validation behavior explicit.
- `only-cards-with-image-or-manual` defaults to `false`. When enabled, it
  retains an item only if it has a valid-format manual URL or a credited local
  image. Remote images and icons alone do not qualify; URL reachability and
  local-file existence are not checked by the filter. Override it with the
  same-named `--input` flag.
- Missing, remote or uncredited image/icon assets use crossed generic SVG
  placeholders. The three brand-style icon variations are original fictional
  camera, optics and field-gear marks, not real logos. Missing/invalid manual
  URLs show a warning and crossed mark without emitting a QR code.
- The overview's page count omits its optional two-page notice sheet. Check
  both notice-on and notice-off output after Typst compilation.

## Sources

- `README.md` in this directory documents the current data and build workflow.
- `cameras_inventory.yaml` contains fictional examples for all rendered
  categories; `support/inventory_common.typ` selects the input, locale and defaults.
- `conversation.md` preserves the relevant user requests and prior feedback.
