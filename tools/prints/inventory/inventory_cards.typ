// CAMERA INVENTORY CARDS | media_package | Updated 2026-12-02
// Project: https://github.com/Troglodyte-me/media_package
// Project authors: Konrad Keck and contributors.
// AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// Licensing: see the repository LICENSE; third-party assets retain their own rights.
// Include only assets you may reproduce and supply their required attribution.
// Intended for equipment reference: verify details and consult the relevant manual.
// Data: support/inventory_common.typ loads the template YAML by default. To use the local
// inventory, compile with --input inventory=cameras_inventory_20261110.yaml.
// Edit the print settings below to suit the printer.
#import "@preview/tiaoma:0.3.0": qrcode
#import "support/inventory_common.typ": *
#import "support/print_notice.typ": print-notice

#let card-width = 63.5mm
#let card-height = 88.9mm
#let page-margin-x = 8mm
#let page-margin-y = 15mm
#let card-layout = "sheet" // "sheet": duplex grid; "single": one card per A4 page
#let show-notice = true
#let ai-model-version = none

// Change: 
// - move "words" variable for localization into YAML translations cameras_inventory.yaml
#let words = (
  en: (
    no-image: "No image supplied",
    remote-image: "Remote image not embedded",
    image-credit: "Image credit required",
    icon-credit: "Icon credit required",
    remote-icon: "Remote icon not embedded",
    manual: "Manual",
    no-manual: "No manual URL supplied",
    invalid-manual: "Manual URL must be an HTTP(S) link",
    image-source: "Image",
    icon-source: "Icon",
  ),
  de: (
    no-image: "Kein Bild angegeben",
    remote-image: "Externes Bild nicht eingebettet",
    image-credit: "Bildnachweis erforderlich",
    icon-credit: "Icon-Nachweis erforderlich",
    remote-icon: "Externes Icon nicht eingebettet",
    manual: "Anleitung",
    no-manual: "Keine Anleitungs-URL angegeben",
    invalid-manual: "Anleitungs-URL muss ein HTTP(S)-Link sein",
    image-source: "Bild",
    icon-source: "Icon",
  ),
).at(print-locale)

// Calculate the sheet grid from the printable area, rather than assuming 3x3.
#assert(card-width >= 50mm and card-height >= 75mm, message: "Cards must be at least 50 x 75 mm for readable content.")
#assert(card-layout in ("sheet", "single"), message: "card-layout must be either sheet or single.")
#assert(page-margin-x >= 0mm and page-margin-y >= 0mm, message: "Page margins must not be negative.")
#let cols = calc.floor((210mm - 2 * page-margin-x) / card-width)
#let rows = calc.floor((297mm - 2 * page-margin-y) / card-height)
#assert(cols >= 1 and rows >= 1, message: "The card and margins must fit on an A4 sheet.")
#let cards-per-sheet = cols * rows
#assert(visible-gear.len() > 0, message: "There are no visible inventory items to print.")

#set page(paper: "a4", margin: (x: page-margin-x, y: page-margin-y))
#set text(font: font-ui, fill: color-text)
#set par(leading: 0.9em, spacing: 0pt)

#let checked-string(item, key, value) = {
  assert(value == none or type(value) == str, message: str(field(item, "id")) + ": " + key + " must be a string.")
  if value == none or value.trim() == "" { none } else { value.trim() }
}
#let optional-string(item, key) = checked-string(item, key, field(item, key))
#let manual-url(item) = {
  let value = field(item, "manual_url")
  if type(value) == dictionary {
    value = value.at(print-locale, default: value.at("en", default: none))
  }
  checked-string(item, "manual_url", value)
}
#let remote(path) = path.starts-with("http://") or path.starts-with("https://")
#let valid-url(url) = url.match(regex("^https?://[^\\s/?#]+([/?#][^\\s]*)?$")) != none
#let name(item) = {
  let parts = (display-field(item, "brand"), display-field(item, "model"))
    .filter(value => value != none and str(value).trim() != "")
    .map(str)
  if parts.len() == 0 { copy-empty-value } else { parts.join(" ") }
}

// Local assets are reproduced only when their attribution is supplied.
#let asset(item, path-key, credit-key, width, height, missing-label, remote-label, credit-label) = {
  let path = optional-string(item, path-key)
  let credit = optional-string(item, credit-key)
  if path == none {
    if missing-label != none { align(center + horizon, text(fill: color-text-muted, size: calc.max(7pt, card-width * 0.035))[#missing-label]) }
  } else if remote(path) {
    align(center + horizon, text(fill: color-text-muted, size: calc.max(7pt, card-width * 0.035))[#remote-label])
  } else if credit == none {
    align(center + horizon, text(fill: color-text-muted, size: calc.max(7pt, card-width * 0.035))[#credit-label])
  } else {
    image(path, width: width, height: height, fit: "contain")
  }
}
#let credit(item, path-key, credit-key, label) = {
  let path = optional-string(item, path-key)
  let attribution = optional-string(item, credit-key)
  if path != none and not remote(path) and attribution != none {
    [#label: #attribution]
  }
}

// Fit-check card content so long localized text cannot be silently clipped.
#let fitted-card(item, side, body) = context {
  let pad = card-width * 0.055
  let inner-width = card-width - 2 * pad
  let inner-height = card-height - 2 * pad
  let measured = measure(block(width: inner-width, body))
  assert(measured.height <= inner-height, message: str(field(item, "id")) + ": " + side + " content exceeds the card; shorten its text or enlarge the card.")
  box(width: card-width, height: card-height, inset: pad, fill: if side == "front" { color-background-alt } else { white }, stroke: 0.7pt + color-primary, body)
}

#let front(item) = if item == none {
  box(width: card-width, height: card-height)
} else {
  fitted-card(item, "front", [
    #text(size: calc.max(6pt, card-width * 0.038), fill: color-text-muted)[#field(item, "id")]
    #v(card-height * 0.012)
    #block(width: card-width * 0.22, height: 1.3pt, fill: color-accent)
    #v(card-height * 0.025)
    #block(width: 100%, height: card-height * 0.57, fill: white)[
      #asset(item, "image_path", "image_credit", 100%, 100%, words.no-image, words.remote-image, words.image-credit)
    ]
    #v(card-height * 0.025)
    // Change:
    // - Image links provided in cameras_inventory_20261110.yaml not included successfully - neither local nor remote images were displayed
    #text(size: calc.max(10pt, card-width * 0.065), weight: "bold", fill: color-primary)[#name(item)]
    #let source = credit(item, "image_path", "image_credit", words.image-source)
    #if source != none [
      #linebreak()
      #text(size: calc.max(6pt, card-width * 0.035), fill: color-text-muted)[#source]
    ]
  ])
}

#let details(item) = {
  let category = field(item, "category")
  let values = ()
  if category in ("camera", "camera-body", "body") {
    if field(item, "sensor") != none { values.push(copy("sensor") + ": " + sensor-text(field(item, "sensor"))) }
    if field(item, "pixel") != none or field(item, "megapixels") != none { values.push(copy("resolution") + ": " + resolution-text(item)) }
    if field(item, "mount") != none { values.push(copy("mount") + ": " + str(display-field(item, "mount"))) }
    let lens = field(item, "lens_specs")
    if lens != none and lens.at("focal_length_actual", default: none) != none {
      values.push(copy("focal-length") + ": " + str(lens.at("focal_length_actual")))
    }
  } else if category == "lens" {
    let specs = field(item, "specs")
    if specs != none {
      if specs.at("length", default: none) != none { values.push(copy("focal-length") + ": " + str(specs.at("length"))) }
      if specs.at("aperture", default: none) != none { values.push(copy("aperture") + ": " + str(specs.at("aperture"))) }
      if specs.at("filter_thread", default: none) != none { values.push(copy("filter-diameter") + ": " + str(specs.at("filter_thread")) + " mm") }
    }
    if field(item, "mount") != none { values.push(copy("mount") + ": " + str(display-field(item, "mount"))) }
  } else if category in ("filter", "thread-adapter", "iris", "hood") {
    if display-field(item, "filter_type") != none { values.push(str(display-field(item, "filter_type"))) }
    if field(item, "filter_thread") != none { values.push(copy("threads-diameter") + ": " + str(field(item, "filter_thread")) + " mm") }
    if field(item, "outer_thread") != none { values.push(copy("outer-thread") + ": " + str(field(item, "outer_thread")) + " mm") }
  }
  values.join(" · ")
}

#let back(item) = if item == none {
  box(width: card-width, height: card-height)
} else {
  let url = manual-url(item)
  let qr-size = calc.min(card-width * 0.63, card-height * 0.45)
  // Four modules at the largest possible module size (a 21-module QR).
  let qr-quiet = qr-size * 4 / 21
  let icon-path = optional-string(item, "icon_path")
  let icon-credit = optional-string(item, "icon_credit")
  fitted-card(item, "back", [
    #text(size: calc.max(6pt, card-width * 0.038), fill: color-text-muted)[#field(item, "id")]
    #if icon-path != none and not remote(icon-path) and icon-credit != none {
      place(top + right, box(width: card-width * 0.18, height: card-width * 0.12)[
        #asset(item, "icon_path", "icon_credit", 100%, 100%, none, words.remote-icon, words.icon-credit)
      ])
    }
    #v(card-height * 0.02)
    #align(center)[#text(size: calc.max(8.5pt, card-width * 0.055), weight: "bold", fill: color-primary)[#words.manual]]
    #v(card-height * 0.01)
    #align(center, block(width: card-width * 0.22, height: 1.3pt, fill: color-accent))
    #v(card-height * 0.02)
    #align(center)[
      #box(width: qr-size + 2 * qr-quiet, height: qr-size + 2 * qr-quiet, inset: qr-quiet, fill: white)[
        #if url == none {
          align(center + horizon, text(size: calc.max(7pt, card-width * 0.04), fill: color-text-muted)[#words.no-manual])
        } else if not valid-url(url) {
          align(center + horizon, text(size: calc.max(7pt, card-width * 0.04), fill: color-text-muted)[#words.invalid-manual])
        } else {
          link(url, qrcode(url, width: qr-size))
        }
      ]
    ]
    #v(card-height * 0.025)
    #text(size: calc.max(6pt, card-width * 0.034))[#details(item)]
    #let icon-note = {
      if icon-path == none { none }
      else if remote(icon-path) { words.remote-icon }
      else if icon-credit == none { words.icon-credit }
      else { credit(item, "icon_path", "icon_credit", words.icon-source) }
    }
    #if icon-note != none [
      #linebreak()
      #text(size: calc.max(6pt, card-width * 0.035), fill: color-text-muted)[#icon-note]
    ]
  ])
}

