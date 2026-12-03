#!/usr/bin/env bash
# Install the Kanu setup from this repo onto this machine.
# Anything it would overwrite is backed up to ~/.dotfiles-backup/<timestamp>/ first.
set -euo pipefail
cd "$(dirname "$0")"
BK="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BK"

grep -vE '^\s*(#|$)' files.txt | while read -r p; do
    src="home/$p"; dst="$HOME/$p"
    if [[ -e "$dst" ]]; then mkdir -p "$BK/$(dirname "$p")"; cp -a "${dst%/}" "$BK/$(dirname "$p")/"; fi
    if [[ "$p" == */ ]]; then mkdir -p "$dst"; rsync -a "$src" "$dst"
    else mkdir -p "$(dirname "$dst")"; cp -p "$src" "$dst"; fi
    echo "installed ~/$p"
done
fc-cache -f "$HOME/.local/share/fonts" >/dev/null 2>&1 || true
git config core.hooksPath .githooks   # block commits that contain secrets

# --- KDE settings: point Konsole, the desktop and KWin at the Kanu themes ---
set_ini() {  # set_ini FILE GROUP KEY VALUE
    if command -v kwriteconfig6 >/dev/null; then kwriteconfig6 --file "$1" --group "$2" --key "$3" "$4"; return; fi
    python3 - "$HOME/.config/$1" "$2" "$3" "$4" <<'PY'
import sys, configparser
path, group, key, value = sys.argv[1:]
c = configparser.RawConfigParser(strict=False, interpolation=None, delimiters=("=",)); c.optionxform = str
c.read(path)
if not c.has_section(group): c.add_section(group)
c.set(group, key, value)
with open(path, "w") as f: c.write(f, space_around_delimiters=False)
PY
}
mkdir -p "$HOME/.config"
for f in konsolerc kdeglobals kwinrc; do [[ -e "$HOME/.config/$f" ]] && cp -p "$HOME/.config/$f" "$BK/" 2>/dev/null || true; done
set_ini konsolerc "Desktop Entry" DefaultProfile Kanu.profile
set_ini konsolerc UiSettings ColorScheme Kanu
set_ini kwinrc org.kde.kdecoration2 library org.kde.kwin.aurorae.v2
set_ini kwinrc org.kde.kdecoration2 theme __aurorae__svg__Kanu-Round
if command -v plasma-apply-colorscheme >/dev/null; then
    plasma-apply-colorscheme Kanu
else
    echo "note: apply the 'Kanu' scheme in System Settings > Colors & Themes > Colors"
    echo "      (then re-run this script: KDE regenerates the GTK colors and this restores the Kanu ones)"
fi
cp -p home/.config/gtk-3.0/colors.css "$HOME/.config/gtk-3.0/colors.css"
cp -p home/.config/gtk-4.0/colors.css "$HOME/.config/gtk-4.0/colors.css"
cp -p home/.config/gtk-4.0/gtk.css "$HOME/.config/gtk-4.0/gtk.css"
dbus-send --session --type=method_call --dest=org.kde.KWin /KWin org.kde.KWin.reconfigure 2>/dev/null || true

# Let Flatpak apps read the GTK colors
command -v flatpak >/dev/null && flatpak override --user --filesystem=xdg-config/gtk-3.0:ro --filesystem=xdg-config/gtk-4.0:ro || true

echo
echo "Done. Backups of replaced files: $BK"
echo "Needs: starship, fastfetch, neovim >= 0.11, git, make, gcc, node/npm, python3, unzip, curl."
echo "Open nvim once: lazy.nvim installs plugins, Mason installs language servers, Treesitter compiles parsers."
