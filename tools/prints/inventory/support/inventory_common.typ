// Shared print data loader, localization, design tokens, and table helpers.
// Design centralization: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// User settings: select locale, source files, availability, and table-heading visibility here.
#import "../../support/design_tokens.typ": *

#let print-locale = sys.inputs.at("locale", default: "de")
#let include-unavailable = false
#let show-table-headings = true
#let project-url = "https://github.com/Troglodyte-me/media_package"
#let static-text = yaml("static_text.yaml")
#assert(static-text.at("global", default: none) != none, message: "Static text must include the global context.")
#assert(static-text.at("global").at("en", default: none) != none, message: "Static text must include English global copy.")
#assert(static-text.at("global").at(print-locale, default: none) != none, message: "Static text has no global copy for the selected print locale.")

// The first numbered content page follows the optional notice and blank reverse.

// Change: 
//  - Photos linked in YAML are currently not displayed. Most likely, this is due to wrong link paths in the YAML. Correct the paths to point to the actual image locations (if an image is actually available, by scheme ID + file name: "_XXX00/file_name.abc")
//    -- ensure that all referenced image paths in the YAML files are correct and accessible.
//  - review translations for completeness and accuracy
//  - review translation feature: some text, that is not available in the "translated:" section and only available in English, still is translated into German (e.g. lens_type).
//    -- only focus the features in the TYP script to what is actually necessary and avoid redundant translations.
//    -- clean the code of inactive sections
//  - ensure that all inventory items have consistent and correct metadata, such as mount types and serial IDs.
//  - the "inventory_other_20261208.yaml" file should be reviewed for consistency. Given I've just added new entries with little to none data, the TYP script currently causes errors and doesn't finish successfully.
//  - use the current real data in the *_20261208-YAML inventory files for ...
//    -- ensure that the TYP script correctly processes the real data from these YAML files
//    -- verify that all new entries in the *_20261208-YAML inventory files are correctly handled by the TYP script
//    -- check for any missing or inconsistent metadata in the new entries
//    -- update the template YAML files (without date-stamp)

#let category-inputs = (
  ("cameras", "inventory_cameras.yaml"),
  ("lenses", "inventory_lenses.yaml"),
  ("filters", "inventory_filters.yaml"),
  ("other", "inventory_other.yaml"),
)
#let legacy-inventory-name = sys.inputs.at("inventory", default: none)
#let has-category-overrides = category-inputs.any(((key, _)) => sys.inputs.at(key, default: none) != none)
#assert(
  legacy-inventory-name == none or not has-category-overrides,
  message: "Use either --input inventory=FILE or the modular cameras/lenses/filters/other inputs, not both.",
)
#let legacy-inventory = if legacy-inventory-name == none { none } else { yaml("../" + legacy-inventory-name) }
#assert(
  legacy-inventory == none or legacy-inventory.at("schema_version", default: none) == 1,
  message: "Unsupported camera inventory schema version.",
)
#let translations = if legacy-inventory == none { (:) } else { legacy-inventory.at("translations", default: (:)) }
#let load-category((key, default-file)) = {
  let file = sys.inputs.at(key, default: default-file)
  let records = yaml(file)
  assert(type(records) == array, message: key + " inventory source must be a YAML list: " + file)
  assert(records.all(item => type(item) == dictionary), message: key + " inventory entries must be YAML mappings.")
  records
}
#let gear = if legacy-inventory == none {
  category-inputs.map(load-category).flatten()
} else {
  legacy-inventory.at("gear")
}
#assert(gear.all(item => type(item) == dictionary), message: "Inventory entries must be YAML mappings.")

