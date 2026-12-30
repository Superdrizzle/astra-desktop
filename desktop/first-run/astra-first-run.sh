#!/bin/sh
# Astra first-run: apply branding + classic layout once.
set -e
MARKER="$HOME/.config/astra/first-run-done"
[ -f "$MARKER" ] && exit 0
mkdir -p "$HOME/.config/astra"
WALL="/usr/share/backgrounds/astra/astra-hill-sky.jpg"
[ -f "$WALL" ] || WALL="$(dirname "$0")/../../wallpapers/astra-hill-sky.jpg"
g() { gsettings set "$@" 2>/dev/null || true; }
# Wallpaper + lock screen (classic hill/sky)
g org.cinnamon.desktop.background picture-uri "file://$WALL"
g org.cinnamon.desktop.background picture-options "zoom"
g org.cinnamon.desktop.screensaver picture-uri "file://$WALL"
# Theme: Astra glass (Mint-Y based, blue/green accents)
g org.cinnamon.desktop.interface gtk-theme "Mint-Y-Blue"
g org.cinnamon.desktop.interface icon-theme "Mint-Y-Blue"
g org.cinnamon.desktop.interface cursor-theme "Bibata-Modern-Classic"
g org.cinnamon.theme name "Mint-Y-Dark-Blue"
g org.cinnamon.desktop.interface font-name "Inter 10"
# Classic Windows layout: bottom panel, menu left, tray right
g org.cinnamon panels-enabled "['1:0:bottom']"
g org.cinnamon panel-zone-icon-sizes '[{"panelId":1,"left":24,"center":0,"right":16}]'
g org.cinnamon panel-zone-symbolic-icon-sizes '[{"panelId":1,"left":24,"center":0,"right":16}]'
g org.cinnamon enabled-applets "['panel1:left:0:menu@cinnamon.org:0','panel1:left:1:grouped-window-list@cinnamon.org:1','panel1:right:0:systray@cinnamon.org:2','panel1:right:1:xapp-status@cinnamon.org:3','panel1:right:2:notifications@cinnamon.org:4','panel1:right:3:network@cinnamon.org:5','panel1:right:4:sound@cinnamon.org:6','panel1:right:5:power@cinnamon.org:7','panel1:right:6:calendar@cinnamon.org:8','panel1:right:7:show-desktop@cinnamon.org:9']"
# Menu: Astra name + Orbital Star icon, search first
dconf write /org/cinnamon/applets/menu@cinnamon.org/menu-label "'Astra'" 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/menu-icon "'astra-start'" 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/enable-autoscroll false 2>/dev/null || true
# Window behavior: snap, Alt-Tab thumbnails, minimize animation
g org.cinnamon.desktop.wm.preferences button-layout "menu:minimize,maximize,close"
g org.cinnamon alttab-switcher-style "thumbnails"
g org.cinnamon.desktop.interface clock-show-date true
# Pinned apps: browser, files, store, settings
dconf write /org/cinnamon/applets/grouped-window-list@cinnamon.org/pinned-apps "['firefox.desktop','nemo.desktop','org.gnome.Software.desktop','cinnamon-settings.desktop']" 2>/dev/null || true
touch "$MARKER"
# Welcome on first launch
command -v astra-welcome >/dev/null && astra-welcome &
exit 0
