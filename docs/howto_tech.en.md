# HowTo: Shoot a Photo

> [!NOTE]
> **Work in progress.** This English chapter is an incomplete working draft. A German version is planned and will be translated as soon as possible; some sections, sources and illustrations remain to be developed or reviewed.
> [German version (in progress)](./howto_tech.de.md).

<!-- 
Change: 
 - all specific terminology should be introduced either here or - where thematically more relevant - in another file within the project, with valuable sources.
   -- for simple terminology this can be a simple (same language) wikipedia article
   -- for more complex advice and information (especially in terms of how to handle what and when) a proper source should be given
   -- sources should be ideally open source and free for everyone
   -- when there is a meaningful and high value source to a subject (e.g. Einsteins publication on the Theory of Relativity in order to explain how light and gravity work) - try to point to the original
   -- each new source must be validated by a human; sources that have not been validated yet, must be marked as AI added
  - the text must be linguistically cleaned and rounded
    -- sentences should be short and clear. They should - ideally - only communicate one thing at a time, so that the user on search of knowledge gets one advice and not many. It needs to be explained, like to a five-year old.
   -- Chapters, sections, sub-sections etc. should be rather short, so that the reader in search of knowledge finds a quick answer and everything necessary to start a deeper research from there on (e.g. following links, looking up other terms within the documentation, etc.). Where they get too long - even after straightening the language - they should be intercut into more convenient pieces.
   -- the language used should not be technical or scientific, though still introducing the non-adapt reader to complex and complicated matters of photography (and other media stuff)  
   -- complex ideas should ideally always be supported by graphics, that are open source (and properly cited) or are ideally created here as SVG (if it's schematic) 
   -- the language should feel natural, when reading. Only when it's about specifics (do A, do B, then do C) a bullet-point list with staccato language is probably better suited. Therefore, try to find the best linguistic approach for each subject and handle them individually as good as possible. 
   -- in contrast but complimentary to the previous change-comment, the entire documentation in this repository (and more specifically in ./docs directory) as a whole needs to feel like one coherent body.
 - the entire text needs to be translated into a separate file with a language short at the end (in this case from English "howto_tech.en.md" to German "howto_tech.de.md")
   -- translations should cover the same things, but sources should be ideally in the same language (especially wikipedia articles) and preserve the meaning rather than the exact words; supporting the idea and the reader rather than the sentence structure
   -- either language should treat language as a tool to convey knowledge in the most culture-context appropriate way. Therefore the use of metaphors, real world examples and popular pattern of speech are welcome -- as long as they are still appropriate, not distracting, and allowing a good flowing read.
   -- each language version should preserve the **lingua franca** (important !!!!): the version of each technical term needed to research the topic further. For example, use "Mount" as well as "Bajonettverschluss" in the German translation so that people will understand that term should they look for other lenses or camera bodies. 
   -- standard English is to be British English (RP), this does not overwrite the "lingua franca" standard: If there are a British and (e.g.) an American term for the same thing, the British is always written and the American added, should it be a case of "lingua franca".
 - the script should be annotated, so that developes can see, where an AI helped how and how much. These annotations should also give the AI (name, model, version, etc.) as precise as possible.
   -- comments should also indicate meta information, that is important to the text, but should not be printed to the reader; documenting the writing process and background information. 
 - abbreviations should be given, collected and interlinked: 
   -- the first time a "thing" is described and has a common abbreviation, it should be spelled out completely. Like in the chapter about different mounts, the mount "Micro-Four-Thirds" should be spelled out, then given the abbreviation (MFT), then long and short version should be added to the Glossary and all "MFT"s should be linked to the longer (sub-) section explaining mounts and what Micro-Four-Thirds is.
 - the documentation should not give away may actual inventory (therefore it's .gitignore'ed) but to be useful the text should default to the usual setup (i.e. full-frame cameras) and mention other standards for comparisons (e.g. MFT as that's the dominant standard in my inventory -> see the inventory print section of the repository)
 - the below sections explain the exposure triangle. The exposure section itself, is meant to be a short version summarizing it all while adding the exposure automation controls to the lot. The sections before that detail the three parts of the triangle (ISO, aperture, and Speed) highlighting how each not only changes the light exposure but has also other effects. 
   -- these, one could attempt to master as a form of photography "craft"
   -- otherwise, one could also use them intentionally as a form of photography "art"
   -- truth lies possibly in-between
   -- the text should therefore strive, to 
-->

This introduction to photography (aka "shooting a photo") serves as a quick start for beginners. 
It focuses on using photo cameras with exchangeable lenses, but also applies in its basics for usage with other cameras - like in smart phones.
It's not meant to be a complete guide. 
The technical adaption of each principle described here, may be realized in very different ways depending on the device in use.
Please refer to named sources for more information, lookup device usage in their respective manuals or start your own research.

Feedback and error correction always welcome.

## Introduction

> [!INFO] In photography everything starts with light:
> Originally **light** was collected with a **film** leading to **exposure**. Today this purpose is carried by software controlled **sensors**. 

Before hitting the sensor, light is transmitted through a **lens** that can be hard attached (fixed) or exchangeable (mounted). In general, longer focal **lengths** - *colloquially known as **zoom*** - make the motive appear closer in the final image; while **aperture** - *also known as **f-stop*** - controls how much light passes through the lens and affects **depth of field** (how much of the image appears **in focus**).

Finally, **time** or **speed** is a factor that allows more or less light to pass through the lens onto the sensor till exposure is completed. 
When more time passes, not just more light can be read, but also the motive may change in the meantime (e.g. move or jitter). 
Shorter exposure times reduce motion blur and therefore produce crisper images. 
But they also may lack light. 

How to bring these factors together is a *craft* as well as it is an *artistic choice*. 
There is no definitive *right* or *wrong*. 
However, the chapters below are meant how things are working and are interconnected, so you can make an informed decision.

> [!TIP]
> Beginners and hobbyists are well advised, to run automatic configurations at first.
> Then opt towards self-set obstacles (only one focal length, fixed f-stop, certain exposure time) for training session.
> Only in non-essential situations or after well grounded training, switch to full manual mode.

To start, you should look at these chapters first and then do an in-depth read, where you see need for more information: 
<!-- Change: following list to be linked accordingly (once available inside the project); list is not (yet) complete -->
1. **Rule of thirds** 
1. **Exposure Triangle**

## Sensor

### types of camera
<!-- 
Change:
  - I don't recall what I've attempted here. 
    -- I guess, I wanted to give a brief overview of what different kinds of gear one could encounter. 
    -- For that purpose two sources are relevant: 
      -> A) common and most important gear : like smart phones and full-frame cameras as they are respectively omnipresent in daily life or standard in photography
      -> and B) the gear available to the reader as in my inventory lists (most specifically "inventory_cameras_20261208.yaml")
    -- either way, the table should work and not be displayed like a crashed match-stick-house
  - Otherwise it might make more sense to move the entries in this table into the Glossary file
  - For illustration of how cameras can be assembled, one can add (at an appropriate position) the camera image: camera_gear_assembly.svg
 -->

