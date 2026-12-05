// media_package shared print design tokens | Updated 2026-12-05
// Project authors: Konrad Keck and contributors.
// AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied.
// Keep static SVG colors aligned with these values; SVGs cannot import Typst tokens.
#let color-primary = rgb("#1a365d")
#let color-secondary = color-primary
#let color-accent = rgb("#e97132")
#let color-alert = rgb("#b42318")
#let color-background = white
#let color-background-alt = rgb("#f2f6f7")
#let color-border = rgb("#d9e2e5")
#let color-text = rgb("#1c2933")
#let color-text-muted = rgb("#637580")
#let color-white-soft = rgb("#cbd8e1")

// Explicit fallbacks keep the same documents renderable on Windows and Linux.
#let font-body = "Libertinus Serif"
#let font-ui = ("Arial", "Libertinus Serif")
