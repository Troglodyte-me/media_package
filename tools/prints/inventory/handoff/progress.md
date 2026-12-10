# Camera Inventory Print: Progress

## Historical review: 2026-11-29

Status: `[x]` done, `[~]` partially done or awaiting verification, `[ ]` open.
Change requests and decisions are tracked here and in `conversation.md`, not
in source-code progress comments.
Entries below are dated snapshots; where an older entry conflicts with the
latest architecture, follow the newest dated section.

## Final schema and exposure pass: 2026-12-10

- [x] Compared the four fictional category templates with the 47-record dated
  modular inventory and the 47-record legacy inventory. Shared camera/lens
  fields now use the same canonical spelling and nesting; optional real-only
  fields remain valid and preserved.
- [x] Standardized English/source descriptions, notes, locations and camera
  types at each record's top level, with German overrides under
  `translations.de`. Changed example `hood_included` values to booleans while
  retaining backward support for legacy `"yes"`/`"no"` strings. Kept
  `focal_length_equiv_35mm` canonical, with rendering support for the older
  spelling. Normalized the selected local dated data to the canonical names
  and lowercase categories.
- [x] Added the same extension-tube, flash and battery examples to the legacy
  combined example. The combined and modular fictional inventories now have
  the same 14 IDs, categories, and per-item key hierarchy. Added a reusable
  flash-record template beside the local flash data.
- [x] Corrected localized manual-URL fallback: a missing selected-language
  value now falls back to English, while an explicit `null` still suppresses
  the link.
- [x] Created an original bilingual exposure triangle and its supporting
  artwork: five aperture values and scenes, five shutter-speed indicators and
  scenes, five ISO sensor/noise examples, five exposure-level scenes and
  meters, and three range meters. The standard-library Python generator
  produces 43 component SVGs plus the English and German diagrams. A
  support-only five-page preview makes all variants easy to review.
- [x] Added the exposure guide as the first numbered overview page after the
  optional notice and blank reverse. The notice stays in front and unnumbered.
  The diagram uses aperture, shutter speed and ISO at the vertices, with
  exposure balance at the center; the copy distinguishes the settings'
  depth-of-field, motion-blur and image-noise trade-offs.
- [x] Visual review caught and fixed inherited SVG stroke on text that made
  labels illegible. Re-rendered the preview and both locale overview pages;
  labels are now readable and the diagrams fit the page.
- [x] Parsed all inventory YAMLs and all 59 inventory SVGs. With Typst 0.14.2,
  built both overview and cards in English and German for default modular
  examples, dated modular real data, the combined example, and the dated
  combined inventory. All builds passed. Each overview has seven physical
  pages: two unnumbered notice pages and five numbered content pages. The
  exposure guide is physical page 3 and is labeled page 1 of 5.
- [~] PDF rendering is not a physical print test. Printer margins, duplex
  alignment, actual QR scans, manual destinations and third-party asset
  permissions still need human verification. Dated personal data and build
  PDFs remain local; do not commit or publish them.

## Modular inventory and print usability: 2026-12-10

- [x] Apply the user's decision to load `static_text.yaml` and the four
  undated category examples by default. Keep the dated category files as
  Git-ignored real-inventory references; retain the combined legacy input
  without allowing it to be mixed with modular selectors.
- [x] Add support for optional credited local icons and current-locale manual
  links in overview rows. The selected manual URL is linked only when it is a
  valid HTTP(S) URL for the active locale; an unavailable/invalid URL remains
  unlinked. Icons are contained in the row, not cropped, and require an
  `icon_credit`.
- [x] Simplify the camera-assembly framing to top and bottom rules. Add a
  generic equipment table for extension tubes, flashes, batteries and other
  supported gear, while retaining distinct tables for mount adapters and
  microphones.
- [x] Move card UI copy into the context-and-locale structure in
  `support/static_text.yaml`, remove automatic location-term translation, and
  remove the obsolete `inventory_cards_copy.yaml`. Clear duplicate example
  category records so the combined default data has unique IDs.
