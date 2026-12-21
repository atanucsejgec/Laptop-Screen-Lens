#!/usr/bin/env bash
# Build dist/Laptop-Screen-Lens.deb. Needs dpkg-deb, pip3, unzip and the internet (for edge-tts, which is
# not packaged by Ubuntu and is bundled unchanged under its own license).
set -euo pipefail
cd "$(dirname "$0")/.."
EDGE_TTS=7.4.2
VERSION=$(sed -n "s/^VERSION = '\(.*\)'$/\1/p" bin/screen-lens)
[ -n "$VERSION" ] || { echo "No VERSION in bin/screen-lens" >&2; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
root="$tmp/root"; doc="$root/usr/share/doc/laptop-screen-lens"; lib="$root/usr/lib/screen-lens"

install -Dm755 bin/screen-lens "$root/usr/bin/screen-lens"
install -Dm644 packaging/screen-lens.desktop "$root/usr/share/applications/screen-lens.desktop"
install -Dm644 packaging/screen-lens.svg "$root/usr/share/icons/hicolor/scalable/apps/screen-lens.svg"
install -Dm644 LICENSE "$doc/copyright"

pip3 download -q --no-deps --only-binary :all: -d "$tmp/wheel" "edge-tts==$EDGE_TTS"
unzip -q "$tmp"/wheel/edge_tts-*.whl -d "$tmp/edge"
install -d "$lib/python"
cp -r "$tmp/edge/edge_tts" "$lib/python/"
install -d "$doc/edge-tts"
cp "$tmp"/edge/edge_tts-*.dist-info/licenses/* "$doc/edge-tts/"
printf '\nThe package also contains edge-tts %s (https://github.com/rany2/edge-tts), unchanged, in\n/usr/lib/screen-lens/python, under LGPL-3.0-only and MIT: see the edge-tts folder next to this file.\n' \
  "$EDGE_TTS" >> "$doc/copyright"
cat > "$lib/edge-tts" <<'W'
#!/bin/sh
PYTHONPATH=/usr/lib/screen-lens/python exec /usr/bin/python3 -B -m edge_tts "$@"
W
chmod 755 "$lib/edge-tts"
chmod -R u=rwX,go=rX "$root"

mkdir "$root/DEBIAN"; chmod 755 "$root/DEBIAN"
cat > "$root/DEBIAN/control" <<C
Package: laptop-screen-lens
Version: $VERSION
Architecture: all
Maintainer: Atanu Biswas <154270931+atanucsejgec@users.noreply.github.com>
Section: utils
Priority: optional
Installed-Size: $(du -sk "$root/usr" | cut -f1)
Depends: python3 (>= 3.9), python3-gi, gir1.2-gtk-4.0 (>= 4.10), python3-pil, tesseract-ocr, tesseract-ocr-eng, tesseract-ocr-ben, tesseract-ocr-hin, ffmpeg, python3-aiohttp, python3-certifi, python3-tabulate, python3-typing-extensions
Homepage: https://github.com/atanucsejgec/Laptop-Screen-Lens
Description: Select, copy and listen to any text in a picture
 A Google Lens-style text picker for GNOME: reads the text in a screenshot or
 picture with Tesseract (English, Bengali, Hindi), lets you select and copy it,
 and reads it aloud with Microsoft's online voices.
C
mkdir -p dist
dpkg-deb --root-owner-group --build "$root" dist/Laptop-Screen-Lens.deb
