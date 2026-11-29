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

#set page(paper: "a4", flipped: false, margin: (x: 10mm, y: 18mm), footer: context [
  #line(length: 100%, stroke: 0.45pt + color-border)
  #v(3pt)
  #grid(
    columns: (11mm, 1fr, auto),
    gutter: 5pt,
    align: (left, left, right),
    qrcode(project-url, width: 10mm),
    text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#copy-footer-title],
    text(font: font-ui, size: 6.2pt, fill: color-text-muted)[#counter(page).display("1")],
  )
])
#set text(font: font-body, size: 7.2pt, fill: color-text)
#set par(leading: 0.9em, spacing: 0pt)
#show table.cell: set text(font: font-body, size: 7.1pt, fill: color-text)

// Ideas for improvement:
// - I have issues with the table head/title-rows.
//   -- The second line in the table rows (e.g. the serial IDs) should also be labeled consistently in the title row in a second line, including a similar visual style as within the table (smaller font, less prominent color, etc).
//   -- I don't like to repeat the table head/title-rows for each section.
//   -- I wonder whether it makes sense to have the table head/title-rows visible at all. It would be good to have a variable to switch them on or off in the -TYP file so I can experiment with different layouts
// - I like the table sections so far. However, their design could be a bit less prominent. scale them down slightly with a less dark font color (in line with the overall design)
// - in general I still don't like the vertical spacing: Examples from Page 1 (en)...
//   -- Between first and second line "Equipment register... --> Cameras & Bodies" should be a full line empty space
//   -- Between the section title and the its subtitle ("Cameras & Bodies --> Mount or built-in optics, sensor, power, storage and location for quick check") there should also be a half or quarter line empty space
//   -- Infront of each table should be one empty line and before the first table there should also be at least a half empty line
// - Overall, I lack for many abbrivations a clear explanation or legend for them, which makes it harder to understand the table and visualiastion at a glance.
// - the design in /checklist_equipment and here should be aligned. 
//   -- at the final page should be a link to a given URL for feedback and more information. See original code snippet:
// #feedback-link(
//   "https://github.com/Troglodyte-me/media_package",
//   "Für mehr Informationen und Feedback
// einfach dem Link folgen.",
//   alt-url: "" // bereits im Fußbereich angezeigt, daher hier nicht erneut anzeigen
// )
//   -- the QR code should be above the footer line
//   -- color, lines, spaces and overall design should be consistent with /checklist_equipment; while still being able to squeeze the content into the available space (see additional spacing rules above)
//   -- the footers and headers also need to be consistent with /checklist_equipment in terms of design, spacing, and color.

#render-cameras()
#pagebreak()
#render-lenses()
#pagebreak()
#render-accessories()