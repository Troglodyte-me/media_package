// Support module: checklist_equipment_design.typ
// Shared design tokens keep checklist styling aligned with the other print documents.
// Original checklist design: Mammouth.AI and Gemini 3.5 Flash.
// Shared-token migration: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// by Konrad Keck, 2026
#import "@preview/tiaoma:0.3.0": qrcode
#import "print_notice.typ": print-notice
#import "../../support/design_tokens.typ": *

#let title = "please define title"
#let title_header = upper(title) + " | RENTAL"
#let sub_title = "a subtitle can be defined here if needed"

// page setup component
#let setup-page(title, body, locale: "en", show-notice: true, ai-model-version: none) = {
  set page(
    paper: "a4", // paper size
    margin: (x: 2cm, y: 2.2cm), // page margins
    fill: color-background,
    // page header 
    header: context if not show-notice or counter(page).get().first() > 2 {
      align(right)[#text(8pt, fill: color-text-muted, weight: "bold")[#title]]
    },
    // page footer
    footer: context if not show-notice or counter(page).get().first() > 2 [
      #line(length: 100%, stroke: 0.5pt + color-border)
      #grid(
        columns: (1fr, 1fr),
        text(8pt, fill: color-text-muted)[github.com/Troglodyte-me/media_package],
        context align(right, text(8pt, fill: color-text-muted)[#counter(page).display("1 / 1", both: true)])
      )
    ]
  )
  if show-notice [
    #print-notice(locale, "https://github.com/Troglodyte-me/media_package", ai-model-version: ai-model-version)
    #pagebreak()
    #set page(fill: white)
    #box(width: 1pt, height: 1pt)
    #pagebreak()
  ]
  body
}

// text setup component
#let setup-text(body) = {
  // Gracefully falls back to sans-serif if Arial is missing on the compiling system
  set text(font: font-ui, size: 10pt, fill: color-text)
  body
}

// Reusable checklist item component
#let check_item(title, detail) = {
  block(width: 100%, below: 12pt)[
    #grid(
      columns: (22pt, 1fr),
      align: (center + top, left),
      // Clean square checkbox
      rect(width: 11pt, height: 11pt, radius: 2.5pt, stroke: 1.2pt + color-text),
      [
        #text(weight: "bold", size: 10.5pt)[#title] \
        #text(size: 9pt, fill: color-text-muted)[#detail]
      ]
    )
  ]
}

// Reusable styled header
#let section-heading(title) = {
  // Keep heading with following content so late-page headings move to next page.
  block(width: 100%, below: 14pt, above: 18pt, sticky: true)[
    #text(weight: "bold", size: 13pt, fill: color-primary)[#title]
    #v(-4pt)
    #line(length: 100%, stroke: 1.5pt + color-accent)
  ]
}

// Reusable QR code component with link and description
#let feedback-link(url, body, alt-url: none) = {
  let shown-url = if alt-url == none { url } else { alt-url }
  
  // MAGIC FORMULA: 
  // Base size of 12mm + 0.085mm per character.
  // This guarantees every QR pixel is printed at a comfortable ~0.42mm size.
  // Just to be on the safe side I've added an extra 10% margin to the QR code size calculation.
  let qr-size = (12mm + url.len() * 0.085mm) * 1.1

  grid(
    columns: (auto, 1fr),
    rows: (auto, auto),
    gutter: (1em, 0.6em),
    align: (left + top, left + top),

    grid.cell(rowspan: 2)[
        #qrcode(url, width: qr-size)
    ],
    align(left + top)[
      #link(url)[#body]
    ],
    align(left + bottom)[
      #text(8.5pt, fill: color-text-muted)[#shown-url]
    ]
  )
}