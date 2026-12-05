// Support module for the legacy table helpers.
#import "../../../support/design_tokens.typ": *

#let inventory_table_theme = (
  header_fill: color-primary,
  header_text_fill: white,
  row_even_fill: color-background-alt,
  row_odd_fill: color-background,
  body_stroke: 0.4pt + color-border,
)

#let inventory_table_font_sizes = (
  camera: 6.8pt,
  lens: 8pt,
  filter: 7.4pt,
)

#let inventory_table_columns = (
  camera: (auto, 2.8fr, 1.25fr, 1.75fr, 1.45fr, 0.95fr, 0.9fr, 1fr, 3.1fr),
  lens: (auto, 2.2fr, 1.2fr, 0.9fr, 1.5fr, 0.9fr, 1.1fr, 1.2fr, 1.6fr, 2.8fr),
  filter: (auto, 2.6fr, 1.1fr, 1.5fr, 1.8fr, 3fr),
)

#let table_fill(theme) = (x, y) => {
  if y == 0 { theme.header_fill }
  else if calc.even(y) { theme.row_even_fill }
  else { theme.row_odd_fill }
}

#let table_stroke(theme) = (x, y) => {
  if y == 0 { none } else { theme.body_stroke }
}

#let table_align = (col, row) => {
  if row == 0 { center + horizon } else { left + horizon }
}