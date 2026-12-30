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
# --- Windows-clone layout pass ---
# Desktop icons: Computer, Home, Trash (classic)
g org.nemo.desktop computer-icon-visible true
g org.nemo.desktop home-icon-visible true
g org.nemo.desktop trash-icon-visible true
g org.nemo.desktop network-icon-visible false
g org.nemo.desktop volumes-visible true
g org.cinnamon.desktop.background show-desktop-icons true
# File manager like Explorer: list/details, sidebar places, single window
g org.nemo.preferences default-folder-viewer "list-view"
g org.nemo.preferences show-hidden-files false
g org.nemo.preferences show-location-entry false
g org.nemo.preferences date-format "informal"
g org.nemo.window-state sidebar-width 200
g org.nemo.window-state start-with-sidebar true
# Taskbar: grouped windows, labels, clock right, show desktop far right
dconf write /org/cinnamon/applets/grouped-window-list@cinnamon.org/group-apps true 2>/dev/null || true
dconf write /org/cinnamon/applets/grouped-window-list@cinnamon.org/show-thumbnails true 2>/dev/null || true
dconf write /org/cinnamon/applets/calendar@cinnamon.org/use-custom-format false 2>/dev/null || true
dconf write /org/cinnamon/applets/calendar@cinnamon.org/show-events true 2>/dev/null || true
# Start menu: pinned left, categories, search, user avatar, power buttons
dconf write /org/cinnamon/applets/menu@cinnamon.org/show-category-icons true 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/show-application-icons true 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/show-places true 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/show-recents true 2>/dev/null || true
dconf write /org/cinnamon/applets/menu@cinnamon.org/search-box "'bottom'" 2>/dev/null || true
# Window snapping/tiling like Snap Layouts, drag edges, Super+arrows
g org.cinnamon.muffin edge-tiling true
g org.cinnamon.muffin overlay-key "Super_L"
g org.cinnamon.desktop.keybindings.wm push-tile-left "['<Super>Left']"
g org.cinnamon.desktop.keybindings.wm push-tile-right "['<Super>Right']"
g org.cinnamon.desktop.keybindings.wm push-tile-up "['<Super>Up']"
g org.cinnamon.desktop.keybindings.wm push-tile-down "['<Super>Down']"
g org.cinnamon.desktop.keybindings.wm maximize "['<Super>Up']"
g org.cinnamon.desktop.keybindings.wm minimize "['<Super>Down']"
# Familiar shortcuts: Win+E files, Win+L lock, Win+D desktop, Win+R run
g org.cinnamon.desktop.keybindings.custom-keybindings "['custom0','custom1','custom2','custom3']"
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom0/name "'Files'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom0/command "'nemo'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom0/binding "['<Super>e']" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom1/name "'Lock'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom1/command "'cinnamon-screensaver-command --lock'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom1/binding "['<Super>l']" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom2/name "'Show desktop'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom2/command "'wmctrl -k on'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom2/binding "['<Super>d']" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom3/name "'Run'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom3/command "'cinnamon-run-dialog'" 2>/dev/null || true
dconf write /org/cinnamon/desktop/keybindings/custom-keybindings/custom3/binding "['<Super>r']" 2>/dev/null || true
# Notifications bottom-right, sounds, hot corner off (Windows has none)
g org.cinnamon.desktop.notifications display-notifications true
g org.cinnamon hotcorner-enabled false
g org.cinnamon.desktop.sound event-sounds true
g org.cinnamon.desktop.sound login-sound true
# Mouse/touchpad Windows feel, double-click title maximize
g org.cinnamon.desktop.peripherals.mouse double-click 400
g org.cinnamon.desktop.wm.preferences action-double-click-titlebar "toggle-maximize"
g org.cinnamon.desktop.wm.preferences focus-mode "click"
g org.cinnamon.desktop.wm.preferences raise-on-click true
