// CAMERA INVENTORY CARDS | media_package | Updated 2026-12-10
// Project: https://github.com/Troglodyte-me/media_package
// Project authors: Konrad Keck and contributors.
// AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// Licensing: see the repository LICENSE; third-party assets retain their own rights.
// Include only assets you may reproduce and supply their required attribution.
// Intended for equipment reference: verify details and consult the relevant manual.
// Data: support/inventory_common.typ loads static text and four example lists.
// Override them with --input cameras=FILE, lenses=FILE, filters=FILE, other=FILE.
// User settings: card size, page margins, layout, notice, and optional resource filter are below.
#import "@preview/tiaoma:0.3.0": qrcode
#import "support/inventory_common.typ": *
#import "support/print_notice.typ": print-notice

// Adjust these settings for the intended printer and paper stock.
#let card-width = 63.5mm
#let card-height = 88.9mm
#let page-margin-x = 8mm
#let page-margin-y = 15mm
#let card-layout = "sheet" // "sheet": duplex grid; "single": one card per A4 page
#let notice-input = sys.inputs.at("notice", default: "true")
#assert(notice-input in ("true", "false"), message: "Input notice must be true or false.")
#let show-notice = notice-input == "true"
#let ai-model-version = none

#let words = static-text.at("cards").at(print-locale, default: static-text.at("cards").at("en"))
// Enable only to keep cards with a valid manual URL or a credited local image.
#let filter-input = sys.inputs.at("only-cards-with-image-or-manual", default: "false")
#assert(filter-input in ("true", "false"), message: "Input only-cards-with-image-or-manual must be true or false.")
#let only-cards-with-image-or-manual = filter-input == "true"

// Calculate the sheet grid from the printable area, rather than assuming 3x3.
#assert(card-width >= 50mm and card-height >= 75mm, message: "Cards must be at least 50 x 75 mm for readable content.")
#assert(card-layout in ("sheet", "single"), message: "card-layout must be either sheet or single.")
#assert(page-margin-x >= 0mm and page-margin-y >= 0mm, message: "Page margins must not be negative.")
#let cols = calc.floor((210mm - 2 * page-margin-x) / card-width)
#let rows = calc.floor((297mm - 2 * page-margin-y) / card-height)
#assert(cols >= 1 and rows >= 1, message: "The card and margins must fit on an A4 sheet.")
#let cards-per-sheet = cols * rows
#set page(paper: "a4", margin: (x: page-margin-x, y: page-margin-y))
#set text(font: font-ui, fill: color-text)
#set par(leading: 0.9em, spacing: 0pt)

#let checked-string(item, key, value) = {
  assert(value == none or type(value) == str, message: str(field(item, "id")) + ": " + key + " must be a string.")
  if value == none or value.trim() == "" { none } else { value.trim() }
}
#let optional-string(item, key) = checked-string(item, key, field(item, key))
#let manual-url(item) = {
  let value = localized-field(item, "manual_url")
  if type(value) == dictionary {
    value = value.at(print-locale, default: value.at("en", default: none))
  }
  checked-string(item, "manual_url", value)
}
#let remote(path) = path.starts-with("http://") or path.starts-with("https://")
#let valid-url(url) = url.match(regex("^https?://[^\\s/?#]+([/?#][^\\s]*)?$")) != none
#let has-card-image(item) = {
  let path = optional-string(item, "image_path")
  let credit = optional-string(item, "image_credit")
  path != none and not remote(path) and credit != none
}
#let has-card-manual(item) = {
  let url = manual-url(item)
  url != none and valid-url(url)
}
#let card-gear = if only-cards-with-image-or-manual {
  visible-gear.filter(item => has-card-image(item) or has-card-manual(item))
} else {
  visible-gear
}
#assert(card-gear.len() > 0, message: "There are no visible inventory items to print with the current card filter.")
#let name(item) = {
  let parts = (display-field(item, "brand"), display-field(item, "model"))
    .filter(value => value != none and str(value).trim() != "")
    .map(str)
  if parts.len() == 0 { copy-empty-value } else { parts.join(" ") }
}

#let gear-placeholder(item) = {
  let gear-category = category(item)
  let filename = if gear-category == "camera" { "gear-camera.svg" }
  else if gear-category in ("camera-body", "body") { "gear-body.svg" }
  else if gear-category == "lens" { "gear-lens.svg" }
  else if gear-category == "filter" { "gear-filter.svg" }
  else if gear-category in ("thread-adapter", "iris", "hood") { "gear-accessory.svg" }
  else if gear-category in ("mount-adapter", "microphone") { "gear-other.svg" }
  else { "gear-other.svg" }
  "images/placeholders/" + filename
}
#let brand-placeholder(item) = {
  let gear-category = category(item)
  let filename = if gear-category in ("camera", "camera-body", "body") { "brand-camera.svg" }
  else if gear-category in ("lens", "filter") { "brand-optics.svg" }
  else { "brand-field.svg" }
  "images/placeholders/" + filename
}

