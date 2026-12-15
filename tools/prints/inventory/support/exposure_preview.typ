// Inventory exposure-asset preview | media_package | v1.0 | 2026-12-10
// AI assistance: Copilot SDK in VS Code; model/version not supplied.
#import "../../support/design_tokens.typ": *

#set page(paper: "a4", margin: 10mm)
#set text(font: font-ui, size: 8pt)

#let gallery-row(title, paths) = {
  text(weight: "bold", size: 12pt)[#title]
  v(2mm)
  grid(
    columns: if paths.len() == 1 { (1fr,) } else { (1fr, 1fr, 1fr, 1fr, 1fr) },
    gutter: 3mm,
    ..paths.map(path => image(path, width: 100%, height: 32mm, fit: "contain")),
  )
  v(5mm)
}

#text(size: 18pt, weight: "bold")[Exposure assets · aperture]
#v(4mm)
// Change: 
//  - I very much like the Iris representation in the aperture section
//  - Consider opening/closing the extreme examples a bit more clearly
//    -- open the f/1.4 example more clearly
//    -- close the f/5.6 example more clearly
//  - color the bladed in black
//    -- in order to still differentiate the blades from the surrounding ring, color the outline of the blades in a contrasting color (white) and a clear thickness
//  - make the surrounding/most-outer ring/lens-body a bit more distinct (twice as thick)
//    -- give the outer ring a thin white border (e.g. if the ring is 5px thick make it's border 0.5px or similar)
//  - keep the background of the image transparent, including the middle area of the iris
#gallery-row("Seven-blade iris · f-stops", (
  "../images/exposure_triangle/aperture/lens_f1-4.svg",
  "../images/exposure_triangle/aperture/lens_f2.svg",
  "../images/exposure_triangle/aperture/lens_f2-8.svg",
  "../images/exposure_triangle/aperture/lens_f4.svg",
  "../images/exposure_triangle/aperture/lens_f5-6.svg",
))
// Change: 
//  - surround the area of the szene with a thin border (making it more visually distinct and more like a photograph)
//    -- make the border subtle enough to not distract from the scene itself
//  - the scenes should have the same dimensions/size as the aperture images (in this case the 5 iris variants)
//  - choose a different approach to build the scene images, ensuring consistency with the aperture images:
//    -- create 5 distinct element for the scene, to be re-used in each scene variant
//      -> foliage for foreground/the lower part of the scene (the scene looking through the foliage, with a small gap where the person stands)
//      -> a person/fire fighter standing in the middle of the scene
//      -> a tree standing in the midground between the person and foreground foliage, at the right side (not fully on the picture)
//      -> buildings for the background behind the person and infront the mountains
//      -> mountains and sky for the background
//    -- conform with reality at level of aperture and depth of field...
//      -> the person/fire fighter standing in the middle of the scene should always be in focus, while the foreground and background elements may exhibit varying degrees of blur depending on the aperture setting
//      -> foliage should blur first and strongly, while the background mountains may blur more subtly depending on the aperture setting
//      -> the tree in the midground should exhibit moderate blur depending on the aperture setting, more than the buildings but less than foliage
//      -> buildings should exhibit more blur than the mountains but less than the tree, depending on the aperture setting
//      -> at very wide apertures (small f-number), the foreground and background blur will be most pronounced, while at smaller apertures (large f-number), the depth of field will increase, reducing the blur effect on both foreground and background elements
//      -> at the smallest apertures (largest f-number), the depth of field will be at its maximum, keeping most elements in the scene relatively sharp
//      -> at the highest apertures (smallest f-number), the foreground and background blur will be most pronounced, creating a strong separation between the in-focus subject (the person/fire fighter) and the out-of-focus elements (everything else in the scene)
//      -> at the most blurry elements like the foliage in the foreground will seemingly blend into the background / appear softer or even vanished
//    -- this approach ensures that the depth of field effects are consistent with the aperture settings, providing a realistic representation of how different elements in the scene will appear in focus or blurred
//    -- in addition to the blur effect, consider the lighting and exposure changes that occur with different aperture settings, as wider apertures allow more light to enter the camera, potentially affecting the overall brightness and contrast of the scene
//      -> at the widest apertures (smallest f-number), the scene will be brighter due to more light entering the camera, potentially increasing the overall exposure and contrast. Therefore, keep the color of the enclosing photo border, but brighten the scene elements accordingly (e.g. with a semi-transparent white overlay OR change the blacks/colors in the scene elements to something more light)
//      -> at smaller apertures (larger f-number), less light enters the camera, potentially resulting in a darker scene. Adjust the scene elements accordingly to maintain proper exposure and contrast. Therefore, darken the scene elements appropriately (e.g. with a semi-transparent black overlay OR change the colors in the scene elements to something darker)
//      -> keep the middle version of the aperture range as the reference for proper exposure and contrast, adjusting the other versions accordingly to reflect the changes in light admitted through the aperture settings
#gallery-row("Same scene · depth of field", (
  "../images/exposure_triangle/aperture/scene_f1-4.svg",
  "../images/exposure_triangle/aperture/scene_f2.svg",
  "../images/exposure_triangle/aperture/scene_f2-8.svg",
  "../images/exposure_triangle/aperture/scene_f4.svg",
  "../images/exposure_triangle/aperture/scene_f5-6.svg",
))
#gallery-row("Light admitted · wide to small opening", (
  "../images/exposure_triangle/aperture/light-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · shutter speed]
