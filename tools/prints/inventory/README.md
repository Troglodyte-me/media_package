# Camera Inventory Print

The bilingual camera inventory PDFs are generated from `inventory_overview.typ`
and `inventory_cards.typ`.
The printable `.typ` files are in this directory. Shared data, localization,
and table helpers live in `support/inventory_common.typ`; the overview
sections and legacy table helpers are under `support/`.

## Quick start for users

The downloadable inventory PDFs contain **fictional examples**. Do not use
them as a record of real equipment. To print a real inventory, ask a technician
to build the PDFs from your local data; the dated inventory is deliberately
not included in the repository or the automated download.

For card-printing settings, a one-sheet test and the download link, see the
[print overview](../readme.md). The first two pages may be a notice and its
blank reverse. Keep them together when printing double-sided.

## Data and localization

- The default uses four fictional, copyable category files in `support/`:
  `inventory_cameras.yaml`, `inventory_lenses.yaml`,
  `inventory_filters.yaml` and `inventory_other.yaml`. `static_text.yaml`
  contains shared overview/card labels grouped by document context and locale.
  Keep item-specific descriptions and translations with each gear record.
- Replace one or more default categories at build time with
  `--input cameras=FILE`, `--input lenses=FILE`, `--input filters=FILE` or
  `--input other=FILE`. The selected filenames are relative to `support/`.
  The older combined `cameras_inventory.yaml` input remains supported through
  `--input inventory=FILENAME`; do not mix it with modular selectors.
- Dated personal category YAMLs are local reference data and Git-ignored.
  Select all four dated files when you want a complete real-inventory print;
  otherwise, any category not overridden still comes from the fictional
  examples. Never put personal inventory details in a public repository or
  upload them to a public service.
- Each gear record has a stable, unique ID, a category, and an `availability`
  boolean. Missing availability is treated as available. By default, unavailable
  items are omitted; change `include-unavailable` in
  `support/inventory_common.typ` to include them.
- The default locale is English. Set `print-locale` in
  `support/inventory_common.typ` to `en` or `de`, or override it for one build
  with `--input locale=de`. Static UI copy is in `static_text.yaml`; item prose
  and translations belong beside each item, for example:

  ```yaml
  - id: CAM01
    notes: "English source text"
    translations:
      de:
        notes: "Deutscher Text"
  ```

  Item translations take precedence over top-level translations keyed by
  current IDs (such as `CAM01`) or legacy IDs (`cam-01`) when using the older
  combined input. A missing field falls back to English and then source data;
  an explicit `null` suppresses the field instead of falling back. Missing
  detail lines are omitted. Place each item's `translations` map after its
  other fields. Location terms are not automatically translated; enter labels
  in the desired print language or add an item-specific translation.
- IDs use uppercase category prefixes followed by digits, without a hyphen.
  The legacy combined input is checked for schema version 1. All inputs are
  checked for category coverage, ID uniqueness, and boolean availability.

## Schema and interchangeability

The four fictional modular templates and the older combined example use the
same 14 example IDs, categories and per-item key hierarchy. Each gear record
keeps English/source values at the top level and puts only locale-specific
overrides under `translations.<locale>`. Older dated files may also store
English values under `translations.en`; the renderer accepts both layouts and
uses the selected locale, English, then the source field as fallback. Keep
nested camera optics under `lens_specs` and lens details under `specs`. Use
`focal_length_equiv_35mm` for fixed-camera optics; the older
`focal_length_equivalent_35mm` spelling is still accepted.

Use YAML booleans for `availability` and `hood_included`. Legacy `yes`/`no`
strings for `hood_included` remain accepted, but new or edited data should use
`true`/`false`. Optional fields may be omitted or `null`; measured numbers may
be integers or decimals. The dated real inventory contains additional optional
camera, lens, filter and accessory details that are not all displayed by the
current print layout. Keep those fields if useful: the renderers ignore fields
that have no corresponding print column, while supported fields follow the
same record structure.
Run both modular and combined builds before changing a shared field name or
nesting level. Use `flash` for camera flashes; continuous/video lights can use
the generic `other` category until a dedicated display category is added.

## Layout

- Set `show-table-headings` in `support/inventory_common.typ` to `false` to hide
  headings. Compatible groups share a heading; enabled headings repeat when a
  table continues on another page.
- `project-url` in the same file controls the footer link and the final-page
  feedback link and QR code. Camera bodies precede fixed-lens cameras.
- In the overview PDF, an item name links to the current-locale manual URL
  when it is a valid HTTP(S) URL; this link has no special printed appearance.
  An optional overview icon is embedded only from a credited local file and
  is contained within the icon cell. Check the asset's license and attribution
  requirements before using it.
