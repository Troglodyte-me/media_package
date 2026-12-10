# Camera Inventory Print: Conversation Record

This is a handoff summary of the relevant exchange, not a verbatim export of
the full session logs.

## Review request

The user wrote:

> look at my file's comments. I've maintained the previous requests and
> comments and added some new. Done requests and open requests are marked
> accordingly. Review them intensely and feedback me on how to apply them.
> Ensure the requested changes doesn't make it worse (e.g. by being
> contradictionally, too vague etc). Do not yet make any change but ask for
> clarification and give general feedback

They asked for an intensive review of the checklist/comments in
`camera_inventory_overview.typ`, feedback on applying the requests without
contradiction or vagueness, and no changes at that stage.

The assistant recommended:

- Clarify checkbox status markers and mark superseded requests.
- Use precise, non-statistical language for the conceptual focal-length chart
  (for example, describe 50 mm as a common full-frame "normal" reference, not
  literal human vision; avoid "confidence interval" for an illustrative
  range), explain crop-factor notation, and define the fixed equivalent-
  focal-length range.
- Decide how missing availability values should be handled.
- Define translation coverage and generic-gear aggregation rules, including
  whether variants such as battery capacities remain distinct.
- Ensure displayed IDs remain unambiguous and categories (including audio and
  mount adapters) are represented; do not force unnatural accessory groups.
- Keep subjective visual requests and QR/font requirements concrete, including
  destination, space, and font-fallback expectations.
- Work in order: data/schema, localization, chart, then layout and rendered-PDF
  review.

## Start-work request

The user replied:

> this looks all quite good and promissing. Please start the process. Do it
> economically and in waves if you need to preserve your capacities. Make
> brakes, ask questions/for feedback whenever you feel like requiring it. To
> check your own progress, check off any task you've completed and/or add your
> own comments or compliment mine as you see fit. --> [ ] = open; [~] =
> incomplete/with changes; [x] = done
>
> Also read-access any file you need to complete the task, and (within the GIT
> project) you may also write results to any file. If you can, utilize
> structuring a long file into subsection-files so that the code becomes
> better maintainable and code portions (potentialy) re-useable. Comment and
> document the code you produce and include signing it with your name,
> version, current date as well as in my/my projects name.

The assistant reported a completed implementation wave: the German lens table
fit on page 2; the chart caption/formula no longer overlapped; `cam-04`'s
location was restored; inventory documentation was updated; and both locales
compiled to three-page PDFs. It also reported that all 40 gear records had
explicit availability values, while battery-capacity filtering remained
deferred. That validation is historical and was not rerun for this handoff.

## Current request

The user wrote:

> ok. Add some files to outsource thinking, our conversation and mission - as
> well as any progress made so far.

These handoff notes were added under `handoff/` and linked from the inventory
README.

## Review and redesign request: 2026-11-29

The user asked to review the new change comments in the overview and its
dependencies, brainstorm solutions before redesigning, keep the handoff files
up to date with comments, completed work and blockers, document changes, and
improve the output in successive intervals. They welcomed feedback and
clarifying questions.

Those requests were recorded in `progress.md` along with the alternatives,
baseline, and open decisions.

The user chose camera bodies first, one heading per compatible group with
page-break repetition, the existing inventory palette, migration of item
translations into the local YAML, explicit-null suppression, and the existing
35 mm chart reference. Implementation and verification are recorded in
`progress.md`; battery filtering and printed-output review remain open.

## Follow-up request: 2026-11-29

The user liked the previous changes and asked to continue with the newer
comments, move change requests into the handoff, and leave only documentation
comments in the code.

From `inventory_common.typ`:

> the accessories are currently listing two different types of items: those
> directly attached to the camera via filter threads on one hand and
> everything else on the other hand.
>
> The filter-thread accessories should be grouped separately from the other
> accessories and split into distinct sections.
>
> The non-filter-thread accessories should be listed separately after the
> filter-thread accessories. Sub-groups should be avoided. Especially if
> there are no sub-groups each table should have one fitting title, so audience
> knows what they are looking at, when the columns are distinct from other
> tables.
>
> If space is an issue after the filter-thread accessories, consider adding a
> page break before listing the non-filter-thread accessories.
>
> Ensure that in the threaded accessories section, the actual filters are on
> top and other filter-threaded accessories follow below them.

From `images/perception_length.svg`:

> in addition to selected reference lines, add tick-marks outside the graph
> area for each sensor where it intersects with the y-axiss (you can thereby
> correct any placement issue due to font size)

## Example inventory request: 2026-11-29

The user requested a lean `cameras_inventory.yaml` distilled from the dated
inventory, with global values unchanged and a simple development example for
each gear subgroup, based on the existing commented templates. The overview
should compile with it, and the work should be recorded in the handoff.

## Card-print follow-up: 2026-12-02

The user requested YAML-based duplex trading cards, readable front image and
identity, a prominent manual QR on the back, category-specific camera/lens/
filter details, scalable dimensions, useful errors, and a consistent
per-item translation order. Location and notes are excluded from card backs.
They also requested authorship, usage, image-credit, and AI-assistance notices.

The user selected a switchable notice sheet with a blank reverse and localized
text, local assets with explicit placeholders for missing/remote images and
manuals, and notice coverage for inventory overview and equipment checklists.
No AI model version was supplied; do not invent one. Use the existing
per-item locale-to-field translation structure, consistently ordered.