#v(4mm)
#gallery-row("Clock and elapsed-time indicators", (
  "../images/exposure_triangle/shutter/indicator_1-1000.svg",
  "../images/exposure_triangle/shutter/indicator_1-500.svg",
  "../images/exposure_triangle/shutter/indicator_1-250.svg",
  "../images/exposure_triangle/shutter/indicator_1-125.svg",
  "../images/exposure_triangle/shutter/indicator_1-60.svg",
))
#gallery-row("Same scene · motion blur", (
  "../images/exposure_triangle/shutter/scene_1-1000.svg",
  "../images/exposure_triangle/shutter/scene_1-500.svg",
  "../images/exposure_triangle/shutter/scene_1-250.svg",
  "../images/exposure_triangle/shutter/scene_1-125.svg",
  "../images/exposure_triangle/shutter/scene_1-60.svg",
))
#gallery-row("Exposure duration · fast to slow", (
  "../images/exposure_triangle/shutter/time-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · ISO]
#v(4mm)
#gallery-row("Sensor grain indicators", (
  "../images/exposure_triangle/iso/sensor_100.svg",
  "../images/exposure_triangle/iso/sensor_200.svg",
  "../images/exposure_triangle/iso/sensor_400.svg",
  "../images/exposure_triangle/iso/sensor_800.svg",
  "../images/exposure_triangle/iso/sensor_1600.svg",
))
#gallery-row("Same scene · image noise", (
  "../images/exposure_triangle/iso/scene_100.svg",
  "../images/exposure_triangle/iso/scene_200.svg",
  "../images/exposure_triangle/iso/scene_400.svg",
  "../images/exposure_triangle/iso/scene_800.svg",
  "../images/exposure_triangle/iso/scene_1600.svg",
))
#gallery-row("Signal amplification and noise", (
  "../images/exposure_triangle/iso/noise-range.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure assets · exposure result]
#v(4mm)
#gallery-row("Same scene · exposure compensation", (
  "../images/exposure_triangle/exposure/scene_minus2ev.svg",
  "../images/exposure_triangle/exposure/scene_minus1ev.svg",
  "../images/exposure_triangle/exposure/scene_zero0ev.svg",
  "../images/exposure_triangle/exposure/scene_plus1ev.svg",
  "../images/exposure_triangle/exposure/scene_plus2ev.svg",
))
#gallery-row("Exposure meter positions", (
  "../images/exposure_triangle/exposure/meter_minus2ev.svg",
  "../images/exposure_triangle/exposure/meter_minus1ev.svg",
  "../images/exposure_triangle/exposure/meter_zero0ev.svg",
  "../images/exposure_triangle/exposure/meter_plus1ev.svg",
  "../images/exposure_triangle/exposure/meter_plus2ev.svg",
))

#pagebreak()
#text(size: 18pt, weight: "bold")[Exposure triangle · overview assets]
#v(4mm)
#grid(
  columns: (1fr, 1fr),
  gutter: 8mm,
  image("../images/exposure_triangle.svg", width: 100%, height: 150mm, fit: "contain"),
  image("../images/exposure_triangle_de.svg", width: 100%, height: 150mm, fit: "contain"),
)