- [x] Move the completed link/icon and future MVP/non-tabular-view change
  requests out of source comments and into this handoff. At this stage, the
  exposure-triangle artwork remained explicitly deferred; it was completed in
  the later **Final schema and exposure pass** above.
- [x] Update both print READMEs with the defaults, modular source selectors,
  old-input compatibility, dated-file selection, privacy cautions, and
  user-facing build guidance.
- [x] Compile the fictional defaults in English and German. Compile dated
  reference overviews and cards in both languages. Render
  and inspect the dated camera, filter, and other-accessory pages: the
  assembly diagram, column widths, table rows, and generic equipment layout
  remain legible without visible clipping or overflow. The overview has four
  content pages plus two notice pages; cards have twelve card pages plus two
  notice pages (14 physical pages total). `pdfinfo` still reports the known
  `Suspects object is wrong type (boolean)` warning.
- [~] Screen inspection is not a physical print test. Manual destinations,
  QR scanning, actual printer alignment, and permissions for any user-supplied
  image/icon still require human verification. The supplied inventory's
  uncited/remote icons intentionally remain blank in the overview.

## Shared design, localization and fallbacks: 2026-12-05

- [x] Centralize print colors and font fallbacks in
  `tools/prints/support/design_tokens.typ`; apply the navy/orange system to
  inventory documents, checklists, notice sheets and the rights card.
- [x] Preserve inventory YAML/schema version 1 and the existing
  `--input inventory=...` contract. Move the card-specific English/German
  warning vocabulary into `support/inventory_cards_copy.yaml`; leave
  inventory and overview translations in their selected source YAML.
- [x] Add six original equipment SVGs (fixed-lens camera, camera body, lens,
  filter, accessory and other) and three fictional camera/optics/field-gear
  icon variants. Fallback illustrations do not reproduce external assets or
  real brand marks and have no cross overlay.
- [x] Add localized warnings for missing, remote or uncredited images/icons.
  Missing/invalid manual URLs display a warning and red cross in the QR area
  but never a generated QR code.
- [x] Add an opt-in card filter: default output remains unchanged; when
  enabled, only a valid-format manual URL or a credited local image qualifies.
- [x] Rework the overview page display so its optional notice and blank
  reverse do not count as content pages; add focused settings guidance and
  update print READMEs and mission/conversation handoffs.
- [x] With Typst 0.14.2, compile all five workflow-discovered documents using
  `--root tools/prints`, plus the checklist template. Compile the inventory
  in English and German, notice on/off, and the dated local inventory with
  its card filter enabled. The template's empty filtered selection and invalid
  boolean inputs fail explicitly. Confirmed overview page labels run 1/4 to
  4/4 even though the notice adds two physical PDF pages; rendered card sheets
  show category-specific illustrations without cross overlays and localized
  warnings; the cross remains in the QR area for missing/invalid manual URLs.
- [~] Remote URLs are not fetched or checked for destination correctness;
  image permissions and QR scanning, physical print alignment, and actual
  paper/duplex behavior still need user review.

AI assistance for this wave: AI assistant using Copilot SDK in VS Code;
model/version not supplied. Existing checklist-design attribution to
Mammouth.AI and Gemini 3.5 Flash was retained.

## Documentation handoff: 2026-12-02

- [x] Added a non-technical download and first-sheet printing guide, including
  the distinction between example PDFs and the user's local inventory.
- [x] Expanded the technician guide with copyable local-build commands for
  both YAML inputs, privacy and Typst-root cautions, and troubleshooting for
  placeholders, missing files, overflowing cards and duplex alignment.
- [x] Recorded the current document/support boundaries, YAML selection,
  duplex invariant, duplicated notice modules and Action behavior in the
  mission handoff. Retained the verification and open physical/GitHub checks
  below; these documentation changes do not constitute a hosted Action run.

## Print organization and automation: 2026-12-02

- [x] Align document-specific source preambles while retaining known author,
  licensing and AI-assistance information without inventing model details.
