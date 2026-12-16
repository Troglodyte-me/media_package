# Printouts

## Download PDFs

1. Open the [Compile Typst to PDF workflow](https://github.com/Troglodyte-me/media_package/actions/workflows/main.yml).
2. Select a successful run for the branch you want.
3. Under **Artifacts**, download **print-pdfs** and open the ZIP. Its folders
   mirror the source folders listed below.

The workflow link is stable; individual runs and artifacts have separate
links. GitHub may require you to sign in, and artifacts expire according to
the repository's retention settings. If an artifact has expired, run the
workflow again from the Actions page or build locally.

## Printable documents

| Document | Source |
| --- | --- |
| Equipment rental/return checklist (English and German) | [`checklist_equipment/`](checklist_equipment/) |
| Camera inventory overview and cards | [`inventory/`](inventory/) |
| Photography rights card (German) | [`cards/01_rights.de.typ`](cards/01_rights.de.typ) |

Inventory PDFs from the workflow use fictional example data. By default, the
overview and cards load `static_text.yaml` plus four example category files
(`inventory_cameras.yaml`, `inventory_lenses.yaml`, `inventory_filters.yaml`
and `inventory_other.yaml`). For a local inventory, replace the categories
with `--input cameras=FILE`, `--input lenses=FILE`,
`--input filters=FILE` and `--input other=FILE`. The older combined
`cameras_inventory.yaml` format remains supported with
`--input inventory=FILE`; do not combine the old and modular selectors.
Personal dated inventory files are Git-ignored and are not included in
downloadable workflow PDFs. See the [inventory guide](inventory/README.md)
for copyable commands and privacy guidance.

## Shared design and localization

Printable Typst documents use the shared tokens in
[`support/design_tokens.typ`](support/design_tokens.typ) for the navy/orange
palette, neutral colors, and Windows/Linux font fallbacks. Static SVG artwork
for the new card placeholders uses the corresponding palette values directly,
since SVGs cannot import Typst tokens. Existing diagrams retain their own
artwork colors. Keep safety/error red reserved for warnings and missing-content
marks.
Local builds started inside a document folder must set the Typst project root
to `tools/prints` (`--root ..` for inventory/checklist folders) so imports of
the shared module are allowed; the GitHub workflow sets the same root with
`--root tools/prints`.

The inventory's localized UI copy is in
[`inventory/support/static_text.yaml`](inventory/support/static_text.yaml),
grouped by document context and locale. Keep equipment data in the category
YAMLs; item-specific descriptions and translations stay with each item.

AI assistance for the shared design, card copy and placeholder artwork:
AI assistant using Copilot SDK in VS Code; model/version not supplied. Earlier
checklist design assistance by Mammouth.AI and Gemini 3.5 Flash is retained in
the checklist source preambles.

## Before printing

- Check that the PDF is the right language and contains your equipment. The
  workflow's inventory files are examples, not your personal inventory.
- For inventory cards, choose **A4**, **actual size / 100%**, and
  **double-sided, flip on the long edge** in the print dialog. Disable
  fit-to-page or scaling. Other printouts may have different page sizes.
- The optional first sheet is a notice with a deliberately blank reverse.
  Leave it in place so the card fronts remain on odd pages.
- For inventory documents, `--input notice=false` omits both notice pages.
- First print one front/back sheet: pages 3–4 if the notice is present, or
  pages 1–2 if it is not. Check that the IDs on each card's two sides match,
  that nothing is cut off, and that QR codes scan before printing the rest.
  Printer margins and duplex alignment vary; adjust or ask a technician if
  the two sides do not match.
- A missing picture or manual is shown as a placeholder. It does not mean
  the equipment or a working manual link has been supplied.
- Missing, remote or uncredited card images/icons use original generic SVG
  placeholders without an overlaid cross. The generic brand-style icons are
  fictional “Example” artwork, not company logos. Missing/invalid manual URLs
  produce a warning and crossed mark in the QR area, never a generated QR code.
- **Your inventory photos:** keep private photos local in the Git-ignored
  `inventory/support/_<ID>/` folder. An image credit is a short note such as
  “Photo by inventory owner”; it tells the card renderer to use the photo and
  is printed on the card. It is not a legal check or proof of ownership. For
  your own private photos, that simple note is sufficient for this build. If
  you use someone else's image, confirm you may reproduce it and provide any
  required attribution; this guide is not legal advice. See the
  [technical image instructions](inventory/README.md#inventory-cards).

## Editing and automated builds

Printable Typst documents are outside `support/`; files inside `support/`
are helpers or templates and are not compiled as standalone PDFs by the
workflow. The checklist template is in `checklist_equipment/support/`.
When creating a new checklist from it, copy it into `checklist_equipment/`
and change its import to `support/checklist_equipment_design.typ`.

Changes anywhere under `tools/prints/`, including YAML, images and support
files, trigger a build of all printable documents on pushes and pull
requests. You can also start the workflow manually. The workflow uploads
PDFs as an artifact; it does not commit generated files back to the repository.
Starting a manual run requires appropriate repository permissions. The build
checks helpers that are imported by printable documents; merely triggering a
build does not independently validate unused helpers or the template.