- Shared fonts and design colors for all print documents are maintained in
  `../support/design_tokens.typ`. It defines navy/orange brand colors,
  readable neutrals, a reserved warning red, and font fallbacks for Windows
  and Linux. New card placeholder SVGs use the corresponding palette values
  directly; existing diagrams retain their own artwork colors.
- Filters and other thread-mounted accessories form their own section, with
  filters first. Other accessories follow in separately titled tables, starting
  on a new page when both sections contain items.
- The overview starts with the exposure guide as its first numbered content
  page. When the notice is enabled, its two unnumbered pages remain in front.

## Exposure guide

The guide shows aperture, shutter speed and ISO at the triangle's vertices,
with a central exposure meter and a short explanation of each setting's image
trade-off. It is an educational illustration, not a camera-specific exposure
calculator. The bilingual main diagrams and 43 reusable component SVGs are
generated from original vector artwork by
[`scripts/generate_exposure_assets.py`](scripts/generate_exposure_assets.py).
Edit the generator rather than hand-editing its generated SVGs.

To regenerate all 45 SVGs or make a review PDF of the component variants, run
these commands from this directory:

```powershell
python scripts\generate_exposure_assets.py
typst compile --root .. support\exposure_preview.typ exposure_preview.pdf
```

The preview is a support document, not a standalone downloadable inventory.
Compile the regular overview in both locales to review the actual first-page
layout.

## Inventory cards

- Cards use the same selected category YAMLs, locale and availability filter as
  the overview. The front identifies the item; the back has its manual QR
  and selected camera, lens or filter specifications. Location and notes are
  not printed on the cards.
- `only-cards-with-image-or-manual` defaults to `false`, preserving all
  available inventory cards. Change its default in the source or pass
  `--input only-cards-with-image-or-manual=true` to keep
  only items with a syntactically valid manual URL or a credited local image.
  Remote images are not embedded and do not qualify; icons alone do not
  qualify. The filter does not verify that URLs resolve or that local assets
  exist (missing credited files still fail compilation).
- At the top of `inventory_cards.typ`, adjust `card-width`, `card-height`,
  `page-margin-x` and `page-margin-y`. The defaults are 63.5 × 88.9 mm on A4;
  the grid is computed to fit. Cards must be at least 50 × 75 mm, and long
  names, details or credits may require larger cards. Compilation reports the
  item and side if content does not fit.
- Set `card-layout` to `"sheet"` for a grid of cards per side or `"single"`
  for one centered card per A4 page. In both layouts, each front page is
  followed by its corresponding back page. The latter uses substantially
  more paper but permits individual front/back pages.
- Print at actual size, duplex on the **long edge** of portrait A4. Odd pages
  are fronts and even pages are horizontally mirrored backs; unfinished
  sheets have blank positions. Check your printer's alignment and
  non-printable margins before cutting.
- An optional `manual_url` can be a single HTTP(S) URL or a locale map, e.g.
  `manual_url: {en: "https://example.com/manual-en", de: "https://example.com/manual-de"}`.
  This example address is fictional. A missing locale falls back to English;
  explicit `null` suppresses the link. Missing or non-HTTP(S) URLs produce a
  visible placeholder. URL syntax is checked only superficially and links are
  not fetched. Test each printed QR with a phone, especially long URLs and
  smaller cards.
- `image_path` and `icon_path` refer to local files relative to the inventory
  directory. Add `image_credit` and `icon_credit` respectively, containing
  the attribution required by the asset's license. A local asset without a
  credit is not embedded; the card displays a credit-required placeholder.
  Remote paths are not downloaded. Missing, remote or uncredited images and
  icons show original generic SVG placeholders for cameras, bodies, lenses,
  filters, accessories and other gear. The localized warning explains why the
  real asset was not used. Three fictional camera/optics/field-gear icon marks
  stand in for unavailable brand icons and do not imitate real companies. An
  invalid local file causes an explicit compile error. Confirm permission and
  license requirements yourself: a credit alone does not grant permission.
- Missing or syntactically invalid manual URLs show a localized warning with
  a red X in the QR area; no dummy QR code is generated.
- Credits appear on the corresponding card even when the notice is disabled.

## Notice sheets

`show-notice` in each inventory entry point (or `--input notice=false`) and
the setting in each equipment checklist entry point control a localized
project, usage and attribution notice. They default to `true`: the notice is
followed by a completely blank reverse, preserving duplex alignment. Set the
checklist setting to `false` or pass `--input notice=false` for inventory to
omit both pages.
The inventory overview's page labels begin at 1 on its first content page and
exclude the two notice pages.
Set `ai-model-version` only when the model/version is known; otherwise the
notice says it was not supplied. The project has different licenses for
documentation/media and software; consult the repository `LICENSE` and each
third-party asset's terms.