- [x] Keep standalone documents outside `support/`; put inventory and
  checklist helper modules and the checklist template inside `support/`.
- [x] Run the Typst action for print input or workflow changes, compile only
  standalone documents, and upload PDFs as an Actions artifact. The user
  chose artifacts provided the download is discoverable via a stable README
  link; artifact links themselves expire.
- [x] Executed the workflow's exact Bash build step in a clean local copy
  without the ignored dated YAML. All five standalone documents compiled,
  helpers and template produced no workflow PDFs, source paths were preserved,
  and invalid input made the build fail. Tested both inventory inputs and
  languages, and compiled the relocated checklist template independently.
- [~] The actual GitHub-hosted run and artifact download can only be verified
  after these changes are pushed. Artifacts expire under repository settings;
  the print README links to the stable workflow page and explains retrieval.

## Card presentation follow-up: 2026-12-02

- [x] Make the shared YAML input selection visible and easy to switch between
  the portable template and the local dated inventory; the user chose the
  template as the default.
- [x] Add a switch between the existing duplex grid and one card per page,
  with each front followed by its back. The single-card option uses centered
  cards on A4 sheets for ordinary duplex printing.
- [x] Apply the overview's colors to the cards, redesign the localized notice,
  and add a readable attribution/usage preamble to the card source.
- [x] Tested both inputs, both modes, English/German, and notice on/off.
  Verified every ID on its expected front/back, matching rows and mirrored
  columns in grids, centered single cards, partial sheets, notice page counts
  and white reverse pages. A modified YAML fixture appeared in both cards and
  overview; missing input fails explicitly. Tested credited local assets,
  manual links and 50 × 75 mm cards, and inspected the rendered design.
- [~] Physical printer alignment, paper handling, image permissions and QR
  scanning still require user checks. The single-card option uses one A4 sheet
  per item and is consequently less paper-efficient.

## Card and inventory follow-up: 2026-12-02

- [x] Reviewed the card and dated-inventory change comments. The existing card
  build fails because it passes YAML content to the CSV loader as a file path.
- [x] Choose a consistent per-item translation layout, migrate both inventory
  files without losing data or comments, and keep Typst consumers compatible.
  The existing locale-to-field map beside each item is the simplest option:
  it already supports fallback and avoids repeating unchanged values.
- [x] Build YAML-based, localized, configurable duplex cards, using the
  overview styling and distinct front/back layouts. Fronts need image, brand,
  model and ID; backs prioritize the manual QR and concise category-specific
  camera/lens/filter information, excluding location and notes.
- [x] Handle optional assets and invalid data explicitly, and test geometry,
  imposition, missing values, both languages and card-size changes. The example
  inventory has no images or manual URLs; the dated inventory also has many
  missing values and mostly remote image/icon URLs.
- [x] Add visible authorship, repository and appropriate usage/attribution
  information without disrupting duplex card sheets. Image permissions and
  reliable AI model/version information cannot be inferred from filenames.
- [x] User chose an optional notice sheet with blank reverse, localized text,
  local images with explicit placeholders, and notice coverage for inventory
  overview and equipment checklist prints. AI model/version was not supplied;
  identify the assistant without inventing a model version.
- [~] Printed QR scan quality and image attribution/rights still require
  review with the actual printer and user-supplied licensed assets. No QR
  decoder was available for an automated scan; URLs were verified in the PDFs.
- [x] Move the change comments here, document configuration and validation,
  and preserve outstanding physical-print and asset-rights reviews.

### Card design and validation decisions

- [x] Reused the overview's loader, locale, availability filtering, palette,
  and item fields instead of creating a second inventory schema. Both YAML
  files keep their per-item locale/field translation maps last; the ignored
  dated inventory was checked for semantic equivalence after reordering.
- [x] Compared fixed and automatically computed grids. The latter preserves
  the old trading-card dimensions while fitting three columns within A4:
  the horizontal margin is now 8 mm instead of 10 mm. The user can set
  dimensions and margins; too-small cards or content overflow fail explicitly.
