# uil

Pronounced `/œyl/`.

[![Version](https://img.shields.io/badge/version-v1.0.3-blue.svg)](https://github.com/ifilot/uil/releases)
![C++](https://img.shields.io/badge/C%2B%2B-blue.svg?logo=c%2B%2B&logoColor=white)
[![License: LGPL v3](https://img.shields.io/badge/license-LGPL--3.0--only-blue.svg)](LICENSE)
[![Sanitizers](https://github.com/ifilot/uil/actions/workflows/sanitizers.yml/badge.svg)](https://github.com/ifilot/uil/actions/workflows/sanitizers.yml)

`uil` is a presentation app for Windows. It displays PDF slide decks, supports
embedded video in Beamer presentations, and lets you annotate slides while
presenting. Presentations and annotations can be saved together as a `.uil`
file or exported to PDF.

![The uil presenter window showing a 3D model of benzene from the molecule visualizer example, with slide thumbnails on the right](docs/images/presenter-window.png)

## Install

1. [Download the latest Windows installer](https://github.com/ifilot/uil/releases/latest/download/uil-windows-x64-setup.exe).
2. Run the installer and launch **uil** from the Start menu.

Windows 10 or newer is required.

## Present

Open a `.pdf` or `.uil` file from **File > Open Presentation** or drag it onto
the presenter window. After installation, you can also open `.uil` files from
File Explorer. Select the audience display and press `F5`.
`F5` reloads the file before presenting, so a freshly rebuilt PDF is picked up;
drawings you have not saved yet are kept.
Right-click the audience view to choose the pointer, pencil, or eraser; change
tool settings; browse all slides; or close the presentation. The laser pointer
automatically disappears after three seconds without movement and reappears as
soon as it moves again.

![An audience slide annotated with the pencil (a circled word, a check mark, an underline and an arrow), with the laser pointer visible on the right](docs/images/annotations.png)

Six sample decks are included with the Windows distribution. They are all
ordinary `.pdf` files, so the same files can also be opened in a regular PDF
reader. Open them from
**File > Examples** for tours of navigation, pointer and annotation features,
the interactive molecule visualizer, embedded interactive-figure examples,
atomic orbitals, and clickable molecular symmetry operations.

| Action | Key |
|---|---|
| Next slide | `Right`, `Down`, `Page Down`, or `Space` |
| Previous slide | `Left`, `Up`, `Page Up`, or `Backspace` |
| First / last slide | `Home` / `End` |
| Play or pause video | `Enter` |
| Black / white screen | `B` / `W` |
| Show slide grid | `G` |
| Select laser pointer | `L` |
| Toggle full screen | `F11` |
| Leave full screen | `Esc` |

From the presenter window, press `O` for the slide overview or `J` to jump to a
page. Use **File > Save** to preserve the presentation and annotations as a
`.uil` file, or **File > Export as PDF** to create an annotated PDF.

## Interactive objects

UIL supports interactive figures, molecule visualizations, atomic-orbital
visualizations, and molecular-symmetry operation players in presentations.
They are embedded in an ordinary PDF and come alive in uil: rotate a molecule
with the mouse, or click a symmetry operation to watch it being applied.
See [`docs/interactive-objects.md`](docs/interactive-objects.md) for the complete
object inventory, authoring examples, and build instructions.

![A live molecular-symmetry player on a slide: boron trifluoride with its D3h point group and buttons for each symmetry operation](docs/images/molecular-symmetry.png)

## Troubleshooting

The current session log is listed under **Help > About uil**. Logs can contain
local file paths, so review them before sharing.

## License

`uil` is available under the [GNU LGPL v3.0](LICENSE).