The card comments also requested a handheld standard-size starting point,
relative measures, a grid that stays aligned for partial sheets, shared visual
styling, explicit handling of invalid or absent data, and maintainable settings
for non-specialists. The chosen design computes an A4 grid from card size and
margins, mirrors backs row by row for long-edge printing, and checks for
overflow rather than silently clipping long text.

To avoid assuming third-party rights, local assets need an explicit credit
before embedding, with that credit printed on the card. Remote assets are not
retrieved. The optional localized notice describes project authorship, reuse,
third-party rights, and the known AI assistance; the blank reverse keeps
duplex sheets aligned. The README records the settings and asset schema.
Physical printer alignment, actual QR scans, manual destinations, and asset
permissions still need user review.

## Card presentation follow-up: 2026-12-02

The user asked for clearly dynamic YAML data, a switch between card layouts,
more project-consistent color, a more pleasant notice page, and a commented
source preamble covering attribution and usage. They chose the template as the
portable default and clarified that the alternative layout is one card per
page, each front followed by its back. Both layouts use A4 for duplex printing.
The dated file can be selected explicitly at compile time; it remains local
and Git-ignored.

## Print organization and automation: 2026-12-02

The user asked for document-appropriate source preambles, a clear separation
between printable documents and support files, and a working Typst-to-PDF
GitHub Action. They clarified that support changes should trigger builds
without producing standalone support PDFs, and that the checklist template
should not be compiled by the Action.

The user preferred downloadable workflow artifacts provided they are easy
to find, with a stable README link. The print guide links to the workflow
run list and explains artifact download and expiry. The actual Actions run
will need verification once the changes are pushed.

## Documentation handoff: 2026-12-02

The user asked for a complete handoff for future assistants, technical
maintainers and non-technical users. The print guide now explains how to
download and test-print PDFs; the inventory guide covers local data, builds
and common problems; the mission and progress notes preserve the architecture,
decisions, validation and outstanding checks.

## Shared design, YAML and placeholders: 2026-12-05

The user asked for feedback on the newest change-comments in `tools/prints/`,
especially design centralization, YAML organization, generic SVG fallbacks and
AI attribution. Before editing, feedback identified three risks: replacing
the checklist's distinct fire-service palette without permission, breaking
the single-file inventory input contract during a broad YAML split, and
silently excluding valid inventory items that lack images/manuals.

The user chose:

- Apply one shared design system to all print documents and move the checklist
  to the existing inventory navy/orange palette.
- Keep each inventory input YAML intact; move static card UI copy to its own
  YAML file rather than introducing a general YAML merge layer.
- Keep all cards by default; make the image/manual filter a documented,
  optional setting.
- Create six neutral gear illustrations and three distinct fictional,
  photography/field-equipment-themed brand-style icons. Do not copy real marks.

Implementation and verification status is in `progress.md`. AI assistance for
this wave: AI assistant using Copilot SDK in VS Code; model/version not
supplied. Existing checklist design attribution to Mammouth.AI and Gemini 3.5
Flash remains documented separately.

## Modular inventory and print review: 2026-12-10

The user asked to carry out the remaining `Change:` comments under
`tools/prints/`, record implementation and useful findings in the handoffs,
and prioritize print-audience usability. Clarification already supplied:

- Use `static_text.yaml` and the four undated category YAMLs as defaults.
  Dated category YAMLs are real-inventory references, not defaults.
- Defer MVP-style records and non-tabular presentation to future app work.

Implemented decisions and their rationale are detailed in the matching
2026-12-10 section of `progress.md`. In brief, the print stays tabular and
concise, while the app-view idea remains a separate future design question.
The loader supports per-category replacements and retains the prior combined
input for compatibility; the guide warns that an unselected category still
uses examples, so a complete real inventory must explicitly select all four
dated files. The card-only copy file was removed after its labels were moved
into the shared static-text structure. The exposure-triangle SVG's explicit
deferral was respected.

The dated overview was visually inspected on its camera, filter, and other
accessory pages; this confirmed that the table geometry remains usable for
realistic text volume. Physical print alignment, QR scanning, manual URL
destinations, and image/icon rights remain outside what compilation and
screen rendering can prove.

## Final schema and exposure-guide follow-up: 2026-12-10

The user asked to compare the default templates with actual inventory data,
repair problems in either input form, align record keys and hierarchy so
modular and legacy files remain interchangeable, and finish the exposure
triangle and all its sub-elements as the overview's first content page.

The fictional modular and combined examples now have the same 14 IDs and
categories and matching per-item key hierarchies. English/source values use
top-level gear fields in the current examples, German overrides use
`translations.de`, `hood_included` is boolean in new examples, and
`focal_length_equiv_35mm` is the canonical fixed-camera key. Renderers retain
compatibility with legacy yes/no hood strings and the older focal-length key.
Optional/null real fields and real-only details remain accepted; dated local
inventory files were kept out of version control. The localized manual-URL
lookup now also honors documented English fallback while preserving explicit
null suppression.

The exposure artwork is original SVG generated from
`scripts/generate_exposure_assets.py`: 43 reusable component illustrations,
plus English and German triangle diagrams. The notice remains unnumbered in
front; the triangle is the first numbered content page. Visual review found
and corrected an SVG text-stroke inheritance problem before completion.
Typst 0.14.2 successfully built overviews and cards in both languages for
modular defaults, dated modular data, the combined example, and dated combined
data. Physical print quality, printer alignment, QR scans, external URLs and
asset rights still require human checks.