// Local assets are reproduced only when their attribution is supplied.
#let asset(item, path-key, credit-key, width, height, placeholder, missing-label: none, remote-label: none, credit-label: none) = {
  let path = optional-string(item, path-key)
  let credit = optional-string(item, credit-key)
  let usable = path != none and not remote(path) and credit != none
  let warning = if path == none { missing-label }
    else if remote(path) { remote-label }
    else if credit == none { credit-label }
    else { none }
  if usable {
    image(path, width: width, height: height, fit: "contain")
  } else {
    block(width: width, height: height, clip: true)[
      #image(placeholder, width: 100%, height: 82%, fit: "contain")
      #if warning != none [
        #place(bottom + center, box(fill: white, inset: 1pt)[
          #text(fill: color-text-muted, size: calc.max(6pt, card-width * 0.03))[#warning]
        ])
      ]
    ]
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
// Change: 
//  - I like the font style, however, please make a linebreak after between brand and model name on the front of the card.
//  - push in the front as well as back of the cards the image element (photo asset or QR code) to approximately the upper part of the card.
//   -- try to achieve the image elements to be roughly in the upper two-thirds of the card.
//   -- have a empty space around the image element, of equal size on all sides of one text line hight.
//   -- add (where available) the brand logo (icon_path) in the most upper-left corner of the card-front; hovering on-top the photo asset (image_path) and ignoring the spacing rules for the image element.
//   -- use that spacing to place the item ID in the upper-right corner of the card-front; above the image element; on the same head-level as the brand logo and fitting into the spacing rules for the image element (without overlapping the image element).
// - instead of writing (simplified) "Brennweite: XYmm - Blende: f/ab - Filter: Nmm - Bajonett (Mount): M4/3", consider a more condensed format that saves space and improves readability. E.g., "XYmm f/ab, Nmm, M4/3"
// - add the location of the item (location) on the item, if available.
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
      #asset(
        item, "image_path", "image_credit", 100%, 100%,
        gear-placeholder(item),
        missing-label: words.no-image,
        remote-label: words.remote-image,
        credit-label: words.image-credit,
      )
    ]
    #v(card-height * 0.025)
    #text(size: calc.max(10pt, card-width * 0.065), weight: "bold", fill: color-primary)[#name(item)]
    #let source = credit(item, "image_path", "image_credit", words.image-source)
    #if source != none [
      #linebreak()
      #text(size: calc.max(6pt, card-width * 0.035), fill: color-text-muted)[#source]
    ]
  ])
}

#let details(item) = {
  let gear-category = category(item)
  let values = ()
  if gear-category in ("camera", "camera-body", "body") {
    if field(item, "sensor") != none { values.push(copy("sensor") + ": " + sensor-text(field(item, "sensor"))) }
    if field(item, "pixel") != none or field(item, "megapixels") != none { values.push(copy("resolution") + ": " + resolution-text(item)) }
    if field(item, "mount") != none { values.push(copy("mount") + ": " + str(display-field(item, "mount"))) }
    let lens = field(item, "lens_specs")
    if lens != none and lens.at("focal_length_actual", default: none) != none {
      values.push(copy("focal-length") + ": " + str(lens.at("focal_length_actual")))
    }
  } else if gear-category == "lens" {
    let specs = field(item, "specs")
    if specs != none {
      if specs.at("length", default: none) != none { values.push(copy("focal-length") + ": " + str(specs.at("length"))) }
      if specs.at("aperture", default: none) != none { values.push(copy("aperture") + ": " + str(specs.at("aperture"))) }
      if specs.at("filter_thread", default: none) != none { values.push(copy("filter-diameter") + ": " + str(specs.at("filter_thread")) + " mm") }
    }
    if field(item, "mount") != none { values.push(copy("mount") + ": " + str(display-field(item, "mount"))) }
  } else if gear-category in ("filter", "thread-adapter", "iris", "hood") {
    if display-field(item, "filter_type") != none { values.push(str(display-field(item, "filter_type"))) }
    if field(item, "filter_thread") != none { values.push(copy("threads-diameter") + ": " + str(field(item, "filter_thread")) + " mm") }
    if field(item, "outer_thread") != none { values.push(copy("outer-thread") + ": " + str(field(item, "outer_thread")) + " mm") }
  } else if gear-category in ("extension-tube", "flash", "battery", "other") {
    values.push(copy(gear-category + "-label", group: "other"))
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
    #place(top + right, box(width: card-width * 0.18, height: card-width * 0.12)[
      #asset(item, "icon_path", "icon_credit", 100%, 100%, brand-placeholder(item))
    ])
    #v(card-height * 0.02)
    #align(center)[#text(size: calc.max(8.5pt, card-width * 0.055), weight: "bold", fill: color-primary)[#words.manual]]
    #v(card-height * 0.01)
    #align(center, block(width: card-width * 0.22, height: 1.3pt, fill: color-accent))
    #v(card-height * 0.02)
    #align(center)[
      #box(width: qr-size + 2 * qr-quiet, height: qr-size + 2 * qr-quiet, inset: qr-quiet, fill: white)[
        #if url == none or not valid-url(url) {
          let warning = if url == none { words.no-manual } else { words.invalid-manual }
          place(center, image("images/placeholders/missing-cross.svg", width: 68%, height: 68%, fit: "contain"))
          place(bottom + center, box(fill: white, inset: 1pt,
            text(size: calc.max(7pt, card-width * 0.04), fill: color-text-muted, warning),
          ))
        } else {
          link(url, qrcode(url, width: qr-size))
        }
      ]
    ]
    #v(card-height * 0.025)
    #text(size: calc.max(6pt, card-width * 0.034))[#details(item)]
    #let icon-note = {
      if icon-path == none { words.no-icon }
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
  for (index, item) in card-gear.enumerate() [
    #align(center + horizon, front(item))
    #pagebreak()
    #align(center + horizon, back(item))
    #if index + 1 < card-gear.len() { pagebreak() }
  ]
} else {
  // Mirror each row of backs, including empty positions on the last sheet.
  let sheets = calc.ceil(card-gear.len() / cards-per-sheet)
  for sheet in range(sheets) [
    #let first = sheet * cards-per-sheet
    #let chunk = card-gear.slice(first, calc.min(first + cards-per-sheet, card-gear.len()))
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
