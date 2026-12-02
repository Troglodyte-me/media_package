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

Inventory PDFs from the workflow use fictional example data. For your own
inventory and local builds, see the [inventory guide](inventory/README.md).

## Before printing

- Check that the PDF is the right language and contains your equipment. The
  workflow's inventory files are examples, not your personal inventory.
- For inventory cards, choose **A4**, **actual size / 100%**, and
  **double-sided, flip on the long edge** in the print dialog. Disable
  fit-to-page or scaling. Other printouts may have different page sizes.
- The optional first sheet is a notice with a deliberately blank reverse.
  Leave it in place so the card fronts remain on odd pages.
- First print one front/back sheet: pages 3–4 if the notice is present, or
  pages 1–2 if it is not. Check that the IDs on each card's two sides match,
  that nothing is cut off, and that QR codes scan before printing the rest.
  Printer margins and duplex alignment vary; adjust or ask a technician if
  the two sides do not match.
- A missing picture or manual is shown as a placeholder. It does not mean
  the equipment or a working manual link has been supplied.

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