#!/usr/bin/env bash
# Install Screen Lens for the current user: copies bin/screen-lens to ~/.local/bin.
# The Page Down key comes from the "Aux Mic Enhance" GNOME extension (https://github.com/atanucsejgec/Aux-Mic-Enhancer),
# which takes a screenshot and opens ~/.local/bin/screen-lens on it.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
say()  { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!! \033[0m %s\n' "$*"; }

mkdir -p "$HOME/.local/bin"
install -m 755 "$HERE/bin/screen-lens" "$HOME/.local/bin/screen-lens"
say "Installed ~/.local/bin/screen-lens"

need=()
command -v tesseract >/dev/null || need+=(tesseract-ocr)
python3 -c 'import PIL' 2>/dev/null || need+=(python3-pil)
python3 -c 'import gi; gi.require_version("Gtk","4.0")' 2>/dev/null || need+=(python3-gi gir1.2-gtk-4.0)
langs=$(tesseract --list-langs 2>/dev/null | tail -n +2 || true)
for l in eng ben hin; do grep -qx "$l" <<<"$langs" || need+=("tesseract-ocr-$l"); done
if [ ${#need[@]} -gt 0 ]; then
  warn "Missing packages. Install them with:"
  echo "    sudo apt install ${need[*]}"
else
  say "Tesseract with English, Bengali and Hindi is ready"
fi

# text to speech ("Listen") is optional
command -v ffplay >/dev/null || warn "Listen needs ffplay:  sudo apt install ffmpeg"
command -v edge-tts >/dev/null || [ -x "$HOME/.local/bin/edge-tts" ] || warn "Listen needs edge-tts:  uv tool install edge-tts"
