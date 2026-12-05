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

- `cameras_inventory.yaml` is the default input selected by
  `support/inventory_common.typ`.
  It contains fictional, copyable examples for each supported category.
  Replace the examples with your own data or select another YAML file with
  `--input inventory=FILENAME`. Keep `schema_version` at `1` unless the Typst
  renderers are updated for a new schema.
- Card-only labels for missing, remote and uncredited assets live in
  `support/inventory_cards_copy.yaml`, separate from gear records. The broader
  inventory YAML remains a single file so the existing input selector and
  schema continue to work; overview translations and terms remain under its
  `translations` key.
- Each gear record has a stable, unique ID, a category, and an `availability`
  boolean. Missing availability is treated as available. By default, unavailable
  items are omitted; change `include-unavailable` in
  `support/inventory_common.typ` to include them.
- The default locale is English. Set `print-locale` in
  `support/inventory_common.typ` to `en` or `de`, or override it for one build
  with `--input locale=de`. UI strings and shared terms are under the
  top-level `translations` map. Store item
  prose beside each item, for example:

  ```yaml
  - id: CAM01
    notes: "English source text"
    translations:
      de:
        notes: "Deutscher Text"
  ```

  Item translations take precedence over top-level translations keyed by
  current IDs (such as `CAM01`) or legacy IDs (`cam-01`). A missing field
  falls back to English and then source data; an explicit `null` suppresses
  the field instead of falling back. Missing detail lines are omitted.
  Place each item's `translations` map after its other fields.
- IDs use uppercase category prefixes followed by digits, without a hyphen.
  The renderer checks schema version, category coverage, ID uniqueness, and
  availability types during compilation.
- The dated personal inventory is ignored by Git. To render it instead of the
  examples, keep it locally and select it at compile time. The same option
  works for the overview and the cards.

## Layout

- Set `show-table-headings` in `support/inventory_common.typ` to `false` to hide
  headings. Compatible groups share a heading; enabled headings repeat when a
  table continues on another page.
- `project-url` in the same file controls the footer link and the final-page
  feedback link and QR code. Camera bodies precede fixed-lens cameras.
- Shared fonts and design colors for all print documents are maintained in
  `../support/design_tokens.typ`. It defines navy/orange brand colors,
  readable neutrals, a reserved warning red, and font fallbacks for Windows
  and Linux. New card placeholder SVGs use the corresponding palette values
  directly; existing diagrams retain their own artwork colors.
- Filters and other thread-mounted accessories form their own section, with
  filters first. Other accessories follow in separately titled tables, starting
  on a new page when both sections contain items.

## Inventory cards

- Cards use the same selected YAML file, locale and availability filter as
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

The commands above use `cameras_inventory.yaml`, the example template. To
use the actual inventory instead, keep `cameras_inventory_20261110.yaml` in
this directory and run:

```powershell
typst compile --root .. --input inventory=cameras_inventory_20261110.yaml inventory_overview.typ inventory_overview.pdf
typst compile --root .. --input inventory=cameras_inventory_20261110.yaml inventory_cards.typ inventory_cards.pdf
```

These commands overwrite the named PDFs with the selected data. Check their
contents before sharing or printing; the dated YAML and generated PDFs are
Git-ignored. Input filenames are relative to the inventory directory and must
be accessible within the Typst project root. Do not upload personal inventory
data or private PDFs to a public repository.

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

- **Examples instead of real equipment:** pass the dated filename with
  `--input inventory=...` as shown above and rebuild both PDFs.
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
