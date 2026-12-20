#!/bin/sh
# Installs Owly AirDrop for the current user: no root needed.
#
#   ./install.sh              install
#   ./install.sh --uninstall  remove it again
#
# It adds the app to your app menu, and "Send with AirDrop" to the right-click
# menu of Dolphin (KDE), Files/Nautilus (GNOME) and Nemo (Cinnamon).
# Owly itself (the `owly` command and owlyd) must be installed separately:
# https://github.com/t4t5/owly#install
set -eu

APP_ID=io.github.owly_gui.OwlyGui
HERE=$(cd "$(dirname "$0")" && pwd)
DATA=${XDG_DATA_HOME:-$HOME/.local/share}
BIN=$HOME/.local/bin
EXE=$BIN/owly-gui

APPS=$DATA/applications/$APP_ID.desktop
ICON=$DATA/icons/hicolor/scalable/apps/$APP_ID.svg
DOLPHIN=$DATA/kio/servicemenus/owly-gui-send.desktop
NAUTILUS="$DATA/nautilus/scripts/Send with AirDrop"
NEMO="$DATA/nemo/scripts/Send with AirDrop"

refresh() {
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database -q "$DATA/applications" 2>/dev/null || true
  command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$DATA/icons/hicolor" 2>/dev/null || true
}

if [ "${1:-}" = --uninstall ]; then
  rm -f "$EXE" "$APPS" "$ICON" "$DOLPHIN" "$NAUTILUS" "$NEMO"
  refresh
  echo "Owly AirDrop removed. (Your settings stay in ~/.config/owly-gui.)"
  exit 0
fi

# Python with GTK 4 is all it needs.
if ! python3 -c 'import gi; gi.require_version("Gtk", "4.0"); from gi.repository import Gtk' 2>/dev/null; then
  echo "Owly AirDrop needs Python with GTK 4. Install it with one of:"
  echo
  echo "  Debian/Ubuntu:  sudo apt install python3-gi gir1.2-gtk-4.0"
  echo "  Fedora:         sudo dnf install python3-gobject gtk4"
  echo "  Arch:           sudo pacman -S python-gobject gtk4"
  echo "  openSUSE:       sudo zypper install python3-gobject typelib-1_0-Gtk-4_0"
  echo
  echo "then run ./install.sh again."
  exit 1
fi

if ! python3 -c 'import gi; gi.require_foreign("cairo")' 2>/dev/null; then
  echo "Tip: for the radar and progress rings, also install Python's cairo bindings:"
  echo "  Debian/Ubuntu: sudo apt install python3-gi-cairo   Fedora: sudo dnf install python3-gobject"
  echo "  Arch: sudo pacman -S python-cairo                  openSUSE: sudo zypper install python3-gobject-cairo"
  echo
fi

mkdir -p "$BIN" "$(dirname "$APPS")" "$(dirname "$ICON")"
install -m 755 "$HERE/owly-gui" "$EXE"
install -m 644 "$HERE/data/owly-gui.svg" "$ICON"

cat > "$APPS" <<EOF
[Desktop Entry]
Type=Application
Name=AirDrop (Owly)
GenericName=AirDrop
Comment=Send and receive files with iPhones and Macs nearby
Exec=$EXE %F
Icon=$APP_ID
Terminal=false
Categories=Network;FileTransfer;GTK;
Keywords=airdrop;iphone;apple;share;send;files;owly;
StartupNotify=true
DBusActivatable=false
EOF

# Dolphin (KDE): Right-click > Send with AirDrop. Dolphin 6 wants it executable.
mkdir -p "$(dirname "$DOLPHIN")"
cat > "$DOLPHIN" <<EOF
[Desktop Entry]
Type=Service
MimeType=all/allfiles;
X-KDE-ServiceTypes=KonqPopupMenu/Plugin
Actions=send
X-KDE-Priority=TopLevel

[Desktop Action send]
Name=Send with AirDrop
Icon=$APP_ID
Exec=$EXE %F
EOF
chmod 755 "$DOLPHIN"

# Files/Nautilus (GNOME) and Nemo (Cinnamon): Right-click > Scripts.
for script in "$NAUTILUS" "$NEMO"; do
  mkdir -p "$(dirname "$script")"
  printf '#!/bin/sh\nexec "%s" "$@"\n' "$EXE" > "$script"
  chmod 755 "$script"
done

refresh

echo "Owly AirDrop is installed."
echo "  Open it from your app menu: \"AirDrop (Owly)\"."
echo "  Or right-click files > Send with AirDrop (in Files/Nautilus and Nemo: Scripts > Send with AirDrop)."
if ! command -v owly >/dev/null 2>&1; then
  echo
  echo "Note: the owly command isn't installed yet. Install Owly first:"
  echo "  https://github.com/t4t5/owly#install"
fi
