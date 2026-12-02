// Support module: render the accessory sections of the inventory overview.
#import "../inventory_common.typ": *

#let render-accessories() = {
  let accessory-categories = ("filter", "thread-adapter", "iris", "hood")
  let accessories = {
    visible-gear
      .filter(item => item.at("category", default: none) in accessory-categories)
      .sorted(key: item => (
        numeric-thread(field(item, "filter_thread")),
        numeric-thread(field(item, "outer_thread")),
        sort-text(field(item, "location")),
        sort-text(field(item, "filter_type")),
        sort-text(field(item, "brand")),
        sort-text(field(item, "model")),
        id-suffix(item),
      ))
  }
  let filters = accessories.filter(item => field(item, "category") == "filter")
  let thread-accessories = accessories.filter(item => field(item, "category") in ("thread-adapter", "iris", "hood"))
  let accessory-rows(items) = items.map(item => {
    let thread = field(item, "filter_thread")
    let outer = field(item, "outer_thread")
    let thread-label = if thread == none {
      copy-empty-value
    } else if outer == none {
      clean(thread) + unit-millimeter
    } else {
      clean(thread) + symbol-thread-step + clean(outer) + unit-millimeter
    }
    let title = clean(field(item, "model"))
    let description = clean(display-field(item, "description"))
    let brand-detail = (display-field(item, "filter_type"), field(item, "serial_id"))
      .filter(value => value != none and value != "")
      .join(symbol-middle-dot)
    (
      id-cell(item),
      cell(clean(field(item, "brand")), detail: brand-detail),
      cell(title, detail: if description == copy-empty-value { none } else { description }),
      cell(thread-label),
      cell(clean(display-field(item, "location"))),
      cell(clean(display-field(item, "notes"))),
    )
  })
  let accessory-columns = (
    (copy("id"), none),
    (copy("brand"), copy("camera-type-label") + symbol-middle-dot + copy("serial-no")),
    (copy("model"), copy("description")),
    (copy("threads-diameter") + symbol-middle-dot + copy("outer-thread"), none),
    (copy("location-label"), none),
    (copy("notes-label"), none),
  )
  let mount-adapters = visible-gear.filter(item => field(item, "category") == "mount-adapter")
  let mount-adapter-rows = mount-adapters.map(item => (
    id-cell(item),
    cell(clean(field(item, "brand")) + symbol-middle-dot + clean(field(item, "model")), detail: display-field(item, "description")),
    cell(clean(display-field(item, "location"))),
    cell(clean(display-field(item, "notes"))),
  ))
  let microphones = visible-gear.filter(item => field(item, "category") == "microphone")
  let microphone-rows = microphones.map(item => {
    let specs = field(item, "specs")
    let connector = if specs == none { none } else { specs.at("output_connector", default: specs.at("rx_output", default: none)) }
    let identification = (field(item, "brand"), field(item, "model"))
      .filter(value => value != none and value != "")
      .join(" ")
    (
      id-cell(item),
      cell(clean(display-field(item, "description")), detail: if identification == "" { none } else { identification }),
      cell(clean(connector)),
      cell(clean(display-field(item, "location")), detail: display-field(item, "notes")),
    )
  })
  let accessory-table(title, widths, labels, rows) = [
    #block(sticky: true, width: 100%)[
      #text(font: font-ui, size: 9pt, weight: "medium", fill: color-text-muted)[#title]
      #v(4pt)
    ]
    #draw-table(widths, labels, rows)
  ]
  [
    #if accessories.len() > 0 [
      #section(copy("filter-group-title"), copy-accessories-description, accessories.len())
      #draw-table(
        (0.62fr, 1.0fr, 2.22fr, 1.0fr, 0.82fr, 1.85fr),
        accessory-columns,
        table-group(copy("filters-title"), accessory-rows(filters), 6)
          + table-group(copy("thread-group-title"), accessory-rows(thread-accessories), 6),
      )
    ]
    #if mount-adapters.len() + microphones.len() > 0 [
      #if accessories.len() > 0 { pagebreak() }
      #block(sticky: true)[
        #section(copy("other-accessories-title"), copy("other-accessories-description"), mount-adapters.len() + microphones.len())
      ]
    ]
    #if mount-adapters.len() > 0 [
      #accessory-table(
        copy("mount-adapter-title"),
        (0.62fr, 2.2fr, 0.9fr, 2fr),
        ((copy("id"), none), (copy("item"), copy("description")), (copy("location-label"), none), (copy("notes-label"), none)),
        mount-adapter-rows,
      )
    ]
    #if microphones.len() > 0 [
      #v(10pt)
      #accessory-table(
        copy("microphone-title"),
        (0.62fr, 2.4fr, 1.65fr, 2fr),
        ((copy("id"), none), (copy("description"), copy("brand") + symbol-middle-dot + copy("model")), (copy("connector"), none), (copy("location-label"), copy("notes-label"))),
        microphone-rows,
      )
    ]
  ]
}