Incomplete list of examples to keep the conversation running:

| --- | --- | --- |
| Mirror | A mirror in the camera body allows to see the picture as you take it. | Obsolete as digital sensors can do both things simultaniously without mirror |
| DSLR | Mirrorless cameras | replacing mirror-cameras (with few exceptions) |
| Smart Phones | Smart Phones | Very smart phones |

### ISO levels
<!-- 
Change: 
  - You can use the ISO SVGs provided in the inventory section, for making things more visual
    -- when using them, think about how reasonable this approach is and whether either the surrounding text should be changed to fit the imaged or the graphic be altered in order to fit the narrative. 
    -- it may be reasonable to attempt to copy the sensor approach of graphics to show ISO levels, to do a second set of SVG this time with (analog) photo film -> thereby giving opportunity to contrast the old interpretation of ISO versus the new
  - in my preview the link looks damaged.
  - something in the text is off. Please check for errors (stylistically as well as typographically as well as logically/factual)
  - maybe add a sentence, where digital cameras usually hide the ISO options
-->
Originally **light** was collected with a photosensitive chemical (i.e. silver halide crystals) on a **film**.
Different kinds of films would use different components to create various effects like black-and-white versus color, or various levels of light sensitivity measured in ISO.
Important here is, that a film with ```ISO 400``` would perform better at low light conditions than an ```ISO 100``` film, as it has more photo sensitive particles per square [see [Wikipedia: Film speed](https://en.wikipedia.org/wiki/Film_speed)].
The higher ISO film uses larger, more light-sensitive grains, which capture light more easily but produce more visible grain.
Therefore higher ISO increases noise and reduces dynamic range, which can make images look grainy and less detailed.
Therefore, one should shoot at the lowest possible ISO level and only dial up if light gets too dim. 

This logic has been passed down to the digital age as well. 
Unlike the analogue predecessors, modern **sensors** can be adjusted on-the-fly, to run a large volume of various ISO levels. The general behaviour however, is largely the same. 
At the same time, what has to be considered "dim" as well as "high" or "low" ISO levels, depends largely on the camera. 
It is advised to shoot several pictures at low and high ISO levels to get a feeling how the camera interprets the specific scene (or lighting to be exact) and how the camera interprets it at various ISO levels. 
Try to find the level of where it is too dark or the ISO too high - and use those as guardrails for your photography.

### Sensor Size
<!-- 
Change: 
 - The difference in perception about what is important on a sensor is to be preserved. 
   -- there are several technical specifications more-or-less important to the photo; most should be named for orientation, only the most important should here be explained - also when they are known to the audience (e.g. through advertisement) but are actually less important (as written below)
   -- brainstorm the most pressing concepts by that narrative standard and then come up with a list of factors to consider across several brands (Canon, Olympus, Sony, Hasselblatt etc), categories of cameras (bridge, compact, analog, digital, smart phone, etc) or application (brightness/darkness, movement, nature, artistic, etc)
 - to recognize full-frame is important. To understand the difference between full-frame and other standards however, is even more pressing, as it has a quit big influence on how to select and use different kinds of gear with one-another. Make sure this properly explained and understood in a consumable way.
  -- I guess the below image, can be exchanged for the one in the inventory list serving the same purpose: perception_length.svg
-->
Usually people look at the numbers of pixels (px) or size of the resulting image file (MB). However, most interesting is the sensor form factor of the sensor. 

Originally, one of the most common film format was 35mm [see [Wikipedia: 135 film](https://en.wikipedia.org/wiki/135_film)]. That means it measures 24×36mm in a 3:2 side ratio. 
This ratio has been continued into digital as "full-frame" sensor size and is the de-facto standard used in professional photography.
Alongside other professional systems, it has also become a common reference format depending on the application, but also in TV and cinema. 
There are certainly other form factors like the bigger [Medium format](https://en.wikipedia.org/wiki/Medium_format) [Wikipedia] (used for high class advertisement) or the smaller [Micro Four Thirds system](https://en.wikipedia.org/wiki/Micro_Four_Thirds_system) [Wikipedia] or the various even smaller smartphone sensors. 
The smaller sensors are also referenced as "crop" sized, whereas the ratio between full-frame and the sensor in use is described as "crop factor": 
$C = \frac{full}{crop} \Longrightarrow \frac{full-frame = 50mm}{MFT = 25mm} = 2x$.

<img src="https://upload.wikimedia.org/wikipedia/commons/0/0e/Sensor_sizes_overlaid_inside_-_updated.svg" width="150" alt="Nested rectangular outlines compare digital camera sensor formats inside a larger 35 mm full frame rectangle, showing how smaller formats crop the captured scene. Labels in the diagram identify common formats and sizes, including full frame 36 × 24 mm and smaller classes such as APS C, Micro Four Thirds, and compact or phone style sensors. The layout is a neutral technical chart on a plain background and conveys an informative educational tone.">

### in-camera image processing 
<!-- 
Change: 
  - the most important bit here is the option of many digital cameras to output RAW files. 
    -- the benefit is more control in post-production, but one needs to activate the function first and use it correctly -> post-production is then a step in a different file: howto_post.en.md (and accordingly other languages)
    -- it should be named here briefly, to make people aware **while** they handle the hardware. Made aware when they look at the taken pictures, would be too late. A reference to one-another's respective sections however, would be advised
  - the other details should be prioritized, as they are seemingly less important to the task at hand. The less important or meaningful they should be held short, put elsewhere or even deleted. Make a evaluation before you handle that step. The iterate carefully till you get the best version of the text.
  - AI is a topic of political debate. Highlight the discussion, make people aware to be careful and mark AI-exposed content accordingly, but keep it short as the development is currently rendering any information stale practically within days of posting.
-->
As film is only used in vintage photography, all photos are now primarily digital files.
It should be noted here, that photo film reacts chemical to light, while sensors do so on a photon-electronic level. 
Both film and digital have distinct characteristics; digital offers greater flexibility and consistency, while film has a unique aesthetic.

At the same time, in-camera technology keeps evolving. 
Largely, this sentiment is held towards the sensors that not only come in sizes but also types (see CCD and CMO in [Wikipedia: Image sensor](https://en.wikipedia.org/wiki/Image_sensor)). Today however, this is enhanced by computing power running the sensor readings, applying image "filters" and converting them into manageable files. 
It is considered professional, not just saving the result (e.g. a JPG file) but where possible also the RAW file (often DNG, ORF, RAW or other file extensions depending on manufacturer). 
Largely RAW files are considered the "negatives" of the digital age.
Holders of the original RAW file are often considered owner and photographer of an image. 
They allow reproducibility and potential enhanced post-processing (see [Wikipedia: Raw image format](https://en.wikipedia.org/wiki/Raw_image_format)). 
However, it takes special software, further training and practice to actually make use of them. 
They are certainly pro-material - but in order to learn them, one should try collecting them early.

> [!TIP]
> Check your camera and mobile settings.
> They often allow to enable saving in RAW format end may even save them  alongside JPG.

Newer cameras (and especially phones with *CPU*, *GPU* or better *NPU*) enhance images further through **AI**, changing how images are taken and processed later on. 

At this point, it is sufficient to highlight, that artistically this is okay.
From a craftsmens' perspective the image produced is not any longer the image taken but mixed and changed through other images beyond what would manually be humanly pheasable. 
There is a large philosophical debate, whether these images can still be acknowledged as photos [source] and whether they touch legal matters [source]. 
Therefore - for the intermediate - caution is advised with such technology (see later chapter).

## Lenses

<!-- 
Change: 
  - for a memorable entry, one could start here with a reference to the eldest cameras (e.g. the camera obscura) to explain the functionality. 
    -- this highlights, how a big hole in the "camera" makes much light but a fuzzy image, while a tiny hole makes a sharp image (at a certain spot)

 -->
Light in this topic must follow a geometric logic in time and space. 
The lens (device) plays a major role, as the build in (individual) lens (or lenses) distort the light in multiple ways: 
Lens design affects sharpness, distortion, color rendering, and contrast.
They come in hard attached (fixed) or exchangeable, as well as with variable focal length (als known as Zoom lens) or fixed (also known as Prime lens).

### Focal Length / Zoom
<!-- 
Change: 
 - again a chance to mention, that (a) all cameras are build fundamentally the same and all work require lenses; (b) some cameras can attach/detach their lenses while others are fixed (c) and zoom is a relative construct depending what is measured by what. (d) Lenses come in variates with a range of capabilities but also limitations and that (e) analog are usually harder to master but much cheaper than digital and (f) on the sensor zoom ain't the same as crop when it comes to optics
   -- it is important to highlight, that 50mm is in most statements assumed to be the default/standard perspective/focal length. This is relevant for everything depending on full-frame. 
 - the "tip" is important as amateurs can't know the difference but want to photograph something "bigger" or "closer" or "broader" without knowing the implications. However, it still needs short and easy to understand.
 - maybe do some basic optics excursion here, introducing the base terminology before handling each topic more hands on / practical and ready for field application.
 - compare the factors and descriptions in the zoom explanation with the corresponding SVG (perception_length.svg). They should be consistent.
   -- either way, make a fact check and align in both accordingly.
- the list of "Special applications (examples)" could be longer (evaluate what may be missing), but the descriptions should be more crisp (better linking to a good source, than waisting space).
 - I'm uncertain, whether the wording is transporting what "focal length" is. Please evaluate.
-->
Focal length determines the field of view in the final image. It is primarily expressed in Millimeter (mm) instead of what is colloquially known as zoom for two reasons: 
1. The appearance of closeness to the motive depends on the sensor size. `50mm` on full-frame roughly resembles a natural perspective. To achieve the same effect on micro-four-third sensors (MFT, about half the size of full-frame) can be achieved at about `25mm`. However the curvature and crop of the image perspective will be percieved slightly differently.  
1. Zoom has no genuine definition (see below). 
    - **Optical Zoom** is applied via mechanics inside the lens or camera body. This stands in contrast to **Digital Zoom**, which is applied by software, cropping the image. 
    - Beyond digital zoom, the **Crop Factor** is to be considered when using a *"big" lens* and a *"small" sensor*, as the light that shines through the lenses into the body might not fully cover the sensor, the image is cropped.

> [!TIP]
> Rules of thumb:
>> **advertisement**: usually the $ratio = max/min$ of focal lengths - e.g. a lens of ```14-150mm``` makes $\frac{150mm}{14mm} = 10.7x\ Zoom$ (lens).
>
>> **comparison with natural perspective**: the $ratio = \frac{focal\ length}{natural\ perspective}$ (given sensor size) - e.g. a `75mm` lens on MFT $= 3x\ Zoom$ (factor)
>
>> **virtual Zoom**: software heavy products (e.g. smart phones) often employ their own Zoom-calculation, which are hardly comparable by themselves. Look up the technical specifications for more information.

In general lenses and zooms are defined like this: 
  - Normal lenses at natural perspective till double that (so 25-50mm on an MFT sensor)
  - Wide angle and Ultra-wide at lower levels than human perception (below 25mm on an MFT sensor)
  - Zoom and Tele-Zoom lenses beyond double human perception (beyond 50mm on an MFT sensor)

Special applications (examples):
  - **Portrait**: any lens but especially at around 1.3x till 2.5x natural perception with high aperture (around `f/1`), are optically especially fit for portrait photography (of people) as their geometrical representation of human features and faces appears aesthetically more pleasing to the human eye while the low aperture makes them stand out from the background.
  - **Macro**: especially designed for a depth of field (see below) at very close distances for extremely detailed close distance pictures (e.g. insects, electronics, etc). Similar effect can be generated with macro-rings between any other lens and the camera body shortening pushing the focal length geometrically.
  - **Fish-eye**: bending the image perspective beyond natural proportions (like seeing through a fish eye / fish eye perspective). Used for artistic purposes and often less costly than a normal wide‑angle lens of same focal length. Effect can also reproduced with adapters ontop the lense.
  - **Anamorphic**: lenses that stretch the image in one dimension which then needs to be squeezed back to normal proportions in post-production, leading to a special cinematic look (see [Wikipedia: Anamorphic format](https://en.wikipedia.org/wiki/Anamorphic_format))
  - **Cinelens**: Similar to normal lenses, but specifically designed to produce continuously stable pictures required in filming. I.e. keeping focus while zooming. 
  - **[tilt–shift lenses](https://en.wikipedia.org/wiki/Tilt%E2%80%93shift_photography)**: lenses that allow tilting or shifting the otherwise barrel-like lens body. Especially useful when doing fake-miniature photos. 

> [!IMPORTANT]
> In a lot of tutorial you will encounter lens sizes for certain purposes.
> Most assume full-frame standards, therefore the choise of lenses presented usually focuses on natural perception at `50mm`.
> Ensure to convert always to the factor you are using e.g. MFT at half full-frame.

## filters
<!-- Change: this section is important - but the heading is probably at the wrong location -->

### F-stop
<!-- 
Change: 
 - fact-check this section more thoroughly, as I'm less uncertain I explained it correctly -> especially the math-formulas
   -- maybe evaluate whether it makes sense, doing so much maths at all, given this is a beginners lookup documentation for on the go.
 - in the table below, you can use the iris SVG images for illustration. Accordingly, every aspect of the table should be made consistant with the others.
 - again it makes sense pointing the attention to the "camera obscura" example
-->
F-stop or otherwise known as "**aperture**" is primarily realised as a physical **iris** within the lens allowing more or less light to pass.
The lower the f-Stop (e.g. `f/1.4`) the more light can pass through an open iris. 
In contrast, a higher f-Stop (e.g. `f/22`) will narrow the iris and thereby allow only little light to pass. 
Conventional scales are calculated in stops of $f/(\sqrt{2})^n$, where $n$ is defined as a step doubling/halving the amount of light to the next step (see [Wikipedia: f-number](https://en.wikipedia.org/wiki/F-number)). 

Three things have to be acknowledged here however: 
1. with a wider opened lens / a lower f-stop, depth of field becomes shallower (see below).
1. with digital photography and mobile phones, cameras may use a fixed aperture; and depth-of-field effects are often simulated computationally.
1. due to physical limitations, no lens has the full spectrum of f-stop/aperture available. Instead, lenses will have the minimal f-stop engraved for reference. 

#### Examples for Aperture
| Aperture | `f/1` | `f/4` | `f/8` | `f/16` | `f/22` |
|---|---|---|---|---|---|
| | $ f/1 = \frac{f}{(\sqrt{2})^0} $ | $ f/4 = \frac{f}{(\sqrt{2})^4} $ | $ f/8 = \frac{f}{(\sqrt{2})^6} $ | $ f/16 = \frac{f}{(\sqrt{2})^8} $ | $ f/22 = \frac{f}{(\sqrt{2})^9} $ |
| iris position | <img src="./img/aperture-f01-wide.svg" width="25" alt="Aperture f/1 - iris wide open"> | <img src="./img/aperture-f04-open.svg" width="25" alt="Aperture f/4 - iris very open"> | <img src="./img/aperture-f08-medium.svg" width="25" alt="Aperture f/8 - iris medium open"> | <img src="./img/aperture-f16-narrow.svg" width="25" alt="Aperture f/16 - iris narrow"> | <img src="./img/aperture-f22-tight.svg" width="25" alt="Aperture f/22 - iris tight and nearly closed"> |
| lighting | <svg width="50" height="50" viewBox="0 0 50 50" xmlns="http://www.w3.org/2000/svg" aria-label="#F5F5F5"><rect width="50" height="50" fill="#F5F5F5"/></svg> | <svg width="50" height="50" viewBox="0 0 50 50" xmlns="http://www.w3.org/2000/svg" aria-label="#AAAAAA"><rect width="50" height="50" fill="#AAAAAA"/></svg> | <svg width="50" height="50" viewBox="0 0 50 50" xmlns="http://www.w3.org/2000/svg" aria-label="#7F7F7F"><rect width="50" height="50" fill="#7F7F7F"/></svg> | <svg width="50" height="50" viewBox="0 0 50 50" xmlns="http://www.w3.org/2000/svg" aria-label="#555555"><rect width="50" height="50" fill="#555555"/></svg> | <svg width="50" height="50" viewBox="0 0 50 50" xmlns="http://www.w3.org/2000/svg" aria-label="#0A0A0A"><rect width="50" height="50" fill="#0A0A0A"/></svg> |
| focus | | | | | |

(images simplified for reference)

### Focus
<!-- 
Change: 
 - again, this section deserves scrutiny, especially what effects the range of focus how, is important to get right and state understandable (even for lay-photographers)
 - evaluate whether additional topics to be added here or elsewhere and/or linked to one-another (e.g. lenses, focal length, etc.)
 - Manual Focus and Autofocus are to be described (somehow & somewhere): 
   -- Manual Focus is hard to master, and may depend on eye-sight (if you wear glasses). Therefore it should be described and tips given, how to make it easier and how to find lenses (see f-stop) that are easier or harder (given your requirements/scenario)
   -- Autofocus should be described, because it's nuanced: How does the camera finds the spot to make sharp? Are there options? Possibilities to make it more reliable? How to trigger focus, before/without taking a picture? How to adjust it? 
   -- Either way, depends on the hard- as well as software the individual brand has designed. Therefore the explanations need to be specific enough to carry the user over the threshold, but brought enough he/she can apply it to any/most cameras/lenses (especially those in the inventory)

-->
At the same time however, f-stops affect how much of the scene appears in focus. This effect is described as **depth of field**. 
It is dialed in through the physical lens or when physics aren't available software controlled (e.g. in smart phones). 
This process can also be done electronically - by **autofocus** (AF) - if lenses and body are digital and their connection is intact (the connection can be tethered if lens and body are not compatible or if the contacts are blocked, like with analog rings or adapters inbetween).

At the same aperture / f-stop, the depth of field grows with distance to the camera, making it easier to dial in the focus point or making it impossible at lower distances (macro photography).

> [!TIP]
> If focus on a subject is very hard or not possible at all, either raise the f-stop (increasing the depth of field but also darkening the image) and/or distance yourself from the subject.


* Autofocus
  * AF-S / AF-C
  * Focus points
  * Face detection

## Light
<!--
Change: 
 - the lights chapter is critical; I can say something about shutter speed but everything (especially artificial) lighting I'm pretty lost in...
   -- please review and rewrite accordingly
-->
Light behaves as particles but also in waves, giving it unique physical properties. 
Furthermore you measure intensity in lux ($lx$) and temperature in degrees Kelvin ($°K$).

### Time & Shutter Speed
<!-- ToDo:
* time measurement 
* shake: 
  * jitter (own hand) / time delay / tripod (rule-of-thumb: shutter speed by focal length)
  * movement (motive) 
* long time exposure

Change: 
 - keep in mind, that time, speed and shutter are interchangeable but not the same. There should be a paragraph explaining each, before using them. 
 - people may not be familia with how different displays (from different brands) show time. That should be explained as well (especially given using this with multiple language backgrounds)
 - the sub-section of motion blur should be expanded, as its a common source of frustration. There are multiple reasons why it occurs and therefore even more ways to handle it. 
   -- Systemize the section and handle each source of blur with any means available. Still: keep it short and practical (for each item)
   -- the "three spacial dimensions" might need illustration. Design again a new SVG, that shows the spacial dimensions and movements accordingly. 
     -> start with describing how that should look like
     -> keep it in line with the art style elsewhere in this project, so things are consistent
     -> then create the script
     -> it should be a line chart or blue-print like illustration, that basically just shows the dimensions up/down, left/right, back/forth as well as the movements moving, turning and tilting in any direction (hope I didn't forget anything). 
     -> Keep redundant information in a visually less aggressive/dominant look
     -> refrain from any writing in the illustration, so it can be used in multiple languages without translation
   -- the counter measures against motion blur have been listed by me, but neither is the list complete nor have all items been described. You will need to change that.
     -> for most entries I've given some specific thoughts further down the text. Which is to say, that those notes are not the exclusive measures to be taken or thoughts on the matter. See them in context to the rest of the text as well as not negating the other change-comments here
     -> the sub-section on "Image stabilization" probably deserves some more words, especially which hardware/software features it and how to configure it. Especially on/off and the most obvious/common errors should be explained. This - again - needs to be specific enough, so people find their way; but also generic enough, so it fits all/most/my devices
-->
Finally, time is a factor that allows more or less light to pass through the lens (see above) onto the sensor (see above). 
More time means more light but also a risk of losing touch of a motive that may change in the meantime. 
That can both happen due to movement of subjects or jitter of camera. 
The later can be helped with stabilization (see below).

In general cameras measure time in fractions of one second ($s/x$), so for example $1/250 = 0.004\sec$. 
Longer exposures are measured in seconds (abbreviated $s$, $\sec$ or most commonly as double prime i.e. "$1.5^{\prime\prime}$") or minutes (abbreviated $s$, $\sec$ or most commonly as single prime "$1.5^{\prime}$").

> [!TIP]
> When unsure which prime is which, remember they get smaller when writing times `1' 30"` means 1 minute 30 seconds.

Less time, makes more crisp images but may lack light (darkening the final image). 
Quick shutter speeds will allow you to see light travel through your image i.e. when using a flash light.
On the other way around, with long exposure times even small lights accumulate and amplify to a ghostly flare effect. 

#### Handling Motion Blur
The following techniques will stabilize your image when shooting with slower shutter speeds (and therefore higher risk of motion blur). 
However, not all situations or camera setups allow for all options. 
Sometimes raising shutter speeds is the only remaining option, if motion blur is to be avoided.

> [!TIP] <!-- Change: Important! needs to be understood even without a masters in science -->
> **Rule-of-Thumb**: the minimal shutter speed can be calculated as $\frac{1}{focal\ length\ *\ crop\ factor}$ so with a 150mm lens on an MFT camera it's $\frac{1}{150mm * 2x} = 1/300$ or faster.

Basically any movement can happen in all three spacial dimensions (up/down, left/right, forward/backwards) as well as in rolling/tilting motions (to the sideways/vertically/horizontally). 
Image stabilization attempts to stabilize either movement when it happens in quick succession (e.g. a jittering hand). 
As shifting the camera in filming can also be an artistic choice - that may require dampening but not full negation - time is an important aspect to keep in mind. 

- **Shooting still technique**: Living organisms (humans) are never totally still. 
We get a better "stillness", when grounding ourselves and control our breathing and heart rate when shooting (you may employ some sharp shooter techniques here). 

> **"Joe McNally" Shoulder Grip**: [Da Grip](https://joemcnally.com/2008/03/10/da-grip/) push the camera with both hands into your shoulder (best for bulkier models) and look over your shoulder through the viewfinder. 

> **Marksman’s "Natural Respiratory Pause"**
<!-- Change: guess that's keeping your breath when shooting. Please look it up, before you write it down. -->

> **Tension-Based Stabilization (The Strap Hack)**
<!-- Change: in this case, the shooter fixes the rig before shooting and keeps it under tension to avoid movement. Please look it up, before you write it down. -->

> **Advanced Body Postures**
<!-- Change: no idea where this is coming from, but I guess these are a collection of body postures, designed to be less effected by jittering hands, pulse or breath affecting the shoot. Please look it up. -->

> **The "Burst Mode" Trick**
<!-- Change: That one is on me: when shooting in burst mode, several pictures are made in fast succession. That means the shutter speed is higher *and* several pictures give choice/chance to get one good jitter-free shot. -->

> **Environmental Bracing**
<!-- Change: no idea where this is coming from. Please look it up. -->

> **timer trick**
<!-- Change: Setup a timer, so the finger on the trigger doesn't jitter the frame. -->

- **Image stabilization**: Often build as hardware into lenses as *Optical Image Stabilization (OIS)* or dealt with via software (e.g. in smart phones). 
Dampens shake along one or more axis and may be configurable in direction as well as dampening factor.

> [!TIP] <!-- Change: Important! as this is the hardware in the inventory -->
> Olympus/OM Systems is probably the last manufacturer offering *In-Body Image Stabilization (IBIS)*, which is arguably the best in the industry.
This allow photography even with low grade lenses to be stabilized at world class level.

<!-- Change: Tripods are the most obvious choice, but there is other stuff doing the same "rigging" as shown in my inventory (see "inventory_other_20261208.yaml"). Or sometimes some sand-filled sock on an elevated platform is just as good (as snipers would use). -->
- **Tripod**: Resting the camera during longer exposure is very much advised. Ideally this is done by a classic tripod. 
In rough situations it is advised to fix their position (e.g. a weight at the base or with rope and tent stakes). 
There is a wide variety of tripods, mono-pods and similar gear.

> [!TIP]
> Carrying a tripod wherever you go is a nuisance and hinders you from spontaneous snap shots.
> So if you don't have any such gear on you, just resting the camera somewhere and securing it from movement (e.g. with a weight on top) will do just as fine.
> It's less convenient and professional, but it gets the job done.

- **Gimbal**: Often used in filming, a gimbal is an aperture that compensates movement along axes creating extremely stable imagery. 
However, they are usually bulky and less useful for photography.

### White 
<!-- 
Change: 
 - I know, white balancing when taking the shot is better than retro-actively white balancing in post-production. 
 - I also know this in-shot usage of the white balancing can produce quite strange (artistic) effects, also in combination with post-production

haven't used that one yet -> good source [Understanding and Using Color Temperature in Photography](https://progradedigital.com/understanding-and-using-color-temperature-in-photography/)

 - in addition, light doesn't only come in quantities (much light -> little light -> darkness) but also in qualities (like degrees of °K) which does stuff with the image colors and tone. Of that I have little ideas and rely on auto-mode. 
   -- this documentation should go further and well founded into that topic.
 - light - when not available as day-light - can also be introduced artificially. 
   -- I am aware that one can use mirrors/white sheets to bounce light, or use direkt beams from lightsources versus sending those lights through a milky or partially shaded box. There are tons of options, and I've never touched any of those
   -- also lighting from different angles makes a difference, like from behind, the side or the front... examples...
     -> a studio light that makes a news readers perfectly evenly lit
     -> a dramatic scene with the sunrise opposite of the camera shades every object infront the camera into black
     -> overcast weather light, used for open sky portraits
 - where there is light, there is also shadow. Picking a good lighting can make dramatic or overemphasised shadows, as well as boring scenes if they are missing.

-->
...

#### Lighting
The strongest and most natural light is **sun light**. 
Of course sometimes strong is not what a picture needs. 
And sometimes the sun light is not available (indoors or at night).
Furthermore, often sun light is also too strong or direct, as with strong light, one also get's very dark shadows.

For most photography - depending on what is to be shot and what effect should be achieved - a mildly strong but diffuse light is advised. 
The ideal is a scene that is well lit in all spots, with shadows that are not too dark.
Outdoors, this is can be observed best at overcast weather or during golden hour (around sundown or sunrise).

Indoor, this can be quite tricky.
Letting in sun light through windows, can create uneven lighting but also picturesque scenes.
Artificial light, is hardly ever as strong (and can even be perceived as painfull to subjects when created). 

## Exposure
<!-- 
Change: This is the bread, butter and salt of the topic! VERY IMPORTANT!
 - here the Exposure is explained
 - it depends on ...
   -- understanding how light works
   -- understanding ISO, ShutterSpeed, Aperture
 - Exposure opens the gate towards operational modes (A, P, M, S, ...)
   -- here is a good opportunity to place the SVG "CamDial.svg" to explain how to use exposure
     -> check whether the dial is accurate to the general function as well as unspecific enough to fit any camera brand
     -> ensure that it fits its purpose by evaluating its looks as well as its code
     -> align - if necessary - the look of the dial to the general aesthetics/art style/branding of this project/repository
   -- this is therefore also good spot to explain, how manual exposure (dialing in ISO, Aperture as well as Shutter Speed yourself) as well as partial automation (setting one option, then allowing the device to do the rest) and full automation (relying solely on the  - whoever wrote it) each work, where the difference and challenges are; where to start and what to use when. 

Todos:
* exposure triangle
  * over/under exposure
  * metering
  * histogram
 -->

To compensate, one can choose to go back to aperture/f-stop or sensor sensitivity (ISO). 
All three are complementary. 
There are ideals how an image should be lit, and it takes quite some practice to do it well in all circumstances.
However, the choice how to configure each aspect, is less technical but certainly an artistic choice. 
There is no right or wrong! 

If you want to test the exposure triangle as well as other settings try [photoskop.com](https://photoskop.com/).

<!-- Open Todo's 
# Missing Themes
* Composition 
  * Rule of thirds
  * Leading lines
  * Framing
  * Subject separation
* Camera settings
  * dial wheel
  * modes
    * M
    * A
    * S
    * P / Auto
    * Video & Other
  * Touch screen
  * Visor (option & with eye sight compensation)
* Post Processing
  * Basics
    * Colors
      * Simplified example: Binary -> R G B -> Compression
    * File Formats (Compressions)
      * Vector
      * Raster
      * RAW
  * Software
    * RAW processing (rawtherapee, darktable)
    * Image editing (GIMP)
    * publishing
      * writing -> articles, books, blogs
      * printing -> flyer, poster
      * online -> social networks, apps 

Change: 
 - list to be checked and texts accordingly to be appended/enhanced/corrected
-->

# Post-Processing
<!-- 
Change: 
 - the post-processing part belongs into a different file and should be merged with the material there
 -->
> [!NOTE]
> there is plenty of software for various purposes out there.
> However, here is not the place to advertise or judge.
> Yet unlike equipment, there is freely available, fit-for-purpose open-source software from the community that does just as well as proprietary software.
> For everything else, please do your own research. 

## The dark room 
Using RAW files should be considered whenever intending image post-processing. 
While high-quality JPEGs or PNGs "bake in" settings like white balance and contrast through lossy or processed compression, RAW preserves the original 12- to 14-bit sensor data. 
This provides the dynamic range necessary to recover blown-out highlights or deep shadows and allows for seamless white balance adjustments-corrections that would cause significant banding and data loss in a pre-processed 8-bit format, regardless of file size.

Opting for RAW however, introduces significant operational overhead. 
Expect file sizes to increase by 3x to 6x, necessitating high-capacity storage and potentially throttling burst-shooting performance due to camera buffer bottlenecks. 
Since RAW is a collection of sensor data rather than a standardized image, it requires specialized "digital darkroom" software to interpret proprietary formats (e.g., .CR3, .NEF, .ARW) and manage non-destructive edits via "sidecar" metadata files. 
Furthermore, because RAW bypasses in-camera processing, images appear flat and undersaturated by default, requiring a manual development and export phase before they are viable for viewing, printing, or sharing.

Therefore, working with RAW files comes with a steep learning curve and requires more effort in post-production and hardware.
However, they also allow for more control and better results when done right.

For this purpose **[darktable](https://www.darktable.org/)** & **[RawTherapee](https://rawtherapee.com/)** are two open-source RAW image processors. 
One can use them for free to open, edit and export RAW files. 

# FAQ
<!-- 
Change: to be extended! 
 - very useful for starters who don't oversee the full body of text yet. 
 - maybe outsources to a dedicated / central file to redirect into the specific files/chapters
-->
## Blurry photos
In general there are two reasons for blur:
1. Out of focus blur (see Focus): Ensure you are focusing on it correctly. If that is too hard, try another positioning between you and your subject (more distance makes it raises the depth of field) and/or raise the f-stop (again raising the depth of field but also darkening the image!).
1. Movement blur (see Time): Happens when things are moving too quickly. This is either your hand shakes too much (try keeping your hand calmer or rest your camera somewhere stable like a tripod) or your subject is moving too fast. If nothing helps, raise your shutter speed (darkening the image!).

## Noisy/Grainy/Speckled photos
Probably a matter of too high ISO (see ISO). Try lowering it. If that darkens your image too much (often it's auto-applied), consider higher f-stop/longer exposure or adding more light to the scene.