#let copy(key, group: "global") = {
  let locale-copy = static-text.at(group, default: (:)).at(print-locale, default: (:))
  let english-copy = static-text.at(group, default: (:)).at("en", default: (:))
  assert(key in english-copy, message: "Missing English static text key \"" + key + "\" in context \"" + group + "\".")
  locale-copy.at(key, default: english-copy.at(key))
}
#let locale-terms = static-text.at("global").at(print-locale).at("terms", default: (:))
#let localized-field(item, key) = {
  let id = str(item.at("id", default: ""))
  let legacy-id = if id.match(regex("^[A-Z]{3}[0-9]+$")) != none {
    lower(id.slice(0, 3)) + "-" + id.slice(3)
  } else { id }
  for locale in (print-locale, "en") {
    let local = item.at("translations", default: (:)).at(locale, default: (:))
    let items = translations.at(locale, default: (:)).at("gear", default: (:))
    for fields in (local, items.at(id, default: (:)), items.at(legacy-id, default: (:))) {
      if key in fields { return fields.at(key) }
    }
  }
  item.at(key, default: none)
}
#let current-localized-field(item, key) = {
  let id = str(item.at("id", default: ""))
  let legacy-id = if id.match(regex("^[A-Z]{3}[0-9]+$")) != none {
    lower(id.slice(0, 3)) + "-" + id.slice(3)
  } else { id }
  for locale in (print-locale, "en") {
    let local = item.at("translations", default: (:)).at(locale, default: (:))
    if key in local { return local.at(key) }
    let legacy-gear = translations.at(locale, default: (:)).at("gear", default: (:))
    for fields in (legacy-gear.at(id, default: (:)), legacy-gear.at(legacy-id, default: (:))) {
      if key in fields { return fields.at(key) }
    }
  }
  let source = item.at(key, default: none)
  if type(source) == dictionary {
    source.at(print-locale, default: source.at("en", default: none))
  } else {
    source
  }
}
#let display-field(item, key) = {
  let value = localized-field(item, key)
  let terms = locale-terms.at(key, default: (:))
  if value == none { none } else { terms.at(str(value), default: value) }
}
#let manual-url-for-link(item) = {
  let value = current-localized-field(item, "manual_url")
  if value == none or type(value) != str or value.trim() == "" {
    none
  } else if value.trim().match(regex("^https?://[^\\s/?#]+([/?#][^\\s]*)?$")) == none {
    none
  } else {
    value.trim()
  }
}
#let item-icon(item) = {
  let path = item.at("icon_path", default: none)
  let credit = item.at("icon_credit", default: none)
  if (
    type(path) == str and path.trim() != "" and
    not path.trim().starts-with("http://") and
    not path.trim().starts-with("https://") and
    type(credit) == str and credit.trim() != ""
  ) {
    image(path.trim(), width: 7mm, height: 7mm, fit: "contain")
  } else {
    none
  }
}
#let item-icon-cell(item) = align(top + center, item-icon(item))
#let linked-name(item, body) = {
  let url = manual-url-for-link(item)
  if url == none { body } else { link(url, body) }
}
#let available(item) = item.at("availability", default: true)
#assert(gear.all(item => type(available(item)) == bool), message: "Inventory availability must be a boolean.")
#assert(
  gear.all(item => gear.filter(other => other.at("id", default: none) == item.at("id", default: none)).len() == 1),
  message: "Inventory IDs must be unique.",
)
#let visible-gear = gear.filter(item => available(item) or include-unavailable)

#let copy-footer-title = copy("footer-title", group: "overview") + " · " + datetime.today().display("[year]-[month]-[day]")
#let copy-section-label = copy("section-label", group: "overview")
#let copy-item-label = copy("item-label")
#let copy-empty-value = copy("empty-value")
#let copy-camera-title = copy("camera-title", group: "cameras")
#let copy-camera-description = copy("camera-description", group: "cameras")
#let copy-assembly-caption = copy("assembly-caption", group: "cameras")
#let copy-lens-title = copy("lns-title", group: "lenses")
#let copy-lens-description = copy("lns-description", group: "lenses")
#let copy-accessories-description = copy("accessories-description", group: "filters")
#let copy-hood-included = copy("hood-included", group: "other")
#let copy-no-hood = copy("no-hood", group: "other")
#let symbol-middle-dot = copy("symbol-middle-dot")
#let unit-millimeter = copy("unit-millimeter")
#let symbol-thread-step = copy("symbol-thread-step")

#let clean(value) = if value == none { copy-empty-value } else { str(value) }
#let field(item, key) = item.at(key, default: none)
#let sensor-text(value) = if type(value) == dictionary {
  clean(value.at("type", default: none)) + symbol-middle-dot + clean(value.at("size", default: none))
} else {
  clean(value)
}
#let resolution-text(item) = {
  let pixel = display-field(item, "pixel")
  if pixel != none {
    clean(pixel)
  } else if field(item, "megapixels") != none {
    clean(field(item, "megapixels")) + " MP"
  } else {
    copy-empty-value
  }
}
#let id-suffix(item) = {
  let parts = str(field(item, "id")).split("-")
  if parts.len() > 1 { parts.last() } else { str(field(item, "id")) }
}
#let sort-text(value) = if value == none { "~" } else { str(value) }
#let megapixel-sort(item) = {
  let megapixels = field(item, "megapixels")
  if megapixels != none {
    float(str(megapixels))
  } else {
    let pixel = field(item, "pixel")
    let parts = if pixel == none { () } else { str(pixel).split(" MP") }
    if parts.len() > 1 { float(parts.first()) } else { 1e9 }
  }
}
#let minimum-focal-length(item) = {
  let specs = field(item, "specs")
  let length = if specs == none { none } else { specs.at("length", default: none) }
  let parts = if length == none { () } else { str(length).split("mm") }
  if parts.len() > 1 { float(parts.first().split("-").first()) } else { 1e9 }
}
#let widest-aperture-number(item) = {
  let specs = field(item, "specs")
  let aperture = if specs == none { none } else { specs.at("aperture", default: none) }
  if aperture == none { 1e9 } else { float(str(aperture).replace("f/", "").split("-").first()) }
}
#let numeric-thread(value) = if value == none { 1e9 } else { float(str(value).replace("mm", "")) }
#let category(item) = lower(str(field(item, "category")))
#let prefix-for-category(category-name) = {
  if category-name in ("camera", "camera-body", "body") { "cam" }
  else if category-name == "lens" { "lens" }
  else if category-name in ("filter", "thread-adapter", "iris", "hood") { "filt" }
  else if category-name == "mount-adapter" { "mnt" }
  else if category-name == "microphone" { "mic" }
  else if category-name in ("extension-tube", "flash", "battery", "other") { "oth" }
  else { none }
}
#let categorized-gear = gear.filter(item => prefix-for-category(category(item)) != none)
#assert(categorized-gear.len() == gear.len(), message: "An inventory category is not wired to an overview section.")
#let heading-for(items, fields, fallback: "Other") = {
  let labels = fields
    .filter(((label, key)) => items.any(item => item.at(key, default: none) != none))
    .map(((label, key)) => label)
  if labels.len() == 0 { fallback } else { labels.join(symbol-middle-dot) }
}
#let subline(value) = text(font: font-ui, size: 6.5pt, fill: color-text-muted)[#value]
#let cell(main, detail: none) = if detail == none or detail == "" {
  text(weight: "medium")[#main]
} else {
  [#text(weight: "medium")[#main] #linebreak() #subline(detail)]
}
#let id-cell(item) = cell(field(item, "id"), detail: if available(item) { none } else { copy("unavailable") })
// Change: 
//  - do not print zoom factor here
//  - move the zoom factor into the notes instead (if not already provided)
#let heading((main, detail)) = [
  #text(font: font-ui, size: 7pt, weight: "bold", fill: color-background)[#main]
  #if detail != none and detail != "" [
    #linebreak()#text(font: font-ui, size: 6.2pt, fill: color-white-soft)[#detail]
  ]
]
#let section(title, strap, count) = [
  #text(font: font-ui, size: 7pt, weight: "bold", fill: color-secondary)[#copy-section-label #count #copy-item-label]
  #v(8pt)
  #text(font: font-ui, size: 18pt, weight: "bold", fill: color-primary)[#title]
  #v(4pt)
  #text(font: font-ui, size: 7.5pt, fill: color-text-muted)[#strap]
  #v(10pt)
]
#let table-group(title, rows, columns) = if rows.len() == 0 { () } else {
  (
    (table.cell(
      colspan: columns,
      fill: color-background,
      stroke: none,
      inset: (x: 4pt, top: 9pt, bottom: 4pt),
      text(font: font-ui, size: 9pt, weight: "medium", fill: color-text-muted)[#title],
    ),),
  ) + rows
}
// Change: 
//  - only print true mm
//  - never print equivalent mm
//  - either rewrite the YAML's to include equivalent mm into the notes, or dynamically include them through TYP script (if available)
#let draw-table(widths, labels, rows, row-inset: 3.5pt) = table(
  columns: widths,
  inset: (x, y) => if show-table-headings and y == 0 { (x: 4pt, y: 4.5pt) } else { (x: 4pt, y: row-inset) },
  align: left,
  stroke: (x, y) => if show-table-headings and y == 0 { (bottom: 1pt + color-accent) } else { (bottom: 0.35pt + color-border) },
  fill: (x, y) => if show-table-headings and y == 0 { color-primary } else if calc.even(y) { color-background-alt } else { color-background },
  ..if show-table-headings { (table.header(repeat: true, ..labels.map(heading)),) } else { () },
  ..rows.flatten(),
)
