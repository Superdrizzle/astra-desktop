# Astra Cinnamon Desktop

Cinnamon is Astra's desktop: classic Windows layout (bottom panel,
Start-style menu, system tray, window list) with Astra branding —
deep blue / sky cyan / Aero glass / Start green, Orbital Star logo,
hill-and-sky wallpaper. No window-pane marks.

## First launch
`desktop/first-run/astra-first-run.sh` runs once on first login
(autostart .desktop, marker `~/.config/astra/first-run-done`):
- applies Cinnamon panel/menu/theme settings via gsettings/dconf
- sets Astra wallpaper + lock screen
- pins browser, files, store, settings to panel
- opens Welcome (import from Windows, phone pairing, accessibility)
