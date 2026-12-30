#!/bin/sh
set -e
MARKER="$HOME/.config/astra/first-run-done"; [ -f "$MARKER" ] && exit 0
mkdir -p "$HOME/.config/astra"
WALL="/usr/share/backgrounds/astra/astra-hill-sky.jpg"
k() { kwriteconfig6 "$@" 2>/dev/null || kwriteconfig5 "$@" 2>/dev/null || true; }
# Wallpaper, theme, icons, font
plasma-apply-wallpaperimage "$WALL" 2>/dev/null || true
plasma-apply-desktoptheme breeze-dark 2>/dev/null || true
plasma-apply-colorscheme BreezeDark 2>/dev/null || true
k --file kdeglobals --group Icons --key Theme breeze-dark
k --file kdeglobals --group General --key font "Inter,10,-1,5,50,0,0,0,0,0"
# Dolphin default file manager, Explorer-like
k --file kdeglobals --group General --key BrowserApplication firefox.desktop
xdg-mime default org.kde.dolphin.desktop inode/directory 2>/dev/null || true
k --file dolphinrc --group General --key ShowFullPath true
k --file dolphinrc --group General --key GlobalViewProps false
# Window behavior: snap, minimize/maximize/close right, blur
k --file kwinrc --group Windows --key BorderSnapZone 10
k --file kwinrc --group Windows --key WindowSnapZone 10
k --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnRight "IAX"
k --file kwinrc --group Plugins --key blurEnabled true
k --file kwinrc --group Plugins --key kwin4_effect_squashEnabled true
# Shortcuts Win+E/L/D/R via khotkeys defaults in package
touch "$MARKER"
command -v astra-welcome >/dev/null && astra-welcome &
# Centered panel + exe handling
plasma-apply-lookandfeel -a org.kde.breezedark.desktop 2>/dev/null || true
xdg-mime default com.usebottles.bottles.desktop application/x-ms-dos-executable 2>/dev/null || true
xdg-mime default com.usebottles.bottles.desktop application/x-msi 2>/dev/null || true
xdg-mime default org.kde.discover.desktop application/vnd.debian.binary-package 2>/dev/null || true
xdg-mime default org.kde.discover.desktop application/vnd.flatpak.ref 2>/dev/null || true
xdg-mime default org.kde.discover.desktop application/vnd.flatpak 2>/dev/null || true
xdg-mime default org.kde.ark.desktop application/x-compressed-tar 2>/dev/null || true
