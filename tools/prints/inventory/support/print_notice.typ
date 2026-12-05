// Support module: keep in sync with checklist_equipment/support/print_notice.typ.
// Shared palette migration: AI assistant using Copilot SDK in VS Code; model/version not supplied.
#import "../../support/design_tokens.typ": *

#let notice-text = (
  en: (
    title: "Project and usage notice",
    eyebrow: "MEDIA PACKAGE  /  PRINT EDITION",
    subtitle: "Equipment reference and attribution",
    about: "The project",
    usage: "Before use",
    assets: "Images and other material",
    assistance: "AI assistance",
    author: "Project authors: Konrad Keck and contributors.",
    project: "Project and license:",
    use: "These printouts are intended for internal equipment use; see the project license for reuse terms. Check equipment and follow the relevant manual before use.",
    rights: "Third-party images and other material remain subject to their own rights and licenses. Use only material you are permitted to reproduce and provide required attribution.",
    credits: "Image and icon credits are shown on the relevant inventory cards.",
    ai: "AI assistance: AI assistant using Copilot SDK in VS Code.",
    earlier-ai: "Earlier checklist design assistance: Mammouth.AI and Gemini 3.5 Flash.",
    version: "AI model/version:",
    unknown: "not supplied",
  ),
  de: (
    title: "Projekt- und Nutzungshinweise",
    eyebrow: "MEDIA PACKAGE  /  DRUCKAUSGABE",
    subtitle: "Ausrüstungsübersicht und Quellenangaben",
    about: "Das Projekt",
    usage: "Vor der Nutzung",
    assets: "Bilder und andere Materialien",
    assistance: "KI-Unterstützung",
    author: "Projekturheber: Konrad Keck und Mitwirkende.",
    project: "Projekt und Lizenz:",
    use: "Diese Ausdrucke sind für die interne Gerätenutzung gedacht; für die Weiterverwendung gilt die Projektlizenz. Ausrüstung prüfen und vor der Nutzung die jeweilige Anleitung beachten.",
    rights: "Für Bilder und andere Materialien Dritter gelten deren eigene Rechte und Lizenzen. Nur Material mit entsprechender Erlaubnis verwenden und erforderliche Quellen nennen.",
    credits: "Bild- und Icon-Nachweise stehen auf den jeweiligen Inventarkarten.",
    ai: "KI-Unterstützung: KI-Assistent mit Copilot SDK in VS Code.",
    earlier-ai: "Frühere KI-Unterstützung beim Checklisten-Design: Mammouth.AI und Gemini 3.5 Flash.",
    version: "KI-Modell/-Version:",
    unknown: "nicht angegeben",
  ),
)

#let print-notice(locale, project-url, ai-model-version: none) = {
  let words = notice-text.at(locale)
  let version = if ai-model-version == none { words.unknown } else { ai-model-version }
  let panel(title, body) = block(
    width: 100%,
    inset: (x: 12pt, y: 11pt),
    fill: color-background-alt,
    stroke: 0.4pt + color-border,
    [
      #text(size: 9pt, weight: "bold", fill: color-primary)[#title]
      #v(6pt)
      #text(size: 9pt, fill: color-text)[#body]
    ],
  )
  set text(font: font-ui, size: 9pt)
  set par(leading: 0.55em, spacing: 7pt)
  [
    #block(width: 100%, inset: (x: 17pt, y: 15pt), fill: color-primary)[
      #text(size: 8pt, weight: "bold", fill: color-white-soft)[#words.eyebrow]
      #v(7pt)
      #text(size: 19pt, weight: "bold", fill: white)[#words.title]
      #v(5pt)
      #text(size: 9pt, fill: color-white-soft)[#words.subtitle]
      #v(10pt)
      #block(width: 35pt, height: 2pt, fill: color-accent)
    ]
    #v(16pt)
    #grid(
      columns: (1fr, 1fr),
      gutter: (12pt, 12pt),
      align: top,
      panel(words.about, [
        #words.author
        #parbreak()
        #words.project #link(project-url)[#project-url]
      ]),
      panel(words.usage, [#words.use]),
      panel(words.assets, [
        #words.rights
        #parbreak()
        #words.credits
      ]),
      panel(words.assistance, [
        #words.ai
        #parbreak()
        #words.earlier-ai
        #parbreak()
        #text(fill: color-text-muted)[#words.version #version]
      ]),
    )
  ]
}
