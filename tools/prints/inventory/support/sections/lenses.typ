// Support module: render the lens section of the inventory overview.
#import "../inventory_common.typ": *

#let render-lenses() = {
  let lenses = {
    visible-gear
      .filter(item => category(item) == "lens")
      .sorted(key: item => (
        sort-text(field(item, "mount")),
        numeric-thread(if field(item, "specs") == none { none } else { field(item, "specs").at("filter_thread", default: none) }),
        sort-text(display-field(item, "location")),
        minimum-focal-length(item),
        widest-aperture-number(item),
        sort-text(field(item, "brand")),
        sort-text(field(item, "model")),
        id-suffix(item),
      ))
  }
  let hood-label(item) = {
    let value = field(item, "hood_included")
    assert(
      value == none or type(value) == bool or (type(value) == str and value in ("yes", "no")),
      message: str(field(item, "id")) + ": hood_included must be a boolean (legacy yes/no strings are also accepted).",
    )
    if value == true or value == "yes" {
      copy-hood-included
    } else if value == false or value == "no" {
      copy-no-hood
    } else {
      none
    }
  }
  let lens-rows = lenses.map(item => {
    let specs = field(item, "specs")
    let filter-thread = if specs == none { none } else { specs.at("filter_thread", default: none) }
    let filter = if filter-thread == none { copy-empty-value } else { clean(filter-thread) + unit-millimeter }
    let hood = hood-label(item)
    let connector = display-field(item, "mount_connector")
    let focus = if specs == none { copy-empty-value } else { clean(locale-terms.at("focus", default: (:)).at(str(specs.at("focus", default: none)), default: specs.at("focus", default: none))) }
    let lens-type = display-field(item, "lens_type")
    (
      id-cell(item),
      item-icon-cell(item),
      cell(linked-name(item, [#clean(field(item, "brand")) #symbol-middle-dot #clean(field(item, "model"))]), detail: field(item, "serial_id")),
      cell(if specs == none { copy-empty-value } else { clean(specs.at("length", default: none)) + symbol-middle-dot + clean(specs.at("aperture", default: none)) }, detail: lens-type),
      cell(focus + symbol-middle-dot + clean(field(item, "mount")), detail: connector),
      cell(filter, detail: hood),
      cell(clean(display-field(item, "location")), detail: display-field(item, "notes")),
    )
  })
  let lens-has-spec = key => lenses.any(item => {
    let specs = field(item, "specs")
    specs != none and specs.at(key, default: none) != none
  })
  let optics-heading = (
    if lens-has-spec("length") { copy("focal-length") } else { none },
    if lens-has-spec("aperture") { copy("aperture") } else { none },
  ).filter(label => label != none).join(symbol-middle-dot)
  let connection-heading = (
    if lens-has-spec("focus") { copy("focus") } else { none },
    if lenses.any(item => field(item, "mount") != none) { copy("mount") } else { none },
  ).filter(label => label != none).join(symbol-middle-dot)
  let lens-columns = (
    (copy("id"), none),
    ("", none),
    (copy("brand") + symbol-middle-dot + copy("model"), copy("serial-no")),
    (if optics-heading == "" { copy("focal-length") } else { optics-heading }, copy("lns-type")),
    (if connection-heading == "" { copy("focus") + " / " + copy("mount") } else { connection-heading }, copy("system")),
    (copy("filter-diameter"), copy("hood")),
    (copy("location-label"), copy("notes-label")),
  )
  [
    #section(copy-lens-title, copy-lens-description, lenses.len())
    #align(center)[#image("../../images/perception_length.svg", width: 100%)]
    #stack(
      dir: ttb,
      spacing: 3pt,
      align(center, text(font: font-ui, size: 7pt, fill: color-text-muted)[#copy("lns-chart-caption", group: "lenses")]),
      align(right, text(font: font-ui, size: 6.5pt, fill: color-text-muted)[#copy("lns-chart-formula", group: "lenses")]),
      text(font: font-ui, size: 6.5pt, fill: color-text-muted)[#copy("chart-legend", group: "lenses")],
    )
    #v(10pt)
    #draw-table(
      (0.62fr, 8mm, 1.42fr, 1.42fr, 1.35fr, 1.03fr, 1.9fr),
      lens-columns,
      lens-rows,
      row-inset: 2.5pt,
    )
  ]
}
