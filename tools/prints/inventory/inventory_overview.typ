// Project: media_package | Source schema: v1 | Updated: 2026-11-17
// Prepared by: Copilot SDK assistant
// Progress:
// [x] English/German copy with English fallback and an explicit print locale.
// [x] Availability filtering, full inventory IDs, and all current gear categories.
// [x] Camera bodies separated from fixed-lens cameras; accessory groups follow use.
// [x] Chart uses photographic angle-of-view references and a practical fixed range.
// [x] Checklist-style footer, project QR link, and section source files.
// [x] Both print locales keep the full lens table together; chart labels do not overlap.
// [x] Inventory print documentation updated and both locales compiled.
// [~] Battery capacity filtering is deferred; generic gear is counted in the PDF.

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

// Ideas for improvement:
// - I have issues with the table head/title-rows.
//   -- [x] Label the second line of table rows in a smaller, less prominent heading line.
//   -- [x] Share headings across compatible groups; repeat them on page breaks.
//   -- [x] `show-table-headings` in inventory_common.typ switches headings on or off.
// - [x] Make table section labels slightly smaller and less dark.
// - in general I still don't like the vertical spacing: Examples from Page 1 (en)...
//   -- [x] Add a full line between the equipment register and the section title.
//   -- [x] Add space between section title and subtitle.
//   -- [x] Add space before tables and groups.
// - [~] Added bilingual legends for common chart and inventory abbreviations; further terms may need user review.
// - [x] Align the structure with /checklist_equipment while retaining the inventory palette.
//   -- [x] Add a final-page feedback link and QR code. Original code snippet:
// #feedback-link(
//   "https://github.com/Troglodyte-me/media_package",
//   "Für mehr Informationen und Feedback
// einfach dem Link folgen.",
//   alt-url: "" // bereits im Fußbereich angezeigt, daher hier nicht erneut anzeigen
// )
//   -- [x] Place the QR code above the footer line.
//   -- [x] Align the header, footer, rule and feedback block with the checklist's structure.
//   -- [~] Review the resulting spacing, colors and QR scan quality on a printed copy.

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