// Support module: shared inventory data, localization, styling, and table helpers.
#let print-locale = "en"
#let include-unavailable = false
#let show-table-headings = true
#let project-url = "https://github.com/Troglodyte-me/media_package"

// Change:
// - make this file the design hub for the inventory overview, cards and checklist (and potentially more later) design decisions.
// - centralize color, font, and localization settings for consistent design across inventory prints
//   -- keep as much of the current design decisions and structure intact as possible while centralizing and standardizing them
//   -- ensure that any new design decisions are documented and easily accessible for future updates
//   -- provide clear documentation for contributors and maintainers
// - provide a single source of truth for inventory-related design decisions
//   -- if necessary, rearrange the file structure to maintain logical grouping of design decisions
// --> Color scheme
//   -- re-evaluate the color scheme across all prints for consistency
//   -- ensure color contrast and readability across different print mediums
//   -- choose a cohesive color palette that aligns with the overall design language of the inventory prints, keep the following thoughts in mind:
//      --- primary color for main elements and headings
//      --- a text color for primary content
//      --- secondary color for accents and highlights
//      --- tertiary color for additional accents and subtle highlights
//      --- background and alternate background colors for contrast
//      --- border and text colors for readability
//   -- the color scheme should be friendly to color-blind users and maintain sufficient contrast for readability
//      --- the project aims at photography-related topics, so the color scheme should complement photographic content and not distract from it
//      --- the aimed audience for the inventory prints should find the color scheme visually appealing and easy to read; they are also fire fighters so fire-red and smoke black, anthracite, dark/Navi blue and other high-contrast colors should be considered. 
//      --- From personal experience is the Tableau color palette (blues, oranges, greys) a good reference for high-contrast and visually appealing color combinations - but it should be avoided to use it in a copyrighted or trademark infringing manner.
// --> Font scheme
//   -- define primary and secondary fonts for body and UI elements
//   -- ensure font readability and consistency across prints
//   -- consider font sizes, weights, and styles for hierarchy and emphasis
//   -- choose fonts that complement the overall design and are legible in various print sizes and throughout different print mediums
//   -- ensure font choices are consistent with the overall visual identity of the inventory prints
//   -- consider fonts that are widely available and compatible with different print mediums (as I develop on Win11 on ARM, but through github-Actions the prints might be automatically render in Linux)
//   -- ensure fallback fonts are specified in case the primary fonts are not available on the rendering system
// - define fall-backs for missing elements: 
//   -- set placeholders or default images for missing pictures or icon.
//   -- generate generic images for each gear type (camera, body, lens, filter, accessory and other) as individual SVG file(s). Write the SVG files as code. Utilise a style like ./tools\prints\inventory\images\camera_gear_assembly.svg for consistency. Add these images to the appropriate directory for use. When used as fallback (no image available), these generic images should be displayed with a red cross overlay.
//   -- do the same with the icons, generating generic SVG files for at least three example companies/brands/products and displaying them with a red cross overlay when used as fallback.
//   -- for missing URLs, instead of a fallback graphic, display an appropriate warning (like "URL not available") and when a QR code is expected, do not display a code, but the red cross overlay should be shown together with a warning message.
//   -- the red cross overlay should be used consistently in all relevant cases. It should be clearly visible and not obstruct important content, ensuring that users can easily identify missing elements without being distracted. Therefore having the red color a bit transparent or semi-opaque can help maintain visibility without overwhelming the underlying content.
// 
#let inventory-file = "../" + sys.inputs.at("inventory", default: "cameras_inventory.yaml")
#let inventory = yaml(inventory-file)
#assert(inventory.at("schema_version", default: none) == 1, message: "Unsupported camera inventory schema version.")
#let translations = inventory.at("translations")
#assert(translations.at(print-locale, default: none) != none, message: "The selected print locale has no translation entry.")
#let gear = inventory.at("gear")

#let color-primary = rgb("1a365d")
#let color-secondary = color-primary
#let color-accent = rgb("e97132")
#let color-background = white
#let color-background-alt = rgb("f2f6f7")
#let color-border = rgb("d9e2e5")
#let color-text = rgb("1c2933")
#let color-text-muted = rgb("637580")
#let font-body = "Libertinus Serif"
#let font-ui = "Arial"

#let locale-copy = translations.at(print-locale, default: (:)).at("global", default: (:))
#let english-copy = translations.at("en", default: (:)).at("global", default: (:))
#let copy(key) = {
  let legacy-key = if key.starts-with("lens-") { "lns-" + key.slice(5) } else { key }
  locale-copy.at(key, default: locale-copy.at(legacy-key, default: english-copy.at(key, default: english-copy.at(legacy-key, default: key))))
}
#let locale-terms = translations.at(print-locale, default: (:)).at("terms", default: (:))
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
#let display-field(item, key) = {
  let value = localized-field(item, key)
  let terms = locale-terms.at(key, default: (:))
  if value == none { none } else { terms.at(str(value), default: value) }
}
#let available(item) = item.at("availability", default: true)
#assert(gear.all(item => type(available(item)) == bool), message: "Inventory availability must be a boolean.")
#assert(
  gear.all(item => gear.filter(other => other.at("id", default: none) == item.at("id", default: none)).len() == 1),
  message: "Inventory IDs must be unique.",
)
#let visible-gear = gear.filter(item => available(item) or include-unavailable)

#let copy-footer-title = copy("footer-title") + " · " + datetime.today().display("[year]-[month]-[day]")
#let copy-section-label = copy("section-label")
#let copy-item-label = copy("item-label")
#let copy-empty-value = copy("empty-value")
#let copy-camera-title = copy("camera-title")
#let copy-camera-description = copy("camera-description")
#let copy-assembly-caption = copy("assembly-caption")
#let copy-lens-title = copy("lens-title")
#let copy-lens-description = copy("lens-description")
#let copy-accessories-description = copy("accessories-description")
#let copy-hood-included = copy("hood-included")
#let copy-no-hood = copy("no-hood")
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
#let prefix-for-category(category) = {
  if category in ("camera", "camera-body", "body") { "cam" }
  else if category == "lens" { "lens" }
  else if category in ("filter", "thread-adapter", "iris", "hood") { "filt" }
  else if category == "mount-adapter" { "mnt" }
  else if category == "microphone" { "mic" }
  else { none }
}
#let categorized-gear = gear.filter(item => prefix-for-category(field(item, "category")) != none)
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
#let heading((main, detail)) = [
  #text(font: font-ui, size: 7pt, weight: "bold", fill: color-background)[#main]
  #if detail != none and detail != "" [
    #linebreak()#text(font: font-ui, size: 6.2pt, fill: rgb("cbd8e1"))[#detail]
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
#let draw-table(widths, labels, rows, row-inset: 3.5pt) = table(
  columns: widths,
  inset: (x, y) => if show-table-headings and y == 0 { (x: 4pt, y: 4.5pt) } else { (x: 4pt, y: row-inset) },
  align: left,
  stroke: (x, y) => if show-table-headings and y == 0 { (bottom: 1pt + color-accent) } else { (bottom: 0.35pt + color-border) },
  fill: (x, y) => if show-table-headings and y == 0 { color-primary } else if calc.even(y) { color-background-alt } else { color-background },
  ..if show-table-headings { (table.header(repeat: true, ..labels.map(heading)),) } else { () },
  ..rows.flatten(),
)
