# HowTo: Post-Processing Photos

> [!NOTE]
> **Work in progress.** This English chapter is an evolving working draft; some sections, sources and examples remain under review. The German version is being prepared and may progress at a different pace.
> [German version (in progress)](./howto_post.de.md).

This guide follows digital photos from transfer and backup through editing and
preparing them for print or online publication. It is an introduction, not a
complete manual. The examples include open-source and proprietary tools;
instructions for particular programs are examples, not endorsements. For
device-specific controls or connections, consult the device manual. Feedback
and corrections are welcome.

## Choose a route

- **I want to follow the whole process:** start with the
  [quick workflow](#quick-workflow).
- **I need to copy, back up or select photos:** see
  [transfer and backup](#transfer-and-backup) and
  [image organisation](#image-organisation).
- **I need to plan storage space:** see
  [estimate storage needs](#estimate-storage-needs).
- **I need to share work with my team:** see
  [work together](#work-together) and
  [share files using cloud storage](#share-files-using-cloud-storage).
- **I have RAW files to develop:** start with
  [RAW processors](#raw-processors); use a
  [photo editor](#photo-editors) for layers, text or detailed retouching.
- **I have a JPEG to edit or export:** go to
  [photo editors](#photo-editors); for file types, see
  [choose an image export](#choose-an-image-export).
- **I am considering an AI-assisted edit:** see
  [using AI-assisted editing](#using-ai-assisted-editing).
- **I am choosing software for a task or team:** compare
  [software and licences](#choosing-software-and-licences) and
  [publishing applications](#choose-a-publishing-application).
- **I am preparing something to print or share online:** see
  [preparing a publication](#prepare-a-publication), then choose
  [print](#print-publications) or
  [online](#online-publications).
- **I need to check privacy before sharing:** see
  [check privacy before sharing](#check-privacy-before-sharing) and
  [Ethics and Legalities](./ethics_legal.en.md).
- **I am looking up image and colour basics:** go directly to
  [RAW, raster and vector images](#raw-raster-and-vector-images),
  [pixels, print size and resolution](#pixels-print-size-and-resolution),
  [colour management](#colour-models-and-colour-management) or
  [data compression](#data-compression).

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
5. **[Check and publish](#prepare-a-publication).** Export a copy suited to
   the intended website, social network or print. Check the image, its caption,
   permissions and credits before sharing; consider whether people or
   sensitive details are identifiable. See
   [Ethics and Legalities](./ethics_legal.en.md). After publishing, check and
   manage any responses.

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

### Estimate storage needs

Before choosing a drive or service, estimate how much you will save, for how
long, and how many working copies and backups you need. **Start with your own
files:** check their sizes, multiply by how many you expect to keep, and allow
extra space for edits, exports, versions and future growth. Plan the capacity
of each backup location separately.

The tables below are examples for quick calculation, not promises about actual
files. Here **1 kB = 1,000 bytes**, **1 MB = 1,000 kB**, and
**1 GB = 1,000 MB**. Devices may display binary units such as MiB or GiB, so
their numbers can differ (1 MiB = 1,048,576 bytes). One byte contains eight
bits: **MB** means megabytes, while **kbit/s** and **Mbit/s** mean thousands
and millions of bits per second, respectively.

#### Text and graphics

| Example | Approximate size | What is counted |
| --- | ---: | --- |
| One plain ASCII character | 1 byte | Text only; other characters may need more bytes. |
| One page of 1,800 ASCII characters | 1.8 kB | About 2 kB; no formatting or images. |
| 1,000 such pages | 1.8 MB | Plain text only. |
| One SVG illustration | Example: 50 kB | SVG describes shapes and text; complexity and embedded images change its size. |

ASCII is a basic character set; text using other characters can take more
space. **SVG** (Scalable Vector Graphics) describes shapes rather than a fixed
grid of pixels. Documents and PDFs with fonts, formatting or photos can be
much larger than plain text.

#### Photos

| Example | Approximate size | What is counted |
| --- | ---: | --- |
| One RGB pixel | 3 bytes | Uncompressed, 8 bits each for red, green and blue. |
| 1080 × 720 pixels | 2.33 MB | 777,600 pixels × 3 bytes; uncompressed 8-bit RGB. |
| 6000 × 4000 pixels | 72 MB | 24 million pixels × 3 bytes; uncompressed 8-bit RGB. |
| One JPEG photo | Example: 6 MB | A compressed image; actual size varies with the picture and settings. |
| One RAW photo | Example: 25 MB | A camera data file, for example `.orf`; actual size varies by device and settings. |

The uncompressed examples count pixel data, not a JPEG or RAW file.
Compression, bit depth, metadata and additional channels change file sizes.
If you keep both RAW and JPEG, count both, plus editing projects and exports.
For example, 100 pairs at the example sizes above need about **3.1 GB** for
one set; three complete copies need about **9.3 GB** in total across their
separate locations, before allowing for growth and versions.

#### Audio

| Example | Approximate size | What is counted |
| --- | ---: | --- |
| 1 minute of MP3 at 128 kbit/s | 0.96 MB | About 1 MB, using a constant audio bit rate. |
| 1 hour of MP3 at 128 kbit/s | 57.6 MB | Same bit rate throughout. |
| 1 hour of stereo WAV, 44.1 kHz / 16-bit | 635 MB | Uncompressed audio data. |
| 1 hour of FLAC from the same audio | Example: 318 MB | If compression halves the audio data; the saving varies. |
| 1 hour of stereo WAV, 96 kHz / 24-bit | 2.07 GB | Uncompressed higher-resolution audio data. |

**MP3** is an audio format that uses lossy compression. **WAV** is an audio
container, a file format that holds audio; the examples above contain
uncompressed pulse-code modulation (PCM) audio. The sample rate in kHz counts
thousands of measurements per second per channel; bit depth describes the
bits used for each measurement. Stereo has two channels. **FLAC** (Free
Lossless Audio Codec) is a lossless compressed audio format: its size depends
on the recording and compression, so measure an example rather than assuming
a fixed saving. Lossless compression preserves the decoded audio data.

#### Video

| Example | Approximate size | What is counted |
| --- | ---: | --- |
| 1 hour of 1080p HD video at 2 Mbit/s | 0.9 GB | Video stream only; about 1 GB. |
| 1 hour of 4K UHD video at 25 Mbit/s | 11.25 GB | Video stream only. |
| 1 hour of 8K UHD video at 80 Mbit/s | 36 GB | Video stream only. |
| 2 hours of 8K UHD video at 250 Mbit/s | 225 GB | Video stream only. |

The dimensions here are 1920 × 1080 pixels for 1080p HD (high definition),
3840 × 2160 for 4K UHD (ultra-high definition) and 7680 × 4320 for 8K UHD;
other definitions also exist. These labels do not determine file size. The
bit rates above are chosen examples, **not quality recommendations or format
limits**. Actual rates can be much higher or lower; frame rate, image content,
codec and settings matter. For a rough estimate at a constant bit rate,
multiply Mbit/s by seconds and divide by eight to get MB. Add audio, container
overhead and space for editing copies. Variable bit rate files cannot be
predicted exactly this way.

**MP4** and **MOV** are containers that can hold video and audio streams;
**H.264** and **H.265/HEVC** are examples of video codecs that compress and
decode video. The container name or a resolution such as 8K alone does not
tell you the bit rate or the storage needed. Check your recording settings and
measure a sample from your actual workflow.

## General Overview

Images and the programs that handle them use different kinds of data. These
basics can help you choose the right tool. To go straight to the options, see
[choose software by task](#choose-software-by-task).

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
particular way to interpret those values. See
[colour models and colour management](#colour-models-and-colour-management).

### Pixels, print size and resolution

A photo's **pixel dimensions** describe its width and height in pixels,
for example 2400 × 3000 pixels. They do not by themselves say how many
centimetres or metres wide the photo will be when printed. To relate pixels
to a physical size, you also need a resolution or a chosen print size.

**Pixels per inch (PPI)** describes how densely image pixels are placed
across a printed length. One inch is 2.54 centimetres. For example, without
changing the 2400 × 3000 pixel image:

| Print resolution | Printed image size | Calculation |
| --- | --- | --- |
| 300 PPI | 8 × 10 inches (20.32 × 25.4 cm) | 2400 ÷ 300 = 8; 3000 ÷ 300 = 10 |
| 150 PPI | 16 × 20 inches (40.64 × 50.8 cm) | 2400 ÷ 150 = 16; 3000 ÷ 150 = 20 |

The same pixels cover a larger area at the lower PPI. These are examples,
not universal quality requirements: viewing distance, image detail and the
printer all matter. Ask the printer or print service what it needs. If a
layout places an image at a particular size, that placed size determines
its effective PPI; scaling it larger reduces the PPI.

To estimate the pixel width needed for a print, divide its width in
centimetres by 2.54, then multiply by the desired PPI. Do the same for
height. For example, 20.32 cm ÷ 2.54 × 300 = 2400 pixels.

**Dots per inch (DPI)** usually describes the density of a printer's dots,
not the number of image pixels per inch. A printer may use multiple dots to
reproduce an image pixel, so its advertised DPI is not directly interchangeable
with image PPI. People sometimes use “DPI” loosely for image resolution; if
a requirement is unclear, ask which measurement is meant.

Changing the print size or PPI *without resampling* leaves the pixel dimensions
unchanged. **Resampling** changes the pixel count: reducing it discards
pixels, while enlarging it estimates new ones rather than recovering detail.
In GIMP, [Print Size](https://docs.gimp.org/3.0/en/gimp-image-print-size.html)
changes print dimensions without resampling;
[Scale Image](https://docs.gimp.org/3.0/en/gimp-image-scale.html) can change
the pixel count.

On screen, many applications display images using their pixel dimensions
independently of the embedded print-resolution setting. The physical size
you see also depends on the display, zoom and scaling. For online delivery,
check the destination's pixel dimensions and preview rather than relying on
a PPI value alone.

*External links added by AI; awaiting human review.*

### Colour models and colour management

<!-- Colour and output-media sections written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

**Start here:** for an ordinary online image, sRGB is a common starting point.
For printing, ask the provider what colour space and profile it expects:
some services want RGB files, others request a particular CMYK workflow.
Keep the original and check the exported copy.

#### Colour models: RGB, CMYK and beyond

A **colour model** describes colours using a set of components, or
*channels*:

- **RGB** combines red, green and blue light. It is common in digital images
  and displays. Adding light makes the result lighter; full red, green and
  blue together make white.
- **CMYK** uses cyan, magenta, yellow and black. These inks or toners absorb
  parts of the light falling on the paper. It is common in printing; black
  also helps produce dark text and detail. The result depends on the inks
  and paper.
- **Lab** describes lightness and two colour axes. It is useful in some
  colour-management and editing workflows, including conversion between
  devices. Beginners do not need to switch to Lab to edit a photograph.

Neither RGB nor CMYK is universally better. RGB is convenient for screens
and many photo workflows; CMYK can describe the inks used in a print process.
The best choice depends on the destination and its requirements. A RAW file
contains device-dependent sensor data: its developer interprets that data
and produces an image in a chosen output colour space.

#### Values, bit depth and colour spaces

In an **8-bit-per-channel RGB** image, each channel has 256 possible values,
from 0 to 255. For example, `RGB(255, 0, 0)` is full red with no green or
blue. Higher **bit depth** allows more steps per channel: 16-bit integers
allow 65,536. This can make demanding edits less prone to visible banding,
but needs more storage and compatible software. More bits do not by
themselves add captured detail or make a picture look better.

The numbers alone do not fully specify the intended colour. A **colour
space**, such as sRGB or Display P3, defines how values in a model relate to
colours. Different RGB spaces can interpret the same values differently.
Their **gamut** is the range of colours they can represent; a display or
printer has its own reproducible range. A wider space can retain more
colours, but is not automatically better if the destination or software
cannot handle it correctly.

#### Profiles, conversion and proofing

An **ICC profile** describes a colour space or device for colour-managed
software. An embedded profile helps compatible programs interpret the
image. When exporting, follow the destination's instructions about the
profile; if the original profile is unknown, investigate before converting.

**Converting** to another profile changes the values to preserve the
appearance as closely as possible. Colours outside the destination's gamut
must be adjusted. **Assigning** a profile instead changes how existing values
are interpreted and may visibly change the image. Assign the correct profile
when the file has none or has been tagged incorrectly; do not use assignment
as a shortcut for conversion. See the
[GIMP JPEG example](#example-export-a-jpeg-in-gimp-3).

For print, a provider may supply a profile for **soft proofing**: a
colour-managed preview of the intended output. Use the correct profile and
a suitably calibrated display where possible. A screen cannot reproduce
every paper and ink colour or viewing condition. A physical proof under
suitable light is helpful before a large print run, but neither method
guarantees an exact match.

Further reading: [ICC introduction to profiles](https://www.color.org/iccprofile/),
[RawPedia on colour management](https://rawpedia.pixls.us/color_management/),
[bit depth](https://rawpedia.pixls.us/bit_depth/) and
[RGB and Lab](https://rawpedia.pixls.us/rgb_and_lab/), and
the GIMP 3 manual on
[profile conversion](https://docs.gimp.org/3.0/en/gimp-image-color-profile-convert.html)
and [soft proofing](https://docs.gimp.org/3.0/en/gimp-image-soft-proof-profile-assign.html).
For differences between output media, see
[why screens and prints look different](#why-screens-and-prints-look-different).

*External links added by AI; awaiting human review.*

### Why screens and prints look different

The same photo can look different on a phone, an e-reader and a printed
poster. They use different ways to show an image:

- **OLED displays** produce light in their pixels. An **LCD** controls light
  passing through it; many LCD screens use an LED backlight. Brightness,
  settings and the colours a display can show vary by device.
- **E-paper** such as electronic ink generally reflects surrounding light;
  some devices add a front light. Many are monochrome, while colour models
  have different colour and contrast limits from typical phone screens.
- **Paper with ink or toner** reflects light. Paper colour and finish, inks,
  the printer and the light used to view it all affect the result.
- **Photographic film and prints** use light-sensitive materials and
  chemical processing. A film negative, a backlit slide and a photographic
  print are viewed differently from one another.
- Older **CRT displays** use glowing phosphors, rather than an LCD backlight;
  their appearance also depends on the individual display and its settings.

For example, a bright phone display can make a poster photo look brighter
than it does on paper under room light. Check important work on another
device, and use the printer's profile and a proof when available. Choose
legible contrast and do not rely on colour alone to convey information.
See [before printing](#before-printing) for the practical checks.

For more on the technologies, see
[E Ink's explanation of electronic ink](https://www.eink.com/tech/detail/How_it_works)
and [how LCDs work](https://www.explainthatstuff.com/lcdtv.html).

*External links added by AI; awaiting human review.*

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

**If a photo is too large to send:** keep the original and export a separate
copy in a format the recipient accepts. If necessary, reduce the copy's pixel
dimensions for its intended use or, when exporting a JPEG, adjust its quality.
Check the file size and inspect important details at the intended size.
Reducing dimensions discards pixels, and stronger JPEG compression can
introduce visible defects. If another attempt is needed, export again from the
original or editable project rather than repeatedly re-saving the previous JPEG.

See [choose an image export](#choose-an-image-export) for format choices and
[estimate storage needs](#estimate-storage-needs) for planning space.

<details>
<summary>Example: colour values and image size</summary>

In an 8-bit RGB image, each colour component can have a value from 0 to 255.
For example, `RGB(0, 255, 127)` is also written as `#00FF7F`.

An uncompressed 1920 by 1200 image with three 8-bit components per pixel
needs 1920 × 1200 × 3 = 6,912,000 bytes, about 6.6 MiB, for pixel data.
File headers, metadata, extra channels and compression change the file size.
</details>

### Choose software by task

Tools overlap, but choosing by task is a useful starting point:

* **[Organise images](#image-organisation):** browse, sort and select photos;
  a file explorer or photo library may be enough.
* **[Develop RAW photos](#raw-processors):** interpret camera RAW files and
  export photos for sharing or further editing.
* **[Edit photos](#photo-editors):** adjust or combine images; some editors can
  also open RAW files, sometimes with additional software.
* **[Create vector graphics](#vector-graphics):** make shapes, icons, diagrams
  and other artwork that can scale to different sizes.
* **[Prepare a publication](#prepare-a-publication):** combine photos and text
  for print or online distribution.

After shooting, the [quick workflow](#quick-workflow) shows how these tasks
fit together.

### Choosing software and licences

<!-- Software-choice section written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

**Start with the task and the team**, not just the price or licence. The
checklist below is a first pass: check the permissions and compatibility you
actually need, without trying to learn every kind of licence at once. Try a
small workflow using non-sensitive material, then consider training, support,
privacy and whether the team can maintain the workflow.

#### Open source, proprietary and free of charge

- **Open-source software** comes with source code and a licence allowing
  people to use, study, modify and share it under its terms. Access to code
  alone is not enough. For example, [GIMP](#gimp) and [Scribus](#scribus)
  are open source. If a project stops, its licence can allow others to
  continue it, but that still requires people and resources.
- **Proprietary software** does not grant all those freedoms. Its terms may
  limit copying, modification or use; source code may or may not be
  available. [Word](#microsoft-word) is one example. A vendor may offer
  support and coordinated updates, subject to its terms, but that support
  can also change or end.
- **Free of charge** describes the price, not the rights. An open-source
  program can be sold, and a proprietary program can be available at no
  charge. *Freeware* generally means software offered without charge; it
  does not necessarily grant open-source freedoms.

Both kinds can be capable or limited, easy or difficult to learn, and
supported by a company, a community or both. Neither the licence nor a
no-charge download guarantees security, accessibility, support or a
particular feature. Check the actual program and version.

#### A volunteer team's checklist

1. **Can we do the work?** Try the features, instructions and learning
   resources needed for a typical task. Check which devices and operating
   systems are supported; see
   [sharing work with teammates](#sharing-work-with-teammates)
   for a practical test.
2. **Can we work together and hand it over?** Test editable files between
   teammates and keep the original assets. Check whether more people or
   devices can be added, how updates are handled, and whether someone else
   can take over if a volunteer leaves. Exported PDFs or images are useful
   copies, but may not preserve an editable project.
3. **What terms and ongoing needs apply to the software?** Check whether the
   organisation and its intended use are covered, who may use the software
   and on which devices, and what happens if access or support ends. A
   volunteer organisation should not assume that a personal-use offer covers
   its work. Consider possible costs for support, training, storage and
   maintenance as well as any software fees.
4. **Can we use the fonts and other design items?** The software licence does
   not automatically cover fonts, templates, photos or icons. Check their
   source and terms; see
   [choosing fonts and other design items](#choosing-fonts-and-other-design-items).
5. **Where will our files go?** Check where files are stored, who can access
   them, and whether online services are approved before uploading sensitive
   photos.

#### Choosing fonts and other design items

Fonts, photos, templates and icons are separate assets: the application's
licence does not automatically grant rights to them. Fonts may be proprietary
or open-licensed, and bundled fonts may have their own terms. Check where each
item came from and whether its terms allow the way your group plans to use it.
Keep the source and licence information with the project.

For a fire brigade or volunteer group, do not assume that a licence's
"personal use" covers a publication made on the group's behalf. Licence terms
may describe organisational, personal or commercial use differently. Check
the terms for your situation; if they are unclear, choose an item with clearer
terms or ask the organisation's responsible person. You do not need to learn
every licensing category, but do check the permissions relevant to your use.

For fonts in particular, check separately before modifying or sharing the
font file, embedding it in a PDF, or serving it as a web font. These uses may
have different terms from using the font to make an image or document.

#### Sharing work with teammates

First decide whether another person needs to edit the project or only view
the finished result. If they need to edit it, exchange a small sample file
and check that it opens with the right fonts and features in the application
they will use. If a font is substituted or the layout changes, agree on a
font and application all editors can use before finishing the design. If
teammates only need to view it, export a PDF or image and check that result
on a recipient's device.

When choosing software for a group, check support for the devices and system
versions members actually use—for example Windows, macOS, Linux, iOS, Android
or a web browser. Browser-based tools may require a particular browser or
internet access. Installed software may also specify processor architecture
(such as x86, x86-64 or ARM), accounts or other dependencies. Requirements
vary by product and release, so check the provider's current information and
test the team's workflow before relying on it.

Licences differ, including among open-source programs. Check the applicable
terms before copying, modifying or distributing software; additional
conditions may apply. This is an introduction, **not legal advice**. Ask
your organisation's responsible person or a qualified adviser when unsure;
see also [Ethics and Legalities](./ethics_legal.en.md), an incomplete
introduction.

For definitions and further reading, see the Open Source Initiative's
[Open Source Definition](https://opensource.org/osd) and
[licensing FAQ](https://opensource.org/faq/), and the GNU project's
[software categories](https://www.gnu.org/philosophy/categories.en.html).

*External links added by AI; awaiting human review.*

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

#### Share files using cloud storage

Cloud storage keeps files on a service accessed over a network. Cloud services
can also provide software to edit photos or documents; software used through
an online service is often called **software as a service (SaaS)**. Online
print services can receive files for printing. Uploading to any of these
services also shares data with it. An approved service can let teammates work
from different places, but it is not the only way to share files. For incident
photos or other sensitive material, first ask your organisation which service
and files are permitted. If unsure, do not upload them; ask the responsible
person for an approved alternative.

Files can also be hosted locally on a **network-attached storage (NAS)** device:
a storage device available to authorised users on a local network. Remote
access over the internet is possible, but exposing a device adds risks and
requires careful setup, maintenance, updates and access control. Ask an
experienced administrator to assess and manage it; a NAS is not automatically
a backup or private just because it is on-site.

For an approved shared folder, try this with non-sensitive sample files first:

1. **Agree on access.** Invite only the people who need the files and give
   viewing or editing rights as appropriate. Check whether a shared link can
   be forwarded, and remove access when it is no longer needed; this cannot
   recall copies already downloaded. Follow the organisation's account-security
   rules, including multi-factor authentication where required.
2. **Agree on handovers.** Say who is editing a file and when it is ready for
   someone else. Unless the tool supports editing together, avoid working on
   the same file at the same time. Wait for uploads or synchronisation to
   finish before the next person opens it. Check the service's instructions
   for offline work.
3. **Check the result.** Open a shared sample on another device. If a
   conflicting copy appears or an edit seems missing, stop editing that file;
   keep the copies and compare them with your teammate before deciding which
   changes to keep. Do not overwrite or delete a copy to resolve the conflict
   without checking it.

Access may depend on the internet, an account or the provider's availability;
plan how authorised teammates can continue if access fails. Before choosing a
service, ask the organisation to check who can access the data, where it is
stored or processed, and which rules and provider terms apply, including
possible rules in other countries. Encryption and who controls the keys affect
who may be able to read it; follow your organisation's guidance. Check the
contract, pricing and fine print too: is a free tier sufficient for the
expected capacity and users, and what happens if limits, fees or terms change?
Check charges or limits for restoring, transferring or retaining files.
Estimate space using [storage needs](#estimate-storage-needs). A synced folder
is **not a separate backup**: keep and test
[recoverable copies](#keep-recoverable-copies).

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
[data compression](#data-compression) for how these concepts differ. For
sensor data, output colour spaces and profiles, see
[colour models and colour management](#colour-models-and-colour-management).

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

### Using AI-assisted editing

**Artificial intelligence (AI)** can help select a subject, reduce noise,
describe a picture or create new image content. It can also introduce
incorrect or invented details. The way you encounter it affects what you
can control and check:

- **[Image chat](#ask-an-ai-image-chat):** ask a tool in words to create or
  change an image.
- **[AI inside an editor](#use-ai-inside-an-editor):** use an editing feature
  or plug-in, sometimes with a written instruction.
- **[AI in a camera or phone](#check-camera-and-phone-processing):** the device
  may process an image as it is captured, before you open it in an editor.

These are routes, not separate technologies: a single product may combine
them, and not every automated adjustment is AI.

#### Checks for any AI-assisted content

1. **Decide what the image is for.** A factual incident report must not
   misrepresent what happened. For a fictional illustration, make its purpose
   clear. Follow your organisation's rules for edits, approval and disclosure;
   when unsure, ask before publishing.
2. **Protect the inputs.** Check approval, access, retention, possible reuse
   and where data is processed before sharing photos or instructions with a
   service. Do not send sensitive material to an unapproved or unclear
   service. Installed tools can also have online features; check the specific
   feature. Check permissions for your inputs and the terms for using the
   output. See [sharing and cloud services](#share-files-using-cloud-storage).
3. **Keep and check your work.** Start with a non-sensitive practice image
   and keep the original file. Compare the output, including small details,
   with what you know. A plausible image or description is not proof of what
   happened. Automated obscuring can miss identifying details: inspect the
   exported copy as well. See [privacy checks](#check-privacy-before-sharing).
4. **Review before publication.** Obtain required approval and explain
   AI-generated or altered content where appropriate so the audience is not
   misled. Check the rules for the intended use and audience; the incomplete
   [Ethics and Legalities](./ethics_legal.en.md) chapter is not legal advice.

#### Ask an AI image chat

Some image-capable chat tools accept written instructions, called **prompts**,
and can generate a picture or transform an uploaded one. Some accept multiple
reference images; capabilities differ. For example, OpenAI describes using
uploaded images and conversation to guide
[image generation in ChatGPT](https://openai.com/index/introducing-4o-image-generation/).

Try a fictional poster idea with a non-sensitive practice image and a short
prompt. Check names, text, people and background details in the result: the
tool may invent or change them even if you did not ask it to. A generated
picture is not a record of the event in a reference photo. Before uploading,
check the service's terms and your organisation's rules; prompts and reference
images may also contain sensitive information.

#### Use AI inside an editor

An editor may provide AI through a built-in feature or a plug-in. You might
select part of a photo and ask for a change, or use a tool that works without
a text prompt. Adobe describes
[Generative Fill in Photoshop](https://www.adobe.com/products/photoshop/generative-fill.html)
as a way to generate changes to an image. As a video example,
[CorridorKey](https://corridorkey.com/) helps separate a foreground subject
from a green or blue background for compositing; its provider describes it
as running locally.

For a practice edit, select an area and compare the result with the original.
Inspect edges, people and important details; a mask or generated replacement
may include, omit or invent content. Check whether the specific feature sends
data online, what it costs and whether its licence covers your group's use.
An installed application or plug-in is not by itself proof that every feature
works offline.

#### Check camera and phone processing

A camera or phone may process an image automatically when saving it; some
features use AI, while others use different processing. This can happen
without a prompt or a later editing step. A saved JPEG is therefore the
camera's output, not necessarily an unprocessed record of the scene.

Before an important factual shoot, check the device's camera modes and
processing settings in its manual. Test a non-sensitive scene with the
available settings and compare the results; keep the original files and note
the settings where practical. If RAW is available, retain it where useful, but
do not assume that choosing RAW disables all processing or guarantees an
exact record.

For further discussion, c't 3003's
[German-language video about Galaxy S23 Ultra moon photos](https://www.youtube.com/watch?v=0N3FO3X4HwE)
illustrates questions about smartphone image processing. Its title and
description were checked, but the full video has not yet been reviewed here.

*External links added by AI; awaiting human review. Product pages were checked
on 23 December 2026; features, terms and availability may change.*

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

See [image export](#choose-an-image-export) for choosing a file type and
[data compression](#data-compression) for why repeatedly saving a JPEG can
reduce quality.

### Choose an image export

Choose the destination first: a photo for a social post, an illustration for
a website and an image for a printer may need different files. Keep the
original and editable project; export a separate copy for the recipient.
Check the recipient's format, size and colour requirements.

| File type | Useful for | Keep in mind |
| --- | --- | --- |
| **JPEG** (`.jpg`, `.jpeg`) | Sharing photographs | Lossy compression; no transparency. Quality and file size depend on the export settings. |
| **PNG** (`.png`) | Graphics, screenshots and images needing transparency | Lossless compression; photographs can result in large files. |
| **TIFF** (`.tif`, `.tiff`) | An intermediate image for further editing or a printer, if supported | Can retain high bit depth; compression and compatibility vary. TIFF is not automatically lossless. |
| **SVG** (`.svg`) | Scalable diagrams, icons and logos | Vector format, usually made in a [vector editor](#vector-graphics); not every destination accepts it. |
| **GIMP project** (`.xcf`) | Continuing work in GIMP | Keeps editable layers and masks; most image viewers cannot open it. |

These are starting points, not rules: check the destination. A file's
extension alone does not guarantee its quality, colour or compatibility.
For more on the different image types and compression, see
[RAW, raster and vector images](#raw-raster-and-vector-images) and
[data compression](#data-compression).

#### Example: export a JPEG in GIMP 3

Suppose you have an approved photograph for an online post. Menu names may
vary with the GIMP version and language:

1. **Keep the editable work.** Save your edited image as a GIMP project
   (`.xcf`) without replacing the original photo. Use **Image > Duplicate**
   to prepare a separate export; resizing this copy will not change the
   saved project.
2. **Crop and size the copy.** Check the destination's current guidance and
   preview. For a square starting example, crop to a square and use
   **Image > Scale Image** to set 1080 × 1080 pixels if the photo has enough
   detail. This is an example, not a platform requirement. Keep proportions
   linked when scaling; enlarging a small image does not restore detail.
   For print, ask the printer for its dimensions and resolution instead; see
   [pixels, print size and resolution](#pixels-print-size-and-resolution).
   For online crops, see
   [online dimensions and aspect ratios](#online-dimensions-and-aspect-ratios).
3. **Check colour.** For an ordinary web image, sRGB is a common starting
   colour space unless the destination specifies otherwise. If the image has
   a different, correctly assigned profile, use **Image > Color Management >
   Convert to Color Profile** to convert the copy to sRGB; do not simply
   assign a different profile, which can change the appearance. If the
   original profile is unknown, investigate before converting. See
   [profiles and proofing](#profiles-conversion-and-proofing).
4. **Export.** Choose **File > Export As**, enter a new `.jpg` filename and
   location, and select **Export**. In the JPEG options, quality **85** is a
   starting point suggested by the GIMP manual, not a universal setting.
   Inspect the preview and adjust for the image and file-size needs; GIMP's
   quality numbers do not necessarily match another program's.
5. **Review metadata and the result.** In the JPEG options, review which
   metadata to include: location or other personal information may need
   removal, while required credits must still be provided as appropriate.
   Keep the colour profile when needed for the destination. Export, reopen
   the JPEG and check its appearance, dimensions and metadata; compare with
   the project. A metadata viewer can help, but removing metadata alone does
   not make the picture anonymous. See
   [privacy before sharing](#check-privacy-before-sharing).

For further detail, see the GIMP 3 manual on
[saving and exporting](https://docs.gimp.org/3.0/en/gimp-images-out.html),
[scaling](https://docs.gimp.org/3.0/en/gimp-image-scale.html),
[colour-profile conversion](https://docs.gimp.org/3.0/en/gimp-image-color-profile-convert.html),
[JPEG options](https://docs.gimp.org/3.0/en/file-jpeg-export.html),
[PNG options](https://docs.gimp.org/3.0/en/file-png-export.html),
[TIFF options](https://docs.gimp.org/3.0/en/file-tiff-export.html) and
[viewing metadata](https://docs.gimp.org/3.0/en/plug-in-metadata-viewer.html).
For web formats, see [MDN's image format guide](https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Formats/Image_types).

*External links added by AI; awaiting human review.*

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
filename to create a separate JPEG or PNG copy; see the
[GIMP 3 JPEG example](#example-export-a-jpeg-in-gimp-3). The
[GIMP community tutorials](https://www.gimp.org/tutorials/)
include beginner and layer-mask exercises; instructions may differ between
versions.

*Official links added by AI; awaiting human review.*

**Optional project plug-ins:** These are not needed for the beginner steps
above. The repository includes an
[Enhance Image script for GIMP 2](../tools/GIMP2/plug-ins/enhance_image.py);
(status: stable but out of maintanance). A separate [GIMP 3 plug-in package](../tools/GIMP3/plug-ins/kk_media_package/)
also exists; its current development status and compatibility have not been
verified here, and it may need more work. The two versions are not
interchangeable. Keep your original image safe and check any result before
using it.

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

## Prepare a publication

<!-- Publication section written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

Publishing can mean a printed poster, a report on a website or a photo on
social media. Decide who should see it and where before choosing the layout:
a page made for printing may not be readable on a phone.

### Make and check a publication

Choose the destination first:

- **[Print](#print-publications):** prepare a physical page, such as a
  poster, leaflet, postcard or report.
- **[Online](#online-publications):** share a digital document, photo or
  video through a website, email or social network.

The same information may need different layouts and checks for each.
Printed leaflets, posters and books can reach readers without an internet
connection; digital reports and posts can be shared remotely and may invite
responses. Neither format guarantees that it reaches everyone. Once something
is distributed, printed copies and forwarded or downloaded files can be
difficult to correct or recall.

For either route, use this first check:

1. **Plan the message.** Decide what the reader needs to know or do, and
   choose the layout and [application](#choose-a-publishing-application).
2. **Check content and rights.** Review facts, names, dates, captions and
   sensitive details. Check permissions and any required credits for photos,
   fonts and other material for each intended use; a credit alone is not
   necessarily permission. Follow your organisation's approval process.
3. **Make and check the output.** Keep the editable original, then export a
   copy for the destination. Check readability, accessibility and the actual
   exported result; use the [print](#before-printing) or
   [online](#online-publications) checks for details.
4. **Follow up.** Agree who handles corrections and responses. If information
   changes, update the places you control and consider how to reach people
   who received an earlier copy.

### Print publications

Start with what the reader will receive and how they will use it:

- **Poster:** for an open day, put the event, date, time and location where
  they can be noticed quickly. Check the finished print from the distance
  at which it will be seen.
- **Leaflet or postcard:** keep the essential information readable when held
  in the hand. For a folded leaflet, check the panel order and folds with a
  paper mock-up. If mailing a postcard, leave room for the address and postage.
- **Letter, report or book:** choose a page size suitable for reading and
  binding. Check page order, captions, margins and any space needed at the
  binding edge. A letter also needs an envelope that fits its folded or
  unfolded pages.

For example, to make an open-day poster, choose its finished paper size and
orientation, add a suitable photo and the event details, and arrange the
heading and information for the intended viewing distance.
[Scribus](#scribus) can help position the elements; a
[word processor](#libreoffice-writer) or [vector editor](#inkscape-and-other-editors)
may also suit a simple design.

#### Common print sizes

These are finished sheet dimensions, **short side × long side** in
millimetres; a landscape design uses the same dimensions turned around.
The A and B series are paper sizes, not fixed rules for a particular product.

| Size | Dimensions (mm) | Possible use |
| --- | --- | --- |
| A6 | 105 × 148 | Postcard or small handout |
| A5 | 148 × 210 | Leaflet or booklet page |
| A4 | 210 × 297 | Letter or report page |
| A3 | 297 × 420 | Small poster |
| A2 | 420 × 594 | Poster |
| A1 | 594 × 841 | Larger poster |
| A0 | 841 × 1189 | Large poster |
| B5 | 176 × 250 | Book or booklet page |
| B2 | 500 × 707 | Poster |
| C5 envelope | 162 × 229 | A4 sheet folded once |
| C4 envelope | 229 × 324 | Unfolded A4 sheet |
| US Letter | 216 × 279, rounded | Letter or document page |

A6 is one possible postcard size, not the only one. Before mailing, check
the postal service's current dimensions, card stock and addressing rules.
For Germany, see [Deutsche Post's letter and postcard requirements](https://www.deutschepost.de/de/b/brief_postkarte.html).
For the size families, see the independent
[paper-size reference](https://www.papersizes.de/en/). For the A and B
standard, see [ISO 216](https://www.iso.org/standard/36631.html); its page
could not be accessed during drafting and needs human verification. The
paper-size and Deutsche Post pages were checked on 22 December 2026.

#### Before printing

1. Ask the printer or print service for its required finished size, file
   format, colour and image-resolution settings, margins and any *bleed*
   (extra artwork beyond the trim edge). Keep important text inside the
   printer's safe area; extend a background into the bleed if requested.
   Do not assume every printer uses the same requirements. See
   [pixels, print size and resolution](#pixels-print-size-and-resolution) and
   [colour management](#colour-models-and-colour-management).
2. Check names, dates, locations, photo permissions and credits. Inspect
   photos and captions for sensitive details and follow your organisation's
   approval process. See [Ethics and Legalities](./ethics_legal.en.md), an
   incomplete introduction rather than legal advice.
3. Check readability at the **final size and viewing distance**. A small
   handout and a poster viewed across a room need different checks. An
   11-point setting printed at 100% has the same physical size on either
   sheet, but scaling a layout also scales its text. Use contrast and do
   not rely on colour alone.
4. Save the editable project and its source images. Export a separate
   print-ready copy according to the printer's instructions. Inspect the
   exported file, then make a test print or request a proof before a larger
   print run; check the result at its intended size.

*External links added by AI; awaiting human review.*

### Choose a publishing application

<!-- Publishing software map written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

Start with what you want to make. The applications overlap: a presentation
slide can also become a simple online graphic, and a word processor can make
a basic leaflet.

- **Letter or report:** use flowing text across pages. Examples: LibreOffice
  [Writer](#libreoffice-writer), Microsoft 365 [Word](#microsoft-word),
  Google Workspace [Docs](https://workspace.google.com/intl/en/products/docs/)
  and ArtCraft [WordCraft](https://getartcraft.com/apps/wordcraft).
- **Talk or simple graphic:** arrange content on slides. Examples: LibreOffice
  [Impress](#libreoffice-impress), Microsoft 365
  [PowerPoint](#microsoft-powerpoint), Google Workspace
  [Slides](https://workspace.google.com/intl/en/products/slides/) and
  ArtCraft [DeckCraft](https://getartcraft.com/apps/deckcraft).
- **Poster, leaflet or magazine:** arrange text and images on pages.
  Examples: Adobe Creative Cloud
  [InDesign](https://helpx.adobe.com/indesign/desktop.html), ArtCraft
  [DesignCraft](https://getartcraft.com/apps/designcraft) and the independent
  application [Scribus](#scribus).

For a report, a word processor is often the simplest start. For a photo-rich
leaflet or a multi-page magazine, a page-layout tool gives you frames and
more control over placement, but may take more setup. For structured reports
or reusable templates, text-based [Typst](#typst) and [LaTeX](#latex) are
other options: you write markup rather than arranging the page directly.

A *suite* groups applications; it does not mean every application is suited
to every task. Google Docs and Slides are also part of Google Workspace;
Google Drive is the associated file-storage service, not a page-layout
application. ArtCraft lists WordCraft, DeckCraft and DesignCraft as
**in development**; their suitability and reliability have not been tested
here. Microsoft Publisher is an older, discontinued page-layout option; see
the [migration note](#other-publishing-tools).

Before choosing, check what the team can use, the required file format and
whether the work needs to be shared. Browser-based collaboration can be
convenient, but check your organisation's rules before uploading sensitive
material. Features and file compatibility vary by version; exchange a test
file and check the exported result at its intended destination. See
[choosing software and licences](#choosing-software-and-licences) for
licensing and team considerations.

These are examples, not endorsements or claims of firsthand testing.

*External links added by AI; awaiting human review.*

#### Scribus

[Scribus](https://www.scribus.net/) is a free, open-source desktop publishing
application. It is useful when you want to position photos, text and shapes
independently on a poster, leaflet or magazine page. It uses *frames* to
hold text or images. For a mostly text-based letter or report, a word
processor may be simpler.

**Start:** Install a stable version from the
[official download page](https://www.scribus.net/downloads/). To try an
open-day poster:

1. Create a document at the intended page size and orientation.
2. Draw a text frame for the heading and an image frame for a photo. Insert
   the text and image, then move and resize the frames. Check how the image
   fits inside its frame.
3. Add the event details in another text frame. Save the editable Scribus
   project (`.sla`) and keep its linked source images together with it;
   moving or renaming an image can break its link.
4. Export a PDF and inspect it. For a print run, check the
   [printer's requirements and a proof](#before-printing) rather than
   assuming the default export settings are suitable.

**Learning:** Frames, linked images and print settings take practice. The
[Scribus manual](https://wiki.scribus.net/canvas/Help:TOC) has a quick-start
guide and sections on text and images; some instructions refer to older
versions.

#### LibreOffice Writer

Writer is the word processor in the free, open-source
[LibreOffice suite](https://www.libreoffice.org/). It is suited to letters,
reports and longer documents where text flows across pages. It can include
photos and tables, but a frame-based layout tool may be more convenient when
precise independent placement is the main task.

**Start:** Install [LibreOffice](https://www.libreoffice.org/download/), open
Writer and try a short open-day report:

1. Add a title and a few paragraphs. Use heading styles for the title and
   section headings rather than relying only on font size.
2. Insert a photo and a caption. Check how the surrounding text flows and add
   an image description where appropriate.
3. Save an editable document (`.odt`), then export a PDF for sharing or
   printing. Open the PDF and check its pages, links and accessibility.

**Learning:** Basic typing is approachable if you have used a word processor;
styles, images and longer documents take more practice. See the Writer guide
in the [LibreOffice guide collection](https://books.libreoffice.org/).

#### LibreOffice Impress

Impress is LibreOffice's presentation application. It arranges text, photos
and shapes on slides for a talk; a single slide can also be exported as a
graphic for a post. It is less suited to a long report with text flowing
across many pages than Writer.

**Start:** Install [LibreOffice](https://www.libreoffice.org/download/) and
open Impress. For a simple open-day announcement:

1. Create a presentation and choose the slide size and orientation for its
   destination before arranging the content.
2. Add a photo and short event details on the slide. Keep text readable and
   leave enough room around important content for possible cropping.
3. Save the editable presentation (`.odp`). Export the slide as an image for
   a social post, or export the presentation as a PDF when appropriate.
   Inspect the exported result at its intended size and destination.

**Learning:** A basic slide is approachable, but layout, readable text and
export options take practice. See the Impress guide in the
[LibreOffice guide collection](https://books.libreoffice.org/). An image
export is not a substitute for a separate caption or image description; see
the [Instagram photo example](#instagram-photo-post).

#### Typst

Typst is a text-based typesetting system: you write the content and
*markup* (instructions describing its structure or appearance) in a text
file. A program called a *compiler* turns that source into a finished
document. Typst is useful for reports, checklists and reusable templates;
for dragging a few items into place on one poster, a graphical layout tool
may be quicker to learn.

**Start:** Install the [open-source Typst compiler](https://typst.app/open-source/)
and use a plain-text editor. In a new practice folder, save the following as
`typst-example.typ`:

```typst
= Open day

Visit our fire station.
```

In a terminal opened in that folder, run `typst compile typst-example.typ`.
Open the resulting `typst-example.pdf`. Change the text, save and compile
again to see the effect. Keep the source as well as the PDF.

The project's [equipment checklist source](../tools/prints/checklist_equipment/checklist_equipment_EN.typ)
is a more involved example: it imports a shared design and uses named
functions for repeated items. It is not needed for the exercise above.
The [Typst tutorial](https://typst.app/docs/tutorial/) introduces text,
images and formatting.

**Learning:** Simple text and headings are a starting point; templates and
custom layouts need more practice. The hosted Typst web app is separate from
the open-source compiler. Check your organisation's cloud rules before
uploading documents or photos.

#### LaTeX

[LaTeX](https://www.latex-project.org/about/) is a document preparation
system built on the TeX typesetting system. Like Typst, it uses marked-up
source text rather than positioning everything directly on a page. It is
useful for structured reports, books, references and repeated layouts;
learning commands and resolving missing packages can take time.

**Start:** Install a TeX distribution that includes LaTeX and a text editor;
the [LaTeX project](https://www.latex-project.org/get/) lists options for
different systems. In a new practice folder, save this as `latex-example.tex`:

```latex
\documentclass{article}
\begin{document}
\section{Open day}
Visit our fire station.
\end{document}
```

In a terminal opened in that folder, run `pdflatex latex-example.tex` using
the installed distribution. Open `latex-example.pdf`; edit the source and
run the command again to update it. Keep the source alongside the PDF.
For more complex documents, additional compilation runs may be needed.

**Learning:** Allow time to learn the structure, commands and packages.
The LaTeX project links to [Learn LaTeX](https://www.learnlatex.org/), a
beginner course with short lessons. Online editors are also available, but
check cloud rules before uploading sensitive material.

#### Microsoft Word

[Word](https://www.microsoft.com/en-us/microsoft-365/word) is Microsoft's
proprietary word processor. Like [Writer](#libreoffice-writer), it is useful
for letters and reports with text, photos and tables. For a poster needing
precise independent placement, a page-layout tool may be more convenient.
Desktop and web versions have different features and access conditions; check
the licence and your organisation's rules before using cloud storage.

**Start:** Open Word and create a blank document or choose a template. Try
a short open-day report:

1. Add a title and paragraphs. Use heading styles to organise the document.
2. Insert a photo and caption; check text flow and add alternative text where
   appropriate.
3. Save an editable document (`.docx`), then export a PDF. Check its pages,
   links and accessibility before sharing.

**Learning:** Basic editing may be familiar if you have used a word processor;
styles and image placement take practice. Microsoft's
[basic Word guide](https://support.microsoft.com/en-us/word/basic-tasks-in-word)
and [accessibility guidance](https://support.microsoft.com/en-us/accessibility/word/make-your-word-documents-accessible-to-people-with-disabilities)
provide further help. Check documents exchanged with other applications:
formatting may change.

#### Microsoft PowerPoint

[PowerPoint](https://www.microsoft.com/en-us/microsoft-365/powerpoint) is
Microsoft's proprietary presentation application. Like
[Impress](#libreoffice-impress), it combines text, photos and shapes on
slides for a talk or a simple graphic. A word processor is often more
convenient for a long, flowing report. Desktop and web features and access
conditions vary; check cloud rules before uploading sensitive material.

**Start:** Open PowerPoint and create a presentation. For a short open-day
announcement:

1. Choose a slide size and orientation suitable for the destination.
2. Add a photo and short event details. Check text size, contrast and whether
   a crop could remove important information.
3. Save the editable presentation (`.pptx`). Export a PDF for sharing, or
   an image for a post if your version supports it; inspect the result at
   its intended size. A post's caption and image description are separate
   from text on the slide; see the [Instagram example](#instagram-photo-post).

**Learning:** A basic slide is approachable, but layout and export settings
take practice. See Microsoft's [PowerPoint basics](https://support.microsoft.com/en-us/powerpoint/basic-tasks-for-creating-a-powerpoint-presentation)
and [accessibility guidance](https://support.microsoft.com/en-us/accessibility/powerpoint/make-your-powerpoint-presentations-accessible-to-people-with-disabilities).

#### Other publishing tools

Microsoft Publisher was a page-layout application, in the same broad
category as [Scribus](#scribus) or Adobe InDesign, but Microsoft
[ended its support on 13 October 2026](https://learn.microsoft.com/en-us/microsoft-365-apps/privacy/products-versions-privacy-controls).
Keep existing `.pub` originals safe and check migration options before
changing them. A PDF copy can help preserve a view of the layout, but is not
necessarily an editable replacement.

*External links added by AI; awaiting human review.*

### Online publications

A digital report can be shared as a PDF on a website or by email; a social
post may instead pair a photo or video with a separate caption. Text placed
inside an image is not the same as its caption or image description. Check
the intended destination and preview the result on a phone before sharing.

- **[PDF or email](#pdf-or-email):** share a document for reading or
  downloading.
- **[Online dimensions and aspect ratios](#online-dimensions-and-aspect-ratios):**
  choose a shape and size for an image or video.
- **[Instagram photo post](#instagram-photo-post):** share an image with
  separate text and invite responses.
- **[Other online channels](#online-channels-a-first-orientation):** consider
  video services and the Fediverse.

#### Online dimensions and aspect ratios

<!-- Online dimensions section written with AI assistance: AI assistant using Copilot SDK in VS Code; model/version not supplied. -->

**Start with the destination and post type.** A feed photo, Story, Reel and
video can have different shapes and previews. Check the current instructions
and preview each version before publishing.

An **aspect ratio** describes the shape as width to height. **Pixel
dimensions** describe the number of pixels across and down. Two files can
have the same shape but different pixel dimensions. These are examples,
not universal platform requirements:

- **Square, 1:1:** 1080 × 1080 pixels.
- **Portrait, 4:5:** 1080 × 1350 pixels.
- **Landscape, 16:9:** 1920 × 1080 or 1280 × 720 pixels.
- **Vertical, 9:16:** 1080 × 1920 pixels.

For example, a 2400 × 1600 landscape photo has a 3:2 ratio. To make a 4:5
portrait without stretching it, you could crop it to 1280 × 1600, then
resize that copy to 1080 × 1350. The crop removes much of the sides: move
the crop to keep the important subject, or choose another image. Enlarging
a small crop does not restore lost detail; see
[pixels and resolution](#pixels-print-size-and-resolution).

**Check the destination:**

- **YouTube video:** YouTube's
  [resolution and aspect-ratio guide](https://support.google.com/youtube/answer/6375112?hl=en)
  calls 16:9 the standard player ratio on a computer. For 16:9 it lists
  1920 × 1080 and 1280 × 720 among its recommended resolutions, not as the
  only accepted sizes. The player also adapts to other shapes. Its
  [Shorts upload guide](https://support.google.com/youtube/answer/12779649?hl=en)
  describes square or vertical video; check the current eligibility rules.
- **Instagram and Facebook:** Feed posts, Stories and Reels need separate
  checks. The full Instagram photo help page could not be read during
  drafting, so the square in the
  [photo example](#instagram-photo-post) is only a starting example. Meta's
  [Facebook Feed](https://www.facebook.com/business/ads-guide/update/image/facebook-feed)
  and [Instagram Feed](https://www.facebook.com/business/ads-guide/update/image/instagram-feed)
  image **ad** guides recommend 4:5 and 1440 × 1800 pixels for those ad
  placements. These are ad recommendations, not specifications for ordinary
  posts or every placement.

Keep the original and make a separate copy for each destination. Check
whether faces, text and important details survive the crop and remain
readable on a phone. Buttons, captions or other overlays may cover part of
a video; preview before sharing. Add separate image descriptions or video
captions where appropriate.

The linked platform guidance was checked on 22 December 2026 and can change.
New external links were added by AI and await human review.

#### PDF or email

For a report or invitation, use a
[document](#libreoffice-writer) or [page-layout application](#scribus), then
export a PDF. Keep the editable original and check the exported copy:
are the text, links and images readable on a phone as well as a larger
screen? Use document headings and image descriptions where appropriate, and
export a tagged PDF if the application supports it. Check the exported
document's reading order and accessibility; selectable text alone does not
guarantee that a screen reader can interpret it.

For email, write a useful subject and a short message explaining the
attachment; check the recipient addresses and file size before sending.
For a website, give the link a meaningful label and check that the intended
audience can open it. Review names, photos and other sensitive details
before sharing: an attachment or download may be copied or forwarded.

#### Instagram photo post

For example, after an open day, share an approved photo showing visitors
looking at a fire engine:

1. **Choose and prepare the photo.** Check the subject and background for
   identifiable people, sensitive details and anything misleading. Follow
   your organisation's rules for permissions, credits and approval; when
   unsure, ask before publishing. See [Ethics and Legalities](./ethics_legal.en.md)
   for an incomplete introduction, not legal advice.
2. **Crop for the post.** A crop changes which parts of the image are kept;
   preview it so that faces and important details are not cut off. A square
   image of 1080 × 1080 pixels is one starting example, not a requirement for
   every post. Instagram's [photo-resolution guidance](https://help.instagram.com/1631821640426723)
   mentions this square resolution in its page description, but the full
   guidance could not be checked during drafting. Check it and the current
   app preview before publishing: formats and crops can change, and posts,
   Stories and Reels need not use the same layout. See
   [online dimensions and aspect ratios](#online-dimensions-and-aspect-ratios).
3. **Write the caption.** This text accompanies the image rather than
   forming part of it. Say what happened, where and when as appropriate,
   and add credits or a useful next step. For example: “Thank you to
   everyone who visited our open day and explored the fire engine with us.”
   If the image itself contains text, keep it short and readable on a phone;
   put essential details in the caption too.
4. **Describe the image.** Alternative text describes meaningful visual
   information for someone using a screen reader. For this example: “A
   firefighter shows visitors the equipment on a fire engine.” Adjust it
   to what the image actually shows. Use Instagram's
   [alternative-text instructions](https://help.instagram.com/503708446705527)
   and check your description rather than relying solely on automatic text.
   The description is different from the caption and does not replace it.
5. **Preview, approve and follow up.** Check the image, caption, credits and
   description on a phone, then obtain any required approval before posting.
   Comments are responses separate from the caption: agree who will monitor
   them and how to handle questions or sensitive information.

The Instagram help pages above were checked on 22 December 2026; their
descriptions were accessible, but their full instructions were not.

#### Online channels: a first orientation

Besides [Instagram](#instagram-photo-post), proprietary examples include
Facebook for posts and events, and YouTube or TikTok for video. They can
reach different audiences and have their own formats; add captions or
subtitles to video and check the result.

The **Fediverse** offers another way to reach people: independent servers
running compatible services can communicate with one another. Open-source
examples include [Pixelfed](https://docs.pixelfed.org/) for photo sharing and
[Mastodon](https://docs.joinmastodon.org/) for short posts with media. You can
join a server without running your own. Server rules, moderation and
connections vary, so reaching someone elsewhere is not guaranteed. Choose
channels for the audience and your organisation's rules; a post on one service
does not automatically appear on another.

*External links added by AI; awaiting human review.*