- [x] Chose long-edge portrait duplex: reverse every row of back positions,
  including padding on incomplete sheets. A two-page notice leaves the first
  sheet's reverse blank and all card fronts on odd pages.
- [x] Plain URLs and locale-mapped `manual_url` values are supported; missing
  and non-HTTP(S) URLs have localized placeholders. URLs are not fetched or
  fully validated. The QR has a conservative four-module quiet zone.
- [x] Embedded local images/icons require an `image_credit`/`icon_credit`,
  printed on the corresponding card even when the notice is off. Missing
  credits and remote images/icons show placeholders rather than assuming
  rights; a missing icon needs no placeholder. Missing credited local files
  fail compilation. The example inventory intentionally has no real images
  or manuals.
- [x] Added localized, individually switchable notice sheets to both inventory
  documents and all three checklist entry points. The duplicated notice
  modules allow direct builds without changing the Typst project root; keep
  their text synchronized. The existing checklist source identifies its
  earlier AI assistance; the current assistant's model/version is not known.
- [x] Tested English/German fixture cards at 63.5 × 88.9 and 50 × 75 mm, and
  English at 85 × 120 mm, with notice on/off and local, remote, missing and
  invalid assets/manuals. Checked every front/back ID's mirrored column and
  matching row, including incomplete sheets, and locale-specific PDF links.
  The dated inventory compiled in both languages; the example overview and
  both checklists compiled in both languages with notices on/off. Checklist
  reverse pages were also raster-checked as entirely white. Reviewed rendered
  card fronts and backs; missing credited files and undersized cards fail.
- [~] URLs require human confirmation that they resolve to the correct manual;
  long/dense QR codes require physical scan testing. The dated inventory
  remains Git-ignored, so its translation reordering is local only.

### Example inventory

- [x] Created `cameras_inventory.yaml` with the dated inventory's schema and
  global translations unchanged and 11 fictional, copyable examples covering
  every supported gear category, including fixed-lens/body cameras and both
  direct and wireless microphone outputs.
- [x] Preserved the user's change selecting `cameras_inventory.yaml` in
  `inventory_common.typ`; documented how to select the dated local inventory.
- [x] Verified the global header matches the dated source exactly and the
  examples cover all nine categories with unique IDs. In an isolated copy
  without the dated YAML, both locales compiled with headings on and off;
  all 11 IDs and example translations appeared. The dated inventory also
  compiled when explicitly selected. Inspected the rendered example pages.
- [~] The dated inventory remains Git-ignored. Template examples are not real
  inventory and should be replaced or an actual data file selected.

### New follow-up

- [x] Separated threaded accessories from other accessories, with filters
  first. The other section has individually titled tables for the different
  column layouts and no redundant subgroup rows.
- [x] Added seven ticks outside the y-axis at the sensor diagonal positions;
  aligned the MF and FF labels and retained the 35 mm film sub-label.
- [x] Compiled both locales with headings on and off, verified every visible ID
  and accessory order, checked empty category combinations, and checked tick
  positions against the documented sensor diagonals. Inspected both final
  accessory sections and the chart. The current variants are four pages.
- [x] Added a page break before other accessories when both sections are
  present: without it, the feedback QR was left alone on an extra page.
- [x] Moved change/progress comments into the handoff and removed them from
  source code; documentation comments remain.
- [~] The localized section labels added to the local dated YAML are Git-ignored
  like the other inventory data. Printed QR readability still needs review.

### Baseline

- [x] At the earlier review, the English overview compiled to three pages with
  Typst 0.14.2.
  `pdfinfo` emitted its existing `Suspects object is wrong type` warning.
- [x] The overview loads both images from `images/`; new-format IDs render
  and legacy per-item translation keys remain supported.
- [~] The source YAML is ignored by Git's dated-file rule. Changes to it will
  persist locally but are not automatically included in a commit.
- [x] At the earlier review, rebuilt both languages with headings enabled and
  disabled; each variant was three pages. Inspected English pages, all German pages, and the
  English heading-off camera page. A stress fixture verified repeated camera
  headings across two pages; a localization fixture checked precedence,
  explicit null, legacy IDs, English fallback, and source fallback.
- [~] Review the final design and QR scan quality on a printed copy; automated
  compilation and screen inspection do not establish print readability.

### Requested changes and design options

- [x] Two-level column headings: distinguish main and detail fields in the
  same way as table cells; avoid labels for fields that are not rendered.
- [x] Added a Typst switch for headings, shared across compatible groups and
  repeated on page breaks. Different table layouts retain their own headings.
- [x] Soften and slightly reduce subgroup titles; increase spacing between
  register label, title, subtitle, and tables. Extra whitespace may increase
  page count as the inventory grows.
- [x] Camera bodies now precede fixed-lens cameras below the assembly visual.
- [~] Added concise bilingual legends for common chart and inventory
  abbreviations; user review may identify additional terms.
- [x] Aligned header, footer rule, URL, page count, and final-page feedback
  block with the checklist's structure, while retaining the inventory palette.
  The QR uses the checklist's sizing formula locally; importing the checklist
  helper would require changing the Typst compilation root.
- [x] Migrated 37 German translation records into per-item locale/field maps
  in the local YAML, checking every migrated value against the original.
  Existing top-level ID keys, including legacy IDs, remain supported.
- [x] Replaced the three indicated em-dash translations with null; explicit
  null suppresses fallback, whereas a missing field still falls back. Absent
  detail lines are omitted; missing primary values retain the placeholder.
- [x] Chart: normal-weight MF label; retain FF emphasis; label 35 mm film;
  emphasize MFT less than FF; mark FF/50 mm and MFT/25 mm intersections; add a
  representative 1/4-type sensor (approximately 4 mm diagonal); align line
  labels and move sensor labels toward the axis. The user chose to retain the
  existing 35 mm reference rather than the comment's 30 mm.
- [~] Battery-capacity filtering remains deferred pending a defined rule.

### Completed waves

1. Migrated localization and verified the retained values and fallback rules.
2. Updated the chart and legends; positioned intersections using the existing
   50 mm equivalent line at 50 mm for FF and 25 mm for MFT.
3. Updated headings, grouping, order, spacing and feedback. Visual inspection
   caught overlapping legend text and a German orphan page; both were fixed.
4. Documented configuration and remaining print review in the README and here.

The dated local YAML is Git-ignored, including its migrated translations and
legend/feedback strings. The non-ignored example YAML now supplies these
global strings and can be used without the dated data once included in Git.

## Historical snapshot

Status snapshot: 2026-11-18. This records the existing implementation and
previous session's validation report; it does not claim that builds were
rerun while adding these notes.

## Completed (from `camera_inventory_overview.typ`)

- English/German copy, English fallback, and an explicit print locale.
- Availability filtering, full inventory IDs, and current gear-category
  coverage.
- Separate camera-body and fixed-lens-camera sections, with accessory groups
  arranged by use.
- Photographic angle-of-view chart references and a practical fixed range.
- Checklist-style footer, project QR link, and section source files.
- Both locales keep the full lens table together; chart labels do not overlap.
- Inventory print documentation updated; both locales compiled.

## Previously reported validation

The previous session reported successful Typst compilation of both locales to
three-page PDFs and explicit availability on all 40 records. It also noted a
`pdfinfo` parser warning despite readable output. These results have not been
independently rechecked in this handoff task.

## Deferred or to verify

- Battery-capacity filtering remains deferred; generic gear is counted in the
  PDF.
- Locale selection has since changed; see the current review above.
- Keep inventory availability values explicit; the renderer treats a missing
  value as available.
- Recompile and visually review both locales after future changes to data,
  localization, or layout.

## Workspace note

At handoff creation, `docs/SensorLensSizes2.svg` was already untracked. It was left untouched; its relationship to this inventory work was not assessed.
