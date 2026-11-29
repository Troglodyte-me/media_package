# Camera Inventory Print

The bilingual camera inventory PDF is generated from `inventory_overview.typ`.
Shared data, localization, and table helpers live in `inventory_common.typ`;
the camera, lens, and accessory sections are in `sections/`.

## Data and localization

- `cameras_inventory.yaml` is the input selected by `inventory_common.typ`.
  It contains fictional, copyable examples for each supported category.
  Replace the examples with your own data or select another YAML file in
  `inventory_common.typ`. Keep `schema_version` at `1` unless the Typst
  renderers are updated for a new schema.
- Each gear record has a stable, unique ID, a category, and an `availability`
  boolean. Missing availability is treated as available. By default, unavailable
  items are omitted; change `include-unavailable` in
  `inventory_common.typ` to include them.
- Set `print-locale` in `inventory_common.typ` to `en` or `de`. UI strings
  and shared terms are under the top-level `translations` map. Store item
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
- IDs use uppercase category prefixes followed by digits, without a hyphen.
  The renderer checks schema version, category coverage, ID uniqueness, and
  availability types during compilation.
- The dated personal inventory is ignored by Git. To render it instead of the
  examples, change the input filename in `inventory_common.typ` to
  `cameras_inventory_20261110.yaml`; keep that file available locally.

## Layout

- Set `show-table-headings` in `inventory_common.typ` to `false` to hide
  headings. Compatible groups share a heading; enabled headings repeat when a
  table continues on another page.
- `project-url` in the same file controls the footer link and the final-page
  feedback link and QR code. Camera bodies precede fixed-lens cameras.
- Filters and other thread-mounted accessories form their own section, with
  filters first. Other accessories follow in separately titled tables, starting
  on a new page when both sections contain items.

## Build and review

From this directory, compile with Typst:

```powershell
typst compile inventory_overview.typ inventory_overview.pdf
```

Review the resulting PDF in both locales after changing translations or layout.
The overview uses the `tiaoma` Typst package for its feedback QR code. Its
perception chart is conceptual, spans actual focal lengths from 0 to 200 mm,
and deliberately omits longer lenses. Sensor-type labels are nominal; the
1/4-type example uses an approximate 4 mm diagonal.

## Handoff notes

For contributors or assistants picking up this work, see
[`handoff/mission.md`](handoff/mission.md),
[`handoff/conversation.md`](handoff/conversation.md), and
[`handoff/progress.md`](handoff/progress.md).
