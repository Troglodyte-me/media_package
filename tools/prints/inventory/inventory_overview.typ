// Project: media_package | Source schema: v1 | Updated: 2026-11-29
// Prepared by: Copilot SDK assistant
#import "@preview/tiaoma:0.3.0": qrcode
#import "inventory_common.typ": *
#import "sections/cameras.typ": render-cameras
#import "sections/lenses.typ": render-lenses
#import "sections/accessories.typ": render-accessories

#set page(paper: "a4", flipped: false, margin: (x: 10mm, y: 18mm), header: align(right)[
  #text(font: font-ui, size: 7pt, weight: "bold", fill: color-text-muted)[#copy-footer-title]
], footer: context [
  #line(length: 100%, stroke: 0.45pt + color-border)
  #grid(
    columns: (1fr, auto),
    gutter: 5pt,
    text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#link(project-url)[#project-url.replace("https://", "")]],
    text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#counter(page).display("1 / 1", both: true)],
  )
])
#set text(font: font-body, size: 7.2pt, fill: color-text)
#set par(leading: 0.9em, spacing: 0pt)
#show table.cell: set text(font: font-body, size: 7.1pt, fill: color-text)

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