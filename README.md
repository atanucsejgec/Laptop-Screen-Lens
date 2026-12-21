<p align="center">
  <img src="docs/hero.svg" alt="Screen Lens on a Linux laptop: Page Down freezes the screen and Tesseract finds the words, a drag across a line selects 7 words in blue, Ctrl+C copies them to the clipboard, and T opens a side panel with all the text in English, Bengali and Hindi" width="100%">
</p>

<div align="center">

[![Latest release](https://img.shields.io/github/v/release/atanucsejgec/Laptop-Screen-Lens?style=for-the-badge&label=Screen%20Lens&color=3584E4)](https://github.com/atanucsejgec/Laptop-Screen-Lens/releases/latest)
![Linux](https://img.shields.io/badge/Linux-GNOME-4A86CF?style=for-the-badge&logo=gnome&logoColor=white)
![Python](https://img.shields.io/badge/Python-3-3776AB?style=for-the-badge&logo=python&logoColor=white)
![GTK](https://img.shields.io/badge/GTK-4-7FE719?style=for-the-badge&logo=gtk&logoColor=white)
![Tesseract](https://img.shields.io/badge/OCR-Tesseract-58A6FF?style=for-the-badge)
[![License](https://img.shields.io/badge/License-MIT-00C87A?style=for-the-badge)](LICENSE)

**A Google Lens–style text picker for the GNOME desktop: press Page Down, select any text on screen, copy it or listen to it**

<a href="https://github.com/atanucsejgec/Laptop-Screen-Lens/releases/latest/download/Laptop-Screen-Lens.deb"><img src="docs/download.svg" alt="Download Screen Lens for Linux" width="222"></a>

[⬇️ Download for Linux (.deb)](https://github.com/atanucsejgec/Laptop-Screen-Lens/releases/latest/download/Laptop-Screen-Lens.deb) • [🚀 Install steps](#-install) • [🎙️ Aux-Mic-Enhancer (the Page Down key)](https://github.com/atanucsejgec/Aux-Mic-Enhancer) • [🐛 Report Bug](https://github.com/atanucsejgec/Laptop-Screen-Lens/issues/new) • [💡 Request Feature](https://github.com/atanucsejgec/Laptop-Screen-Lens/issues/new)

</div>

---

## ✨ Features

### 🔍 Copy text from anything on screen

* Press **Page Down** and everything on screen freezes in a full-screen view
* The text is read with OCR (Tesseract) in the background while you look at it
* Words stay bright while the rest of the screen dims, so you see what can be selected
* Works on text that normally can't be copied: pictures, videos, PDFs shown as images, app windows

### 🖱️ Select text three ways

<p align="center"><img src="docs/select.svg" alt="Three ways to select: drag across words selects them in reading order, a drag on an empty area draws a box and selects every word inside it, and one, two or three clicks select a word, its line or its paragraph" width="100%"></p>

* **Drag across words**: selects text in reading order
* **Drag on an empty area**: draws a box; every word inside it is selected
* **Click / double-click / triple-click** a word: selects the word / its line / its paragraph
* The **Copy** button shows how many words are selected (`Copy 7 words`), or `Copy all` when nothing is

### 🌐 English, Bengali and Hindi

* Text is read in English, Bengali and Hindi (whichever Tesseract language packs are installed)
* Change the languages with `SCREEN_LENS_LANGS`, e.g. `SCREEN_LENS_LANGS=eng+ben`
* A missing language pack is named in the status bar

### 🔊 Listen to the text

* **S**, **Listen** or the right-click menu reads the selected text aloud (all the text if nothing is selected); press again to stop
* Female Indian voices from Microsoft: Neerja for English, Tanishaa for Bengali, Swara for Hindi, chosen from the script of the text
* Needs the internet; everything else works offline

### 📋 All the text at once

* **T** or **Text** opens a side panel with all the text, also selectable
* **Ctrl+C** or **Copy** with nothing selected copies all the text
* Right-click opens a small menu at the mouse pointer: Copy, Listen, Select all

### 🔒 Private by design

* The screenshot is kept in memory (`$XDG_RUNTIME_DIR`), not on disk
* It is deleted as soon as it has been read
* OCR runs on your own computer, with no network
* Only **Listen** uses the internet: the text being read is sent to Microsoft, and only when you press it

---

## 📲 Install

### Download (Ubuntu / Debian)

1. Download **[Laptop-Screen-Lens.deb](https://github.com/atanucsejgec/Laptop-Screen-Lens/releases/latest/download/Laptop-Screen-Lens.deb)**
2. Double-click it and press **Install** (your computer may say it comes from a third party: this is normal for apps outside the app store)
3. Open **Screen Lens** from the app menu and choose a picture, or right-click a picture → **Open With** → **Screen Lens**

The package brings Tesseract with English, Bengali and Hindi, and the voice tool for **Listen**.
For the Page Down key, see [below](#the-page-down-key).

### From source

```bash
git clone https://github.com/atanucsejgec/Laptop-Screen-Lens.git
cd Laptop-Screen-Lens
./install.sh                                         # copies bin/screen-lens to ~/.local/bin
sudo apt install tesseract-ocr tesseract-ocr-ben tesseract-ocr-hin python3-pil gir1.2-gtk-4.0
sudo apt install ffmpeg && uv tool install edge-tts  # only for Listen
```

`install.sh` also checks for Tesseract, its English, Bengali and Hindi packs, Pillow and GTK 4, and prints the
`apt install` line for anything missing.

### The Page Down key

The Page Down key is handled by the **Aux Mic Enhance** GNOME Shell extension
([Aux-Mic-Enhancer](https://github.com/atanucsejgec/Aux-Mic-Enhancer), folder `gnome-extension`), which takes the
screenshot inside GNOME Shell, so there is no permission prompt, and then starts `~/.local/bin/screen-lens`.
On Wayland, log out and back in after you update the extension.

If you installed the `.deb`, also run this once, because the extension looks for the app in your home folder:

```bash
mkdir -p ~/.local/bin && ln -s /usr/bin/screen-lens ~/.local/bin/screen-lens
```

### Use it on any image

```bash
screen-lens picture.png
```

### Build the .deb and run the tests

```bash
./packaging/build-deb.sh                 # makes dist/Laptop-Screen-Lens.deb
python3 -m unittest discover tests
```

---

## 🏗️ Tech Stack

<div align="center">

[![My Skills](https://skillicons.dev/icons?i=python,linux,bash&theme=dark)](https://skillicons.dev)

</div>

| Technology | Purpose |
| --- | --- |
| Python 3 | The `screen-lens` app |
| GTK 4 (PyGObject) | Full-screen window, selection, side panel, menu |
| Tesseract OCR | Reads the text (English, Bengali, Hindi), TSV word boxes |
| Pillow | Scales the screenshot 2× and turns it grey before OCR |
| edge-tts + ffplay (FFmpeg) | Listen: makes the voice and plays it |
| GNOME Shell extension | Page Down key and `Shell.Screenshot` (from Aux-Mic-Enhancer) |
| Bash | `install.sh` |

---

## ⚙️ How it works

<p align="center"><img src="docs/how.svg" alt="How it works: Page Down makes the GNOME extension save a screenshot with Shell.Screenshot into $XDG_RUNTIME_DIR in memory, screen-lens scales it 2x and turns it grey, Tesseract returns one TSV row per word, each word box becomes selectable, and the screenshot file is deleted" width="100%"></p>

1. The extension saves a screenshot to `$XDG_RUNTIME_DIR` (memory, not disk), using `Shell.Screenshot`.
2. `screen-lens` (Python + GTK 4) shows it full screen at once, then runs Tesseract in the background.
   The image is scaled 2× and turned grey first, because small screen text is read better that way.
3. Each word's box from Tesseract's TSV output becomes a selectable area. The screenshot file is
   deleted as soon as it has been read.
4. Listen sends the text through [edge-tts](https://github.com/rany2/edge-tts), an unofficial client for the
   Microsoft Edge "Read aloud" voices, and `ffplay` plays the sound while it is still arriving.

```mermaid
flowchart LR
    A([⌨️ Page Down]) --> B[Aux Mic Enhance<br/>GNOME extension]
    B -->|Shell.Screenshot| C[(screenshot in<br/>$XDG_RUNTIME_DIR)]
    C --> D[screen-lens<br/>Python + GTK 4]
    D -->|2× + grey| E[Tesseract<br/>eng+ben+hin, TSV]
    E -->|word boxes| D
    D -->|delete file| C
    D -->|Ctrl+C / Copy| F([📋 Clipboard])
    D -->|S / Listen| G([🔊 edge-tts + ffplay])

    style A fill:#58A6FF,color:#000
    style D fill:#3584E4,color:#fff
    style E fill:#7F52FF,color:#fff
    style F fill:#3FB950,color:#000
```

---

## 📁 Project Structure

```text
Laptop-Screen-Lens/
├── bin/
│   └── screen-lens     # the app: OCR, full-screen window, selection, copy, listen (Python + GTK 4)
├── docs/               # README pictures (animated SVG)
├── packaging/          # builds the .deb: menu entry, icon, build-deb.sh
├── tests/              # tests for the Listen text and voice choice
├── install.sh          # installs screen-lens to ~/.local/bin and checks the packages it needs
└── LICENSE
```

---

## 🚀 How to Use

| Action | What it does |
|---|---|
| **Page Down** | take a screenshot of the whole screen and open Screen Lens (press again to close) |
| drag across words | select text in reading order |
| drag on an empty area | draw a box; every word inside it is selected |
| click / double-click / triple-click a word | select the word / its line / its paragraph |
| **Ctrl+C** or **Copy** | copy the selected text (all text if nothing is selected) |
| **S** or **Listen** | read the selected text aloud (all text if nothing is selected); press again to stop |
| **right-click** | menu at the mouse pointer: Copy, Listen, Select all |
| **Ctrl+A** | select all |
| **T** or **Text** | side panel with all the text, also selectable |
| **Esc** | clear the selection, or close |

---

## ❓ FAQ

**Q: Pressing Page Down does nothing. Why?**
The key comes from the Aux Mic Enhance GNOME extension in [Aux-Mic-Enhancer](https://github.com/atanucsejgec/Aux-Mic-Enhancer). Install it, and on Wayland log out and back in after you update it.

**Q: Bengali or Hindi text comes out wrong.**
Install the language packs: `sudo apt install tesseract-ocr-ben tesseract-ocr-hin`. The status bar names any pack that is missing.

**Q: Can I use it without GNOME?**
Yes, on a picture: `screen-lens picture.png`. The Page Down key needs the GNOME extension.

**Q: Listen says it can't reach the voice service.**
Check the internet connection. The voices come from Microsoft's online service through an unofficial tool, so Listen can also stop working if Microsoft changes the service.

**Q: Is my screen saved anywhere?**
No. The screenshot is kept in `$XDG_RUNTIME_DIR` (memory) and deleted as soon as Tesseract has read it.

---

## 👨‍💻 Developer

<div align="center">

**Atanu Biswas**

[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/atanucsejgec)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/atanu-biswas-58aa0b28b/)
[![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/atanubiswas7450/)

Built with ❤️ for the Linux desktop

</div>

---

## 🤝 Contributors

<div align="center">

[![Contributors](https://contrib.rocks/image?repo=atanucsejgec/Laptop-Screen-Lens)](https://github.com/atanucsejgec/Laptop-Screen-Lens/graphs/contributors)

*Thank you to everyone who has contributed to this project!*

</div>

---

## 📄 License

This project is released under the [MIT License](LICENSE). Copyright (c) 2026 Atanu Biswas.

The `.deb` also contains [edge-tts](https://github.com/rany2/edge-tts), unchanged, under LGPL-3.0 (one file under MIT). Its license files are installed in `/usr/share/doc/laptop-screen-lens/edge-tts`.

---

## 🙏 Acknowledgements

* [Tesseract OCR](https://github.com/tesseract-ocr/tesseract)
* [GTK](https://www.gtk.org/) and PyGObject
* [Pillow](https://python-pillow.org/)
* GNOME Shell
* [edge-tts](https://github.com/rany2/edge-tts) and [FFmpeg](https://ffmpeg.org/)

---

<div align="center">

⭐ If you find this tool useful, please star the repository! ⭐

[⬇️ Download for Linux (.deb)](https://github.com/atanucsejgec/Laptop-Screen-Lens/releases/latest/download/Laptop-Screen-Lens.deb) • [🎙️ Aux-Mic-Enhancer](https://github.com/atanucsejgec/Aux-Mic-Enhancer)

</div>

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:3584E4,100:58A6FF&height=120&section=footer&animation=fadeIn" width="100%"/>
</p>