The shared design tokens are in `tools/prints/support/design_tokens.typ`.
Recent shared-design, placeholder and documentation changes were made with an
AI assistant using Copilot SDK in VS Code; the model/version was not supplied.
Earlier checklist design assistance used Mammouth.AI and Gemini 3.5 Flash.

The inventory and checklist `support/` directories each contain a copy of
`print_notice.typ`, so they can be compiled directly without a special Typst
root. Keep the two copies synchronized when updating the notice.

## Build and review

Install Typst (the automated workflow uses version 0.14.2). The first build
may need internet access to obtain the Typst packages used by the documents.
The shared design module is at the `tools/prints/` root, so compile with that
directory as the project root. In PowerShell, from the repository root:

```powershell
Set-Location tools\prints\inventory
typst --version
typst compile --root .. inventory_overview.typ inventory_overview.pdf
typst compile --root .. inventory_cards.typ inventory_cards.pdf
```

The commands above use the four fictional category files. To use the dated
local inventory instead, select each dated category file (filenames are
relative to `support/`):

```powershell
typst compile --root .. --input cameras=inventory_cameras_20261208.yaml --input lenses=inventory_lenses_20261208.yaml --input filters=inventory_filters_20261208.yaml --input other=inventory_other_20261208.yaml inventory_overview.typ inventory_overview.pdf
typst compile --root .. --input cameras=inventory_cameras_20261208.yaml --input lenses=inventory_lenses_20261208.yaml --input filters=inventory_filters_20261208.yaml --input other=inventory_other_20261208.yaml inventory_cards.typ inventory_cards.pdf
```

These commands overwrite the named PDFs with the selected data. Check their
contents before sharing or printing; personal dated YAMLs and generated PDFs
are Git-ignored. For an older combined YAML at the inventory directory root,
use `--input inventory=cameras_inventory.yaml` instead, without any category
selectors. Do not upload personal inventory data or private PDFs to a public
repository.

Review the resulting PDF in both locales after changing translations or layout;
use `--input locale=de` for a German build.
The overview uses the `tiaoma` Typst package for its feedback QR code. Its
perception chart is conceptual, spans actual focal lengths from 0 to 200 mm,
and deliberately omits longer lenses. Sensor-type labels are nominal; the
1/4-type example uses an approximate 4 mm diagonal.

For downloadable PDFs and the automated build, see the
[print overview](../readme.md). The automated inventory PDFs use the
fictional template, not the ignored local dated inventory.

## Troubleshooting

- **Examples instead of real equipment:** pass all four dated category
  filenames with their matching `--input` selectors as shown above, then
  rebuild both PDFs. A category without an override still uses examples.
- **File not found:** check that the YAML or credited local image exists at
  the documented location. Use `--root ..` from this directory so Typst can
  also load the shared design module under `tools/prints/support/`; assets
  remain referenced relative to their source document. Remote images are not
  fetched.
- **Image or icon credit required:** supply the required attribution and
  permission for the local asset, or leave it out. A remote asset remains a
  placeholder even if credited.
- **No manual / invalid manual URL:** add an HTTP(S) `manual_url` to the item.
  Check that it opens the correct manual and scan the printed QR yourself;
  compiling does not verify the remote page or printed scan quality.
- **Content exceeds the card:** shorten the item's displayed name, details or
  credit, or increase the card dimensions. Recheck the A4 margins and print
  at actual size.
- **Fronts and backs do not align:** check long-edge duplex, 100% scaling and
  page order. Run the one-sheet test in the print overview before cutting.
- **No downloadable artifact:** choose a successful workflow run; artifacts
  can expire or require sign-in. A repository maintainer can run the workflow
  again, or compile locally using the commands above.

## Handoff notes

For contributors or assistants picking up this work, see
[`handoff/mission.md`](handoff/mission.md),
[`handoff/conversation.md`](handoff/conversation.md), and
[`handoff/progress.md`](handoff/progress.md).

<!-- 
move the handoff-files from the github-repository to the Obsidian Vault via MCP

In general the entire vault is available to derive additional information, have man/machine interaction and structure your worl. However, find most specifically following sub-directories: 
 - ".../23_privateProjects/MediaPackage/" -> project directory corresponding with this github repository
 - ".../23_privateProjects/MediaSorter/" -> potential additional tool project for this github repository
 - ".../03_cleanup/" -> as reference project for structuring the vault files especially in respect to off-loading context data, and ease burden from AI memory; also space for reports and tooling for interaction between machine and human

keep in mind that MediaPackage and MediaSorter do contain notes, but may be out-dated. You may update them with comments (especially with the newest real world experience), but should not change the original context (see 03_cleanup for reference). Instead build your own sub-directory/sub-directories so you don't interfere with human note-taking but still work in the same space.

Whenever operating in the github repository, use the Obsidian Vault and your handoffs to ease your tasks. 

-->