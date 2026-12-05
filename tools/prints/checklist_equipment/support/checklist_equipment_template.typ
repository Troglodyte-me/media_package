// EQUIPMENT CHECKLIST TEMPLATE | media_package | Updated 2026-12-05
// Project: https://github.com/Troglodyte-me/media_package
// Project authors: Konrad Keck and contributors.
// AI-assisted checklist design: Mammouth.AI and Gemini 3.5 Flash.
// Preamble updated with AI assistance: AI assistant using Copilot SDK in VS Code;
// model/version not supplied.
// Licensing: see the repository LICENSE; third-party assets retain their own rights.
// Intended as a starting point for an equipment checklist; review before use.
// Use to create new language versions or a custom checklist.

#import "checklist_equipment_design.typ": *

// User settings: replace the example title, subtitle, locale, and checklist content.
#let title = "Equipment Checklist Template"
#let title_header = upper(title) + " | RENTAL"
#let sub_title = "Barebone template for creating your own checklist printout"
#let show-notice = true
#let ai-model-version = none

#show: doc => setup-page(title_header, doc, locale: "en", show-notice: show-notice, ai-model-version: ai-model-version)
#show: doc => setup-text(doc)

// ---- DOCUMENT CONTENT ----

#align(center)[
  #text(size: 20pt, weight: "bold", fill: color-text)[#title] \
  #text(size: 10pt, fill: color-text-muted)[#sub_title]
]

#v(10pt)

#section-heading("1. Before")

#check_item("First Item", "Include some explanatory text here for the first checklist item. This is a template, so you can customize it as needed.")

#check_item("Second Item", "Include some explanatory text here for the second checklist item. This is a template, so you can customize it as needed.")

#check_item("Third Item", "Include some explanatory text here for the third checklist item. This is a template, so you can customize it as needed.")

*Hint* --
This is just regularly text for additional information. 
You can add as many of these as you like, and they will be displayed in the checklist printout.


#section-heading("2. While")

#check_item("Another Item", "Include some explanatory text here for another checklist item. This is a template, so you can customize it as needed.")

*Hint* --
These hints are free-form as are the headings and checklist items. 
You can add as many of these as you like, or design them to suit your needs.

#section-heading("3. After")

#check_item("Last Item", "Include some explanatory text here for the last checklist item. This is a template, so you can customize it as needed.")

#v(2em)

Feedback and suggestions for improvement are always welcome.

#v(1fr)
// this is the end of the template - it closes with a feedback link to the GitHub repository for the media_package project, where you can provide feedback or suggestions for improvement.
#feedback-link(
  "https://github.com/Troglodyte-me/media_package",
  "For more information and feedback
simply follow the link.",
  alt-url: "" // already displayed url in footer, so no need to show it again
)
// you can also use the QR-code feature to link to your own project or website.