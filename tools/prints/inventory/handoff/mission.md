# Camera Inventory Print: Mission

## Goal

Maintain a clear, accurate, bilingual (English/German) camera and gear
inventory print, generated from the YAML source of truth with Typst. Keep data,
localization, layout, and inventory sections maintainable and reusable.

## Requirements and guardrails

- Preserve schema version 1 for the older combined `cameras_inventory.yaml`
  input unless its renderer is deliberately updated. The default modular
  category files do not use that top-level schema wrapper.
- Load `static_text.yaml` and the four undated category examples by default.
  The dated category YAMLs are local real-inventory references and are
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
  `support/inventory_common.typ`. By default it loads `static_text.yaml` and
  `inventory_cameras.yaml`, `inventory_lenses.yaml`, `inventory_filters.yaml`
  and `inventory_other.yaml` from `support/`. Override a category with
  `--input cameras=FILE`, `lenses=FILE`, `filters=FILE` or `other=FILE`;
  filenames resolve from `support/`. The legacy combined input remains
  available as `--input inventory=FILENAME` from the inventory directory
  root, but it cannot be combined with modular selectors. Keep dated personal
  files local and select all four for a complete real-data print.
- `tools/prints/support/design_tokens.typ` is the shared source for print
  colors and font fallbacks. Inventory, checklist, notice and rights-card
  modules import it. Static SVGs mirror its palette in their own source.
- `support/static_text.yaml` contains localized overview and card UI copy,
  grouped by document context and locale. Item descriptions and translations
  remain with their gear records; location terms are not automatically
  translated.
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
- MVP-style records and non-tabular views are future application work, not a
  print requirement. Keep the print tables concise and category-appropriate;
  revisit simplified app views when that separate interface is designed.

## Sources

- `README.md` in this directory documents the current data and build workflow.
- The four undated `support/inventory_*.yaml` category files contain
  fictional examples; `support/inventory_common.typ` selects them and the
  locale/static copy by default.
- `conversation.md` preserves the relevant user requests and prior feedback.
