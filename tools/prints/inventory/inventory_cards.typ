// Import the cades package for dynamic QR code generation
#import "@preview/cades:0.3.1": qr-code

// ==========================================
// 1. CHOOSE YOUR CARD & PRINT SIZES
// ==========================================
#let card-width = 63.5mm   // Standard Poker width
#let card-height = 88.9mm  // Standard Poker height
#let cols = 3
#let rows = 3
#let cards-per-sheet = cols * rows

// Set A4 print sheet margins (leaves ample room for non-printable printer borders)
#set page(
  paper: "a4",
  margin: (x: 10mm, y: 15mm),
)

// Read CSV rows as dictionaries (safely referencing columns by name)
// Change: 
// - I've changed the source. Previously it was a CSV file, now it's a YAML file.
//   -- Align the design with the new YAML structure, ensuring fields like "image_path", "icon_path", and "manual_url" are correctly referenced.
//   -- Ensure that the YAML structure is correctly parsed and that any missing or optional fields are handled gracefully.
//   -- pay attention to multi-lingual setup, ensuring that the text fields can accommodate different languages and character sets (if required) without breaking the layout.
// - Align card design with the inventory_overview.typ and /checklist_equipment/ in font, color and any other visual aspects does not stand out from the document purpose.
//   -- The background for this design is to find and identify equipment quickly, so clarity and readability are prioritized. The cards are meant to resemble collectible trading cards, with a clear front image for identification and a back containing key information and QR code leading to a corresponding usage manual.
//   -- the card design should resemble collectible trading cards, quarted games or similar, with a clear distinction between the front and back, ensuring that key information is easily accessible and visually organized.
//   -- The front of the card displays the main image for quick visual identification, as well as model and make in a prominent position. Furthermore the ID (inventory number, like XXX01) is shown for easy reference on the front of the card in a less pronounced manner.
//   -- The back of the card is reserved for the QR code linking to the manual. It should take centre stage and be prominently displayed, so that even more detailed QR codes are easily scannable. Everything else, such as the brand icon and additional notes, should be secondary and not distract from the QR code.
//   -- the data for the back will differ from various gear types. For now concentrate on a generic layout that can accommodate different types of equipment, with the QR code as the focal point. Then treat different types of gear with different layouts adding useful information arranged above or below it. For now only accommodate for cameras, lenses and filters; leaving everything else generic. Use the inventory_overview.typ for orientation. Do not include location or notes.
//   -- The design should ensure that the front and back are visually consistent, and consistent in style with the overall project (see other  documents), maintaining a cohesive look and feel across all inventory cards (to be enhanced on in later stages).
// - The form factor of the cards should be rather small. Ideally they should fit comfortably in a hand, similar to standard trading cards, allowing for easy handling and quick reference. Preferably use a standard printable size as used for small photos (ratio ; 2:3 or 3:4; or DIN-A7 or similar).
//   -- give an option on top of the script to change the card size or aspect ratio as needed.
//   -- give a reasonable default size, to start with
//   -- use relative font sizes, spaces and measures (e.g. for padding, margins, and text sizes, image and QR-code dimensions) to keep the design scalable and adaptable to different card sizes.
//   -- ensure that the layout remains clear and readable even when the card size is adjusted.
// - the cards should be printed with odd pages as fronts and even pages as backs, ensuring that the front and back of each card are correctly aligned when printed double-sided.
// - the script should be documented and maintainable, with clear explanations for each section and configurable parameters for easy adjustments in the future.
//   -- keep in mind not everybody will be familiar with the script or scripting in general, so clarity and maintainability are important (like setting important parameters at the top, using clear variable names, and providing comments for each section)
// - The script should also handle potential errors gracefully, such as missing fields or invalid data, providing meaningful messages to the user rather than failing silently or crashing.
#let cards = csv(read("cameras_inventory_20261110.yaml", encoding: "utf8"), row-type: dictionary)

// Some CSV exports include leading spaces in header/value cells.
#let field(card, key) = {
  card.at(key, default: card.at(" " + key, default: "")).trim()
}

#let display-name(card) = {
  let explicit = field(card, "name")
  if explicit != "" {
    explicit
  } else {
    let brand = field(card, "brand")
    let model = field(card, "model")
    if brand != "" and model != "" {
      brand + " " + model
    } else {
      brand + model
    }
  }
}

// ==========================================
// 2. DEFINE FRONT AND BACK CARD DESIGNS
// ==========================================

#let draw-front(card) = {
  if card == none { return box(width: card-width, height: card-height) } // Blank padding
  box(
    width: card-width,
    height: card-height,
    stroke: 0.25pt + rgb("#bbbbbb"), // Thin cutline guide
    inset: 5mm,
    align(center + horizon)[
      #image(field(card, "image_path"), width: 100%, height: 100%, fit: "contain")
    ]
  )
}

#let draw-back(card) = {
  if card == none { return box(width: card-width, height: card-height) } // Blank padding
  
  box(
    width: card-width,
    height: card-height,
    stroke: 0.25pt + rgb("#bbbbbb"), // Thin cutline guide
    inset: 5mm,
    [
      // Icon in top right
      #place(top + right, dx: 0pt, dy: 0pt)[
        #image(field(card, "icon_path"), width: 10mm, height: 10mm, fit: "contain")
      ]
      
      // Center QR & Name
      #align(center + horizon)[
        #stack(
          spacing: 1.2em,
          qr-code(field(card, "qr_url"), width: 30mm),
          text(weight: "bold", size: 10pt)[#display-name(card)]
        )
      ]
    ]
  )
}

// ==========================================
// 3. GENERATION LOOP (Chunking and Imposition)
// ==========================================

// Slice the cards array into chunks of 9 (to fit each A4 sheet)
#let total-cards = cards.len()
#let num-sheets = calc.ceil(total-cards / cards-per-sheet)

#for s in range(num-sheets) [
  #let start-idx = s * cards-per-sheet
  #let end-idx = calc.min(start-idx + cards-per-sheet, total-cards)
  #let chunk = cards.slice(start-idx, end-idx)

  // --- A. SHEET FRONTS ---
  #let front-cells = chunk.map(draw-front)
  
  // Pad the rest of the sheet with empty blocks if we don't have a multiple of 9
  #while front-cells.len() < cards-per-sheet {
    front-cells.push(draw-front(none))
  }

  #align(center + horizon)[
    #grid(
      columns: (card-width,) * cols,
      rows: (card-height,) * rows,
      gutter: 0mm, // Zero-gap allows a single slice with a paper cutter
      ..front-cells
    )
  ]

  #pagebreak()

  // --- B. SHEET BACKS (Horizontally Mirrored) ---
  #let back-cells = ()
  
  #for r in range(rows) {
    let row-start = r * cols
    let row-end = row-start + cols
    
    // Extract row or make it empty if we have run out of cards
    let row-chunk = if row-start < chunk.len() {
      chunk.slice(row-start, calc.min(row-end, chunk.len()))
    } else {
      ()
    }
    
    // Pad incomplete row to full column width
    while row-chunk.len() < cols {
      row-chunk.push(none)
    }
    
    // Crucial step: Reverse the row horizontally so double-sided printing aligns!
    let reversed-row = row-chunk.rev()
    
    for card in reversed-row {
      back-cells.push(draw-back(card))
    }
  }

  #align(center + horizon)[
    #grid(
      columns: (card-width,) * cols,
      rows: (card-height,) * rows,
      gutter: 0mm,
      ..back-cells
    )
  ]

  #if s < num-sheets - 1 [
    #pagebreak()
  ]
]