// A two-page notice preserves odd front pages and an entirely blank reverse.
#if show-notice [
  #print-notice(print-locale, project-url, ai-model-version: ai-model-version)
  #pagebreak()
  #box(width: 1pt, height: 1pt)
  #pagebreak()
]

// Both layouts use portrait A4 and long-edge duplex printing.
#if card-layout == "single" {
  for (index, item) in visible-gear.enumerate() [
    #align(center + horizon, front(item))
    #pagebreak()
    #align(center + horizon, back(item))
    #if index + 1 < visible-gear.len() { pagebreak() }
  ]
} else {
  // Mirror each row of backs, including empty positions on the last sheet.
  let sheets = calc.ceil(visible-gear.len() / cards-per-sheet)
  for sheet in range(sheets) [
    #let first = sheet * cards-per-sheet
    #let chunk = visible-gear.slice(first, calc.min(first + cards-per-sheet, visible-gear.len()))
    #let padded = chunk + (none,) * (cards-per-sheet - chunk.len())
    #align(center + horizon, grid(columns: (card-width,) * cols, rows: (card-height,) * rows, gutter: 0mm, ..padded.map(front)))
    #pagebreak()
    #let mirrored = ()
    #for row in range(rows) {
      mirrored += padded.slice(row * cols, (row + 1) * cols).rev()
    }
    #align(center + horizon, grid(columns: (card-width,) * cols, rows: (card-height,) * rows, gutter: 0mm, ..mirrored.map(back)))
    #if sheet + 1 < sheets { pagebreak() }
  ]
}
