// CAMERA INVENTORY OVERVIEW | media_package | Updated 2026-12-10
// Project: https://github.com/Troglodyte-me/media_package
// Project authors: Konrad Keck and contributors.
// AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// Licensing: see the repository LICENSE; third-party assets retain their own rights.
// Intended for equipment reference: verify details and consult the relevant manual.
// Data: support/inventory_common.typ loads static_text.yaml and four example
// category YAMLs by default; override categories with --input cameras/lenses/filters/other=FILE.

#import "@preview/tiaoma:0.3.0": qrcode
#import "support/inventory_common.typ": *
#import "support/print_notice.typ": print-notice
#import "support/sections/exposure_triangle.typ": render-exposure-triangle
#import "support/sections/cameras.typ": render-cameras
#import "support/sections/lenses.typ": render-lenses
#import "support/sections/accessories.typ": render-accessories

// User setting: override with --input notice=false to omit the notice and blank reverse.
#let notice-input = sys.inputs.at("notice", default: "true")
#assert(notice-input in ("true", "false"), message: "Input notice must be true or false.")
#let show-notice = notice-input == "true"
#let ai-model-version = none
#let content-page-display() = {
  let notice-pages = if show-notice { 2 } else { 0 }
  let current = counter(page).get().first() - notice-pages
  let total = counter(page).final().first() - notice-pages
  str(current) + " / " + str(total)
}

// Digital item names link to a current-locale manual when available. Optional
// local icons require an icon_credit; the icon is contained rather than cropped.
#set page(paper: "a4", flipped: false, margin: (x: 10mm, y: 18mm), header: context {
  if not show-notice or counter(page).get().first() > 2 {
    align(right)[#text(font: font-ui, size: 7pt, weight: "bold", fill: color-text-muted)[#copy-footer-title]]
  }
}, footer: context {
  if not show-notice or counter(page).get().first() > 2 [
    #line(length: 100%, stroke: 0.45pt + color-border)
    #grid(
      columns: (1fr, auto),
      gutter: 5pt,
      text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#link(project-url)[#project-url.replace("https://", "")]],
      text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#content-page-display()],
    )
  ]
})
#set text(font: font-body, size: 7.2pt, fill: color-text)
#set par(leading: 0.9em, spacing: 0pt)
#show table.cell: set text(font: font-body, size: 7.1pt, fill: color-text)

#if show-notice [
  #print-notice(print-locale, project-url, ai-model-version: ai-model-version)
  #pagebreak()
  #box(width: 1pt, height: 1pt)
  #pagebreak()
]

#render-exposure-triangle()
#pagebreak()
#render-cameras()
#pagebreak()
#render-lenses()
#pagebreak()
#render-accessories()
#v(10pt)
#text(font: font-ui, size: 6.5pt, fill: color-text-muted)[#copy("inventory-legend")]
#v(1fr)
#block(breakable: false, width: 100%)[
  #grid(
    columns: (auto, 1fr),
    gutter: 1em,
    qrcode(project-url, width: (12mm + project-url.len() * 0.085mm) * 1.1),
    text(font: font-ui, size: 8pt, fill: color-text-muted)[#link(project-url)[#copy("feedback-text")]],
  )
]