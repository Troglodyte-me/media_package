// Inventory exposure guide | media_package | v1.0 | 2026-12-10
// AI assistance: Copilot SDK in VS Code; model/version not supplied.
#import "../inventory_common.typ": *

#let render-exposure-triangle() = block(
  breakable: false,
  width: 100%,
  inset: (x: 12pt, y: 10pt),
  fill: color-background-alt,
  stroke: 0.4pt + color-border,
)[
  #text(font: font-ui, size: 7pt, weight: "bold", fill: color-secondary)[#copy("exposure-kicker", group: "exposure")]
  #v(7pt)
  #text(font: font-ui, size: 19pt, weight: "bold", fill: color-primary)[#copy("exposure-title", group: "exposure")]
  #v(5pt)
  #text(font: font-ui, size: 9pt, fill: color-text-muted)[#copy("exposure-description", group: "exposure")]
  #v(5pt)
  #let diagram = if print-locale == "de" {
    "../../images/exposure_triangle_de.svg"
  } else {
    "../../images/exposure_triangle.svg"
  }
  #align(center)[#image(diagram, width: 90%)]
  #v(5pt)
  #text(font: font-ui, size: 8pt, fill: color-text-muted)[#copy("exposure-effects", group: "exposure")]
]
