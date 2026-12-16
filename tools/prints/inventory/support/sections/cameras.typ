// Support module: render the camera section of the inventory overview.
#import "../inventory_common.typ": *

#let render-cameras() = {
  let cameras = {
    visible-gear
      .filter(item => category(item) in ("camera", "camera-body", "body"))
      .sorted(key: item => (
        sort-text(field(item, "mount")),
        sort-text(display-field(item, "location")),
        megapixel-sort(item),
        sort-text(field(item, "brand")),
        sort-text(field(item, "model")),
        id-suffix(item),
      ))
  }
  let fixed-lens-cameras = cameras.filter(item => category(item) == "camera")
  let camera-bodies = cameras.filter(item => category(item) in ("camera-body", "body"))
  let camera-rows(items) = items.map(item => {
    let serial = field(item, "serial_id")
    let lens = field(item, "lens_specs")
    let actual = if lens == none { none } else { lens.at("focal_length_actual", default: lens.at("length", default: none)) }
    let equivalent = if lens == none { none } else { lens.at("focal_length_equiv_35mm", default: lens.at("focal_length_equivalent_35mm", default: none)) }
    let aperture = if lens == none { none } else { lens.at("aperture_range", default: lens.at("aperture", default: none)) }
    let zoom = if lens == none { none } else { lens.at("zoom_optical", default: none) }
    let optics = if field(item, "mount") != none {
      clean(field(item, "mount"))
    } else if actual != none {
      clean(actual)
    } else {
      copy-empty-value
    }
    let optics-detail = (
      if aperture == none { none } else { clean(aperture) },
      if display-field(item, "camera_type") == none { none } else { display-field(item, "camera_type") },
    ).filter(value => value != none).join(symbol-middle-dot)
    let existing-notes = display-field(item, "notes")
    let additions = (
      if equivalent == none or (existing-notes != none and existing-notes.contains(str(equivalent))) {
        none
      } else {
        clean(equivalent) + " " + copy("equivalent")
      },
      if zoom == none or (existing-notes != none and existing-notes.contains(str(zoom))) {
        none
      } else {
        clean(zoom) + " " + copy("optical-zoom")
      },
    ).filter(value => value != none)
    let notes = ((if existing-notes == none { () } else { (str(existing-notes),) }) + additions)
      .join(symbol-middle-dot)
    (
      id-cell(item),
      item-icon-cell(item),
      cell(linked-name(item, [#clean(field(item, "brand")) #symbol-middle-dot #clean(field(item, "model"))]), detail: serial),
      cell(sensor-text(field(item, "sensor")), detail: resolution-text(item)),
      cell(optics, detail: optics-detail),
      cell(clean(display-field(item, "battery")), detail: display-field(item, "storage")),
      cell(clean(display-field(item, "location")), detail: notes),
    )
  })
  let camera-columns = (
    (copy("id"), none),
    ("", none),
    (copy("brand") + symbol-middle-dot + copy("model"), copy("serial-no")),
    (copy("sensor"), copy("resolution")),
    (heading-for(cameras, ((copy("mount"), "mount"), (copy("built-in-lens"), "lens_specs"))),
      copy("aperture") + symbol-middle-dot + copy("optical-zoom") + symbol-middle-dot + copy("camera-type-label")),
    (copy("battery"), copy("storage")),
    (copy("location-label"), copy("notes-label")),
  )
  [
    #section(copy-camera-title, copy-camera-description, cameras.len())
    #align(center)[
      #block(stroke: (top: 0.4pt + color-border, bottom: 0.4pt + color-border), inset: 5pt)[
        #image("../../images/camera_gear_assembly.svg", width: 68%)
        #v(2pt)
        #align(center)[#text(font: font-ui, size: 7pt, weight: "medium", fill: color-primary)[#copy-assembly-caption]]
      ]
    ]
    #if cameras.len() > 0 [
      #v(10pt)
      #draw-table(
        (0.62fr, 8mm, 1.65fr, 1.22fr, 1.4fr, 1.18fr, 1.8fr),
        camera-columns,
        table-group(copy("camera-body-title", group: "cameras"), camera-rows(camera-bodies), 7)
          + table-group(copy("fixed-camera-title", group: "cameras"), camera-rows(fixed-lens-cameras), 7),
      )
    ]
  ]
}
