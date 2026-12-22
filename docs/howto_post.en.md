# HowTo: Post-Processing Photos
This introduction to photography post-processing serves as a quick start for beginners. 
It focuses on enhancing on pre-made images for later publication via software.
It's not meant to be a complete guide. 
As there is plenty of software available and a constant evolution going on, this guide can only be a first start.
Examples focus on free and open-source programs; manufacturers and other
providers also offer software.
Please refer to named sources for more information, lookup device usage in their respective manuals or start your own research.

Feedback and error correction always welcome.

## Quick workflow

<!-- Quick workflow written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

Start here after taking your photos. You can skip the optional steps.

1. **[Copy and back up](#transfer-and-backup).** Copy the photos from the
   memory card or device to your computer. Check that the copies open, then
   keep a separate backup before clearing the card. Consult the device manual
   if you need help connecting it.
2. **Choose your photos.** Review and [organise](#image-organisation) the
   images. Pick the ones that tell the story without exposing more than
   necessary.
3. **Develop RAW files, if used.** A [RAW processor](#raw-processors) turns
   the camera's RAW data into an image you can share or edit further. If you
   shot JPEGs instead, you can work with those directly.
4. **Edit, if needed.** Adjust or combine images in a
   [photo editor](#photo-editors). Keep the originals so you can return to
   them. For factual reports, take care not to misrepresent the scene.
5. **Check and publish.** Export a copy suited to the intended website,
   social network or print. Check the image, its caption, permissions and
   credits before sharing; consider whether people or sensitive details are
   identifiable. See [Ethics and Legalities](./ethics_legal.en.md). After
   publishing, check and manage any responses.

The [documentation overview](./index.en.md) links to the other chapters.

## Transfer and backup

<!-- Transfer and backup section written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

### Copy photos to a computer

In analog photography, you remove the film for development. With digital
photography, you copy files instead. You can use a memory-card reader or
connect the camera or phone directly. Connections and menus vary; consult
the device manual if needed.

1. Copy the files into a clearly named folder on the computer. Include both
   RAW and JPEG files if you saved both.
2. Compare the number of files with the source and open several copied images.
   Check RAW files in a program that can read them.
3. Make and check a separate backup before deleting anything from the card or
   device. Safely disconnect the card or device after the transfer.

### Keep recoverable copies

For important photos, keep **three copies**, for example:

1. The working original on your computer.
2. A backup on a separate external drive.
3. Another backup on a separate device at a different location.

Update the backups as the working files change. Regularly test recovery by
restoring a selection to a different folder and opening it. Keep devices and
software updated. Consider keeping a backup disconnected between updates to
reduce the risk of accidental changes or malware affecting every copy.

A sync service can help transfer updates, but **sync is not a backup**:
deletions or unwanted changes may also be synchronised. Keep recoverable
earlier versions or separate backups.

### Protect sensitive material

Incident photos may contain people, addresses or other sensitive details.
Limit access and follow your organisation's rules. Protect backup devices and
consider encryption; keep recovery information safe and accessible to
authorised people.

A remote backup can be a drive stored elsewhere or an approved cloud service.
Cloud access can fail, and uploading gives a provider access to stored data
depending on the service and its encryption. Check your organisation's
approval, provider, storage location and applicable rules before uploading.

## General Overview

Images and the programs that handle them use different kinds of data. These
basics can help you choose the right tool.

<!-- Image data and compression overview revised with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

### RAW, raster and vector images

- **RAW** files hold camera sensor data for development into an image. RAW
  is a family of formats, not one universal file format.
- **Raster** images are grids of tiny picture elements called *pixels*.
  Photographs are usually viewed as raster images; JPEG and PNG are examples
  of raster file formats.
- **Vector** graphics describe shapes and paths. They are useful for
  illustrations and logos that need to scale; SVG is a vector format.

A raster pixel's colour can be described using **red, green and blue (RGB)**
values. RGB is a colour model; a colour space such as sRGB defines a
particular way to interpret those values.

### Data Compression

Compression reduces the amount of data needed to store or transmit an image.
A file format defines how data is stored; compression is a method that a
format may use. Not every image file is compressed.

- **Lossless** compression preserves the data it compresses. PNG normally uses
  lossless compression; it cannot restore detail already lost earlier.
- **Lossy** compression discards some information to reduce size. JPEG
  commonly uses lossy compression. Repeatedly saving a JPEG can reduce
  quality, so keep an original for further edits.

RAW formats may also use lossless or lossy compression, or none at all.
Compression and file type are separate from whether an image uses pixels or
vector shapes.

<details>
<summary>Example: colour values and image size</summary>

In an 8-bit RGB image, each colour component can have a value from 0 to 255.
For example, `RGB(0, 255, 127)` is also written as `#00FF7F`.

An uncompressed 1920 by 1200 image with three 8-bit components per pixel
needs 1920 × 1200 × 3 = 6,912,000 bytes, about 6.6 MiB, for pixel data.
File headers, metadata, extra channels and compression change the file size.
</details>

There are a number of classes of software available for different purposes with overlapping capabilities. 
Main categories: 

* **Image Organisation**:
library tools to get an overview of your pictures; sort, filter and organize them; do minor tweaks. 

* **RAW-processors**:
develop RAW files and export images for sharing or further editing.

* **Image Editors**:
edit raster images; some can also open RAW files, sometimes with additional
software.

* **[Vector graphics editors](#vector-graphics):**
create and edit shapes, icons, diagrams and other scalable illustrations.

* **Publishing Tools and Channels**

After shooting, see the [quick workflow](#quick-workflow) for how these
categories fit together. A file explorer can also be enough to organise images.

## Image Organisation

<!-- Image organisation section revised with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

Organising helps you find the right images and select a manageable set to
edit. Start after you have [copied and backed up](#transfer-and-backup) your
files.

### Group your files

Avoid putting every photo into one folder. Choose a consistent structure that
helps you find images later. For example, group them by year, then date and
occasion, then camera or device:

```text
2026
+-- 2026-03-14 - Training
    +-- Camera-1
```

Adapt the structure to your needs and avoid sensitive details in folder names.
Keep related RAW and JPEG files together. If your editing software creates
extra files alongside a photo, keep those with it too.

<!-- TODO: Revisit MediaSorter as a possible sorting aid when it is ready. -->

### Find your images

A file explorer may be enough for a small collection. For a larger one, an
image library can help you browse thumbnails, rate photos or search by date,
camera and tags. Some also offer basic editing or publishing tools.

Libraries differ in where they store tags and edits. Before moving files or
changing computers, check the program's instructions and include its catalogue
and any related files in your backups.

### Work together

A team can use an approved shared folder or a library that supports
collaboration. For example, one person can add photos while another selects
images for a report.

- Agree on folder names, who edits which files and where finished versions go.
- Give access only to authorised people; distinguish viewing from editing.
- Check whether the library supports simultaneous use. Do not assume a
  catalogue can safely be shared or synced between computers.
- Keep separate [backups](#keep-recoverable-copies), and check the
  [precautions for sensitive material](#protect-sensitive-material) before
  sharing files or using cloud services.

### Choose images to work on

1. Browse the photos and mark the ones that tell the story clearly.
2. Compare similar shots. Check the subject, focus and unwanted distractions.
3. Review the background for people or sensitive details that should not be
   shared. See [Ethics and Legalities](./ethics_legal.en.md) for considerations.
4. Choose a small set for editing. A rating, tag or separate selection can
   help you find it again.

Selection does not mean you have to delete the other files. Check apparent
duplicates carefully before deleting anything, and keep your originals and
[backups](#keep-recoverable-copies).

## RAW processors

<!-- RAW processing section revised with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

A RAW file holds camera sensor data that needs to be interpreted to make an
image. Processing it is often called *developing*, by analogy with turning
film negatives into photographs. The processes are not identical.

> [!NOTE]
> RAW formats depend on the manufacturer and camera or device model.
> Extensions include `.orf`, `.dng` and `.raw`; some formats are shared
> across devices. A program that supports an extension may still need an
> update to support a particular model. Check its compatibility information.

See [RAW, raster and vector images](#raw-raster-and-vector-images) and
[data compression](#data-compression) for how these concepts differ.

### RAW, JPEG or both?

A camera-made JPEG is already processed and can be ready to share quickly.
RAW usually gives more flexibility to adjust brightness and white balance,
but takes more time, storage and suitable software. It does not guarantee a
better photo: details lost during capture cannot always be recovered.

If your device supports it, you can save RAW, JPEG or both. Check the setting
before shooting and allow space on the memory card. JPEG alone can be a
practical choice when speed matters; RAW can be useful when you want more
control later.

### Choose a RAW developer or photo editor

The two types of program overlap: both may offer cropping, colour adjustments
and local changes. Features vary between programs, and some photo editors can
open RAW files with additional software.

- Start with a **RAW developer**, such as [RawTherapee](#rawtherapee) or
  [darktable](#darktable), when you want to interpret camera data and adjust
  the photo's appearance. Some can also make local adjustments or apply
  settings to groups of photos.
- Use a **photo editor**, such as [GIMP](https://www.gimp.org/), when you
  want to work with layers, text, detailed retouching or a composition. It can
  also make many of the same colour and crop adjustments.

You can use either type where it meets your needs, or develop a RAW file
first and continue in an editor. See [photo editing](#photo-editors) for
layers, masks and other editing tools.

### Develop a photo

Choose a RAW processor that supports your camera's files. Camera manufacturers
may provide their own software; general-purpose and professional alternatives
also exist, including the open-source examples below.

Many processors record adjustments separately from the original, in a
catalogue or companion file. Check how your program saves them and include
them in your backups.

1. Open a selected RAW file. The program creates a preview and may apply
   starting adjustments.
2. Adjust the image as needed, for example brightness, white balance, contrast
   or crop. Compare the result with your starting point.
3. Export a copy for its purpose. JPEG is a common choice for sharing. For
   further work in a [photo editor](#photo-editors), a high-bit-depth format
   such as TIFF may preserve more editing information if both programs
   support it.
4. Keep the RAW file, its saved adjustments and the exported copy as needed.
   The export does not replace the original or its backup.

The following tools are common starting points. Their names and availability
vary; use the **Look for** terms in your program's help or tutorials.

### Check brightness and contrast

A **histogram** is a graph of the image's tonal values, from dark on the left
to bright on the right. Some programs can warn about **clipping**, where
highlights or shadows have lost detail. The graph and warnings reflect the
preview; they are guides, not a guarantee of recoverable detail.

Try adjusting exposure, highlights, shadows and contrast in small steps.
Compare the result with the original preview. Brightening deep shadows can
also make noise more visible.

**Look for:** histogram, clipping warning, exposure, highlights, shadows.

### Correct colour

**White balance** changes how warm or cool the colours appear. Try an
automatic setting, a lighting preset or, where available, a neutral-colour
picker. Compare the result with the scene and adjust carefully; mixed light
may not have one perfect setting.

Saturation and colour controls can change the mood, but strong adjustments
can make colours look unnatural. For factual reports, avoid giving a
misleading impression of the scene.

**Look for:** white balance, temperature, tint, saturation.

### Crop, straighten and correct the lens

Use **crop** and **straighten** to choose the frame and correct a tilted
horizon. Check what is lost at the edges: cropping can remove important
context.

Some programs offer **lens corrections** for distortion or colour fringes.
Check that the detected camera and lens match your equipment, or choose a
profile if available. Compare the result; a profile may not exist for every
combination.

**Look for:** crop, straighten, lens profile, distortion correction.

### Reduce noise and sharpen

Noise reduction can smooth grainy-looking areas but may also remove fine
detail. Sharpening can make edges clearer but can exaggerate noise or create
visible outlines. View the image at full size and make small changes rather
than maximising either control.

**Look for:** noise reduction, luminance noise, colour noise, sharpening.

### Adjust part of an image

Some RAW developers let you limit an adjustment to an area using a brush,
gradient or mask. For example, gently brighten a shadowed part of a practice
photo and compare it with the original. Check the edges of the affected area.

An adjustment mask limits an effect; a
[layer mask](#layers-and-masks) in a photo editor controls a layer's
visibility. Neither by itself removes sensitive information. Some programs
can also copy settings between similar photos, but check each result:
different lighting may need different adjustments.

**Look for:** local adjustments, brush, gradient, mask, copy settings.

The tutorials below are examples, not recommendations; they have not been
independently reviewed here.

### RawTherapee

RawTherapee is a free, open-source RAW developer. It offers detailed colour,
exposure and image-quality controls, and saves development settings separately
from the RAW file. Back up the associated `.pp3` sidecar files as well as the
photos. Its many controls take time to learn; for a complex composition with
text and layers, a photo editor may be more convenient.

**Start:** Download it from the [official site](https://rawtherapee.com/).
In its File Browser, open the folder containing your photos and open one in
the Editor. Try white balance, exposure and crop, then save an exported copy.
The [RawPedia getting-started guide](https://rawpedia.pixls.us/getting_started/)
explains the steps and settings.

*Official links added by AI; awaiting human review.*

##### Collection of tutorials on YouTube
* [RawTherapee in JUST 12 Minutes! | Complete Tutorial](https://www.youtube.com/watch?v=QOzPg1HwmkE) by [Jason Polak Photography](https://www.youtube.com/@JasonPolakPhotography)

### Darktable

darktable is a free, open-source RAW developer with a photo library. Its
lighttable helps organise and select images; its darkroom provides
non-destructive editing. Its many modules and workflow concepts take practice.
Back up the library database and associated `.xmp` sidecar files along with the
photos; a photo editor may be more convenient for text and complex compositions.

**Start:** Use the [official installation page](https://www.darktable.org/install/).
In the lighttable, import a photo and open it in the darkroom. Try an exposure
or colour adjustment, then export a copy. The
[official workflow guide](https://docs.darktable.org/usermanual/stable/en/overview/workflow/)
covers import, editing and export.

*Official links added by AI; awaiting human review.*

##### Collection of tutorials on YouTube
* [10 Step Darktable Workflow (Start to Finish)](https://youtu.be/0RLv8NeJc2Q?si=_BULpqL3hlTvu5HU) by [Tony Photo Pilot](https://www.youtube.com/@TonyPhotoPilot) (incl. Free Darktable Workflow Guide)
* [Darktable Beginner Workflow (2026 Update)](https://www.youtube.com/watch?v=EN2JnWCPiBA) by [Kyle Axley](https://www.youtube.com/@KyleAxley)
* Playlist: [Darktable Tutorial](https://www.youtube.com/watch?v=NMcA6MIhg0Q&list=PLqazFFzUAPc6ZUGNzA0cHEm0M06SsMYx7) by [TJ FREE](https://www.youtube.com/@TJFREE)
* [Darktable für Einsteiger: Bildbearbeitung & Verwaltung kostenlos!](https://www.youtube.com/watch?v=eprxpq2xZIQ) by [Schulung Für Dich](https://www.youtube.com/@schulungfurdich)
* "The Darktable Sceptic's Guide to Darktable" by [Andy Hutchinson](https://www.youtube.com/@Andyhutchinson)
  * [Part One: Module Madness](https://www.youtube.com/watch?v=eEKkv-PT00Q)
  * [Part 2 - The Bombshell is Revealed](https://www.youtube.com/watch?v=8bqTXEYC_7o)
  * [Part 3 - Beginner's Workflow](https://www.youtube.com/watch?v=h88DTIntCIc)
  * ...

## Photo Editors

<!-- Photo editing basics written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

Photo editors share features with RAW processors and can edit raster images.
Some also open RAW files, sometimes with additional software. They can be used
to change specific elements or combine parts of several pictures. The
[aesthetics guide](./howto_aesthetics.en.md) explores how such choices affect
an image.

### Choose the kind of edit

- **Adjust the image:** crop, straighten or change brightness and colour.
- **Edit details:** retouch a blemish, obscure a face or remove a distracting
  object.
- **Create a composition:** add text, paint, apply filters or combine
  pictures. Collages can also be made by hand with scissors, paint and glue.

For a report of a real event, changes should not give a misleading impression.
A fictional training or advertising image may invite more creative changes;
make its purpose clear to the audience. See
[Ethics and Legalities](./ethics_legal.en.md) for further considerations.

The steps below use common tool names. Names and availability vary between
programs; use the **Look for** terms in your editor's help or in tutorials.

### Layers and masks

Think of **layers** as sheets stacked over a photograph. A layer can hold
text, another picture or paint. Layers above can cover those below; transparent
parts let the lower layers show through. Change their order to change what
appears in front.

A **layer mask** controls which parts of *one layer* are visible. Try this
with a practice image and a second picture:

1. Open the image, add the second picture as a new layer above it, and find
   the layers panel. Select the upper layer.
2. Add a layer mask that initially reveals the whole layer. Select the mask
   thumbnail, not the picture thumbnail.
3. In many editors, painting black on the mask hides that part of the upper
   layer and reveals the layer below. Painting white reveals it again; grey
   gives partial visibility. Check your editor's mask settings if this differs.
4. Toggle the layer's visibility to compare. Save the editable project if
   you want to change the layers or mask later.

If painting changes the picture instead of the mask, check which thumbnail is
selected. A mask hides content in the project; it does not delete it or by
itself anonymise it.

**Look for:** layers panel, layer order, layer mask, brush, layer visibility.

### Adjust the image

Start with a copy or editable project. Use **crop** to choose the edges of
the image and **straighten** or **rotate** to correct a tilted horizon.
Cropping removes context as well as distractions: check what the result
communicates.

For brightness and colour, look for **exposure**, **brightness**, **contrast**
or **white balance** controls. Change one setting at a time and compare with
the original. These controls can improve an image, but cannot always recover
detail lost when it was taken.

**Look for:** crop, straighten, exposure, contrast, white balance.

### Edit details

A **selection** marks an area where an action should apply. Try a rectangle
or freehand selection around the area, apply a small adjustment, then
**deselect** it. If a tool seems to affect only part of the image, check
whether an old selection is still active.

For retouching, a **clone** tool copies pixels from a chosen source area;
a **healing** tool usually blends copied detail with its surroundings. On a
practice copy, choose a nearby source as your editor instructs, work in small
strokes and inspect the edges. Removing an object from a factual report can
change its meaning.

**Look for:** selection, deselect, clone tool, healing brush.

### Combine pictures and text

To make a training poster, place a photo and text on separate layers. Move,
resize and reorder them until the message is clear. A mask can help blend
another picture into the composition; check that you have permission to use
each element and credit it where needed.

**Look for:** import as layer, text tool, move, scale, layer mask.

### Keep your options open

1. Keep the original and work on a copy or in an editing project.
2. Where available, use **layers** to organise parts of an image separately.
   A **mask** can hide part of a layer without deleting the hidden content.
3. Save the editable project in a format supported by your editor. It can
   retain layers and other editing information for later work.
4. Export a separate copy for sharing. Exported images may not retain
   editable layers; check the result and keep the original and project.

See [data compression](#data-compression) for why repeatedly saving a JPEG
can reduce quality.

### Check privacy before sharing

Faces and number plates are not the only identifying details. Backgrounds,
captions or file metadata may also reveal sensitive information. Use your
organisation's approved methods to obscure or remove details, then inspect
the exported image and its metadata. Automated tools, including AI-assisted
ones, can miss things. Obscuring one detail does not guarantee anonymity.

Keep the original and editing project secure: hidden layers or unedited copies
can still contain the information. See
[precautions for sensitive material](#protect-sensitive-material) and
[Ethics and Legalities](./ethics_legal.en.md) for ethical and legal
considerations.

### GIMP

GIMP is a free, open-source raster image editor for retouching, text and
compositions with layers and masks. It is not primarily a photo-library or RAW
development tool; opening a camera RAW file may require a separate developer.
Its range of tools can take time to learn.

**Start:** Download it from the [official site](https://www.gimp.org/downloads/).
Open a JPEG or another supported image, try a crop or add a text layer, and
save an editable GIMP project (`.xcf`). Use **Export As** with a different
filename to create a separate JPEG or PNG copy. The
[GIMP community tutorials](https://www.gimp.org/tutorials/)
include beginner and layer-mask exercises; instructions may differ between
versions.

*Official links added by AI; awaiting human review.*

### Other options

Other examples include Krita (open source) and the commercial products Adobe
Lightroom Classic and Adobe Photoshop. They are mentioned for orientation,
not as recommendations; no user evaluation of these examples is recorded
here.

## Vector graphics

<!-- Vector graphics section written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

A vector graphic describes objects such as shapes and lines instead of a grid
of coloured pixels. A **path** describes a line or outline; its **nodes**
are points used to control its shape. An object can have a **fill** inside
and a **stroke** around its edge. Objects can be moved, resized, grouped and
stacked in front of one another.

### When to use vectors

Use vectors for a diagram, icon or logo that must work at different sizes:
the shapes can be redrawn sharply for a small website icon or a large poster.
A photo contains detailed pixel information and is usually better kept as a
raster image. You can combine a photo with vector text or shapes in a design;
making the design larger does not add detail to the photo. Some SVGs also
contain raster images or effects that may not scale like simple paths.

### Try a simple graphic

In a vector editor, make a small training-poster symbol:

1. Draw a rectangle and a circle. Select each object and change its fill
   and stroke. Move and resize them independently.
2. Change their stacking order so the circle is in front. Try adding text
   or grouping objects so they move together. To explore nodes, convert a
   copy of a shape to a path if needed, select the node tool and drag a node.
3. Save an editable SVG project. If the destination needs a raster image,
   export a PNG copy at the required dimensions and check the result.

**Look for:** select, shapes, fill and stroke, objects, group, raise/lower,
nodes, save and export. Tool names vary.

### SVG: a graphic described in text

**SVG** means *Scalable Vector Graphics*. An SVG file contains text describing
the image; a browser or graphics editor interprets it to draw the result.
You can draw visually in an editor, edit the text, or have a program generate
it. You do not need to write code to use vectors.

<img src="./CamDial.svg" width="160" alt="Illustration of a camera mode dial">

The project's [camera dial](./CamDial.svg) was created in Inkscape by Konrad
Keck; its header refers to the [project licence](../LICENSE). The project's
[exposure triangle](../tools/prints/inventory/images/exposure_triangle.svg)
is an SVG generated by a
[Python script](../tools/prints/inventory/scripts/generate_exposure_assets.py).
Its source contains this path:

```svg
<path d="M310,87 L115,425 L505,425 Z" stroke-width="3.5"/>
```

The coordinates describe the triangle's corners; `M` moves to the first
point, `L` draws lines and `Z` closes the outline. Changing the description
changes what is drawn. Open the SVG in a text editor to find the line. For
generated project artwork, edit the generator instead of the generated SVG:
regeneration would overwrite direct changes.

### Inkscape and other editors

[Inkscape](https://inkscape.org/) is a free, open-source vector editor. It
is useful for creating diagrams, logos and text-based artwork; a raster
photo editor remains useful for detailed photographic retouching.

**Start:** Download Inkscape from its website and try the exercise above.
The [official tutorials](https://inkscape.org/learn/tutorials/) include
interactive Basic and Shapes lessons under **Help > Tutorials**. For the SVG
text format, see [MDN's SVG introduction](https://developer.mozilla.org/en-US/docs/Web/SVG/Tutorials/SVG_from_scratch/Introduction).

Other examples are LibreOffice Draw (open source) and Adobe Illustrator
(commercial). They are mentioned for orientation, not as recommendations;
no user evaluation of these examples is recorded here.

*External links added by AI; awaiting human review.*