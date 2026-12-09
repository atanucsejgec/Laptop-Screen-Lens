# Laptop Screen Lens

A Google Lens–style text picker for the GNOME desktop. Press **Page Down** and everything on screen
freezes in a full-screen view. The text is read with OCR, and you can select and copy any of it.

## Use

| Action | What it does |
|---|---|
| **Page Down** | take a screenshot of the whole screen and open Screen Lens (press again to close) |
| drag across words | select text in reading order |
| drag on an empty area | draw a box; every word inside it is selected |
| click / double-click / triple-click a word | select the word / its line / its paragraph |
| **Ctrl+C** or **Copy** | copy the selected text (all text if nothing is selected) |
| **right-click** | menu at the mouse pointer: Copy, Select all |
| **Ctrl+A** | select all |
| **T** or **Text** | side panel with all the text, also selectable |
| **Esc** | clear the selection, or close |

Text is read in English, Bengali and Hindi (whichever Tesseract language packs are installed).
To change the languages, set `SCREEN_LENS_LANGS`, e.g. `SCREEN_LENS_LANGS=eng+ben`.

You can also run it on any image: `screen-lens picture.png`.

## Install

```bash
./install.sh                                         # copies bin/screen-lens to ~/.local/bin
sudo apt install tesseract-ocr tesseract-ocr-ben tesseract-ocr-hin python3-pil gir1.2-gtk-4.0
```

The Page Down key is handled by the **Aux Mic Enhance** GNOME Shell extension
([Aux-Mic-Enhancer](https://github.com/atanucsejgec/Aux-Mic-Enhancer), folder `gnome-extension`), which takes the screenshot inside GNOME Shell, so
there is no permission prompt, and then starts `~/.local/bin/screen-lens`. On Wayland, log out and
back in after you update the extension.

## How it works

1. The extension saves a screenshot to `$XDG_RUNTIME_DIR` (memory, not disk), using `Shell.Screenshot`.
2. `screen-lens` (Python + GTK 4) shows it full screen at once, then runs Tesseract in the background.
   The image is scaled 2× and turned grey first, because small screen text is read better that way.
3. Each word's box from Tesseract's TSV output becomes a selectable area. The screenshot file is
   deleted as soon as it has been read.
