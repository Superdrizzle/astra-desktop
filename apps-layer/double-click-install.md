# Double-click app install
Double-click in Dolphin installs:
- .exe/.msi -> Bottles/Wine installer wizard
- .deb -> Discover/QApt install prompt
- .AppImage -> make executable + add to Start menu (AppImageLauncher)
- .flatpakref -> Discover
- .zip with setup.exe -> extract + Bottles
Mime defaults set in first-run; packages: bottles, wine, discover,
appimagelauncher (or gearlever), kio-extras thumbnails.
Linux apps double-click: .deb, .AppImage, .flatpak/.flatpakref,
.snap (store prompt), .tar.gz/.tar.xz with install.sh (extract wizard),
.run/.bin installers (chmod +x prompt). All show Astra install dialog
with app name/icon, Install/Cancel, progress, Add to Start menu.
