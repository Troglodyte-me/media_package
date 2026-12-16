// Inventory exposure-asset preview | media_package | v1.1 | 2026-12-16
// AI assistance: Copilot SDK in VS Code; model/version not supplied.
#import "../../support/design_tokens.typ": *

#set page(paper: "a4", margin: 10mm)
#set text(font: font-ui, size: 8pt)

#let gallery-row(title, paths) = {
  text(weight: "bold", size: 12pt)[#title]
  v(2mm)
  grid(
    columns: if paths.len() == 1 { (1fr,) } else { (1fr, 1fr, 1fr, 1fr, 1fr) },
    gutter: 3mm,
    ..paths.map(path => image(path, width: 100%, height: 32mm, fit: "contain")),
  )
  v(5mm)
}

#text(size: 18pt, weight: "bold")[Exposure assets · aperture]
#v(4mm)
#gallery-row("Seven-blade iris · f-stops", (
  "../images/exposure_triangle/aperture/lens_f1-4.svg",
  "../images/exposure_triangle/aperture/lens_f2.svg",
  "../images/exposure_triangle/aperture/lens_f2-8.svg",
  "../images/exposure_triangle/aperture/lens_f4.svg",
  "../images/exposure_triangle/aperture/lens_f5-6.svg",
))
#gallery-row("Same scene · depth of field", (
  "../images/exposure_triangle/aperture/scene_f1-4.svg",
  "../images/exposure_triangle/aperture/scene_f2.svg",
  "../images/exposure_triangle/aperture/scene_f2-8.svg",
  "../images/exposure_triangle/aperture/scene_f4.svg",
  "../images/exposure_triangle/aperture/scene_f5-6.svg",
))
#gallery-row("Light admitted · wide to small opening", (
  "../images/exposure_triangle/aperture/light-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · shutter speed]
#v(4mm)
#gallery-row("Clock and elapsed-time indicators", (
  "../images/exposure_triangle/shutter/indicator_1-1000.svg",
  "../images/exposure_triangle/shutter/indicator_1-500.svg",
  "../images/exposure_triangle/shutter/indicator_1-250.svg",
  "../images/exposure_triangle/shutter/indicator_1-125.svg",
  "../images/exposure_triangle/shutter/indicator_1-60.svg",
))
#gallery-row("Same scene · motion blur", (
  "../images/exposure_triangle/shutter/scene_1-1000.svg",
  "../images/exposure_triangle/shutter/scene_1-500.svg",
  "../images/exposure_triangle/shutter/scene_1-250.svg",
  "../images/exposure_triangle/shutter/scene_1-125.svg",
  "../images/exposure_triangle/shutter/scene_1-60.svg",
))
#gallery-row("Exposure duration · fast to slow", (
  "../images/exposure_triangle/shutter/time-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · ISO]
#v(4mm)
#gallery-row("Pixel density · ISO sensitivity", (
  "../images/exposure_triangle/iso/sensor_100.svg",
  "../images/exposure_triangle/iso/sensor_200.svg",
  "../images/exposure_triangle/iso/sensor_400.svg",
  "../images/exposure_triangle/iso/sensor_800.svg",
  "../images/exposure_triangle/iso/sensor_1600.svg",
))
#gallery-row("Same scene · image noise", (
  "../images/exposure_triangle/iso/scene_100.svg",
  "../images/exposure_triangle/iso/scene_200.svg",
  "../images/exposure_triangle/iso/scene_400.svg",
  "../images/exposure_triangle/iso/scene_800.svg",
  "../images/exposure_triangle/iso/scene_1600.svg",
))
#gallery-row("Signal amplification and noise", (
  "../images/exposure_triangle/iso/noise-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · exposure result]
#v(4mm)
#gallery-row("Same scene · exposure compensation", (
  "../images/exposure_triangle/exposure/scene_minus2ev.svg",
  "../images/exposure_triangle/exposure/scene_minus1ev.svg",
  "../images/exposure_triangle/exposure/scene_zero0ev.svg",
  "../images/exposure_triangle/exposure/scene_plus1ev.svg",
  "../images/exposure_triangle/exposure/scene_plus2ev.svg",
))
#gallery-row("Exposure meter positions", (
  "../images/exposure_triangle/exposure/meter_minus2ev.svg",
  "../images/exposure_triangle/exposure/meter_minus1ev.svg",
  "../images/exposure_triangle/exposure/meter_zero0ev.svg",
  "../images/exposure_triangle/exposure/meter_plus1ev.svg",
  "../images/exposure_triangle/exposure/meter_plus2ev.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure triangle · overview assets]
#v(4mm)
#grid(
  columns: (1fr, 1fr),
  gutter: 8mm,
  image("../images/exposure_triangle.svg", width: 100%, height: 150mm, fit: "contain"),
  image("../images/exposure_triangle_de.svg", width: 100%, height: 150mm, fit: "contain"),
)
