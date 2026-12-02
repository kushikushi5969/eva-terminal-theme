#!/bin/bash
# EVA terminal theme installer (macOS)
# Usage: ./install.sh <unit>    e.g. ./install.sh eva-02
#
# - lazygit : links the unit's config.yml into lazygit's config dir
# - Ghostty : links the unit's theme into ~/.config/ghostty/themes/
# - iTerm2 / Terminal.app : prints how to import (they can't be linked)
#
# Existing files are moved to <file>.bak.<timestamp> before linking.
# Existing symlinks (e.g. stale ones after moving the repo) are replaced without backup.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
UNIT="${1:-}"

if [ -z "$UNIT" ] || [ ! -d "$REPO/$UNIT" ]; then
  echo "Usage: $0 <unit>"
  echo "Available units:"
  for d in "$REPO"/eva-*/; do [ -d "$d" ] && echo "  $(basename "$d")"; done
  exit 1
fi

SRC="$REPO/$UNIT"
STAMP="$(date +%Y%m%d%H%M%S)"

link() {
  local src="$1" dst="$2"
  if [ ! -e "$src" ]; then
    echo "skip: $src not found"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok:   $dst (already linked)"
    return
  fi
  if [ -L "$dst" ]; then
    # A symlink holds no data (often a stale link after the repo moved): replace it
    echo "relink: $dst (was -> $(readlink "$dst"))"
    rm "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "$dst.bak.$STAMP"
    echo "backup: $dst -> $dst.bak.$STAMP"
  fi
  ln -s "$src" "$dst"
  echo "link: $dst -> $src"
}

# lazygit (macOS default config location)
link "$SRC/lazygit/config.yml" "$HOME/Library/Application Support/lazygit/config.yml"

# Ghostty theme
link "$SRC/ghostty/$UNIT" "$HOME/.config/ghostty/themes/$UNIT"

echo
echo "Next steps:"
echo "  Ghostty  : add 'theme = $UNIT' to your Ghostty config, then reload (Cmd+Shift+,)"
[ -f "$SRC/iterm2/$UNIT.itermcolors" ] && \
  echo "  iTerm2   : open \"$SRC/iterm2/$UNIT.itermcolors\" to import, then pick it in Settings > Profiles > Colors > Color Presets"
[ -f "$SRC/terminal_mac/$UNIT.terminal" ] && \
  echo "  Terminal : open \"$SRC/terminal_mac/$UNIT.terminal\" to import the profile"
exit 0
