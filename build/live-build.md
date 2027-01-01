# ISO build (live-build) — LIVE BOOT spec
Debian trixie, KDE Plasma, hybrid ISO (dd/balena/Rufus-DD to SD/USB, or copy to Ventoy).
Boot: straight to desktop, SDDM autologin user `astra`, NO installer autostart.
Preinstalled in squashfs: NVIDIA driver, firmware/microcode, Wine/Winetricks/DXVK/VKD3D,
Flatpak system apps Bottles + Gear Lever + Steam (hook 9998, build FAILS if missing),
all Astra apps (config/includes.chroot), Calamares available but not auto-started.
Removed from apt list (not in Debian trixie): bottles, appimagelauncher, howdy,
vkd3d-proton, steam-installer, mint-themes, neofetch -> Flatpak/replacements above.
Face unlock (Howdy) is the one gap with no Debian/Flatpak equivalent; fingerprint (fprintd) ships.

## Workflow changes required (.github/workflows/build-iso.yml, browser edit)
1. bootappend-live: `boot=live components quiet splash persistence username=astra hostname=astra`
   (remove `astra-installer=1`).
2. Delete generated astra-first-run/calamares autostart + flatpak first-run install
   (repo config/includes.chroot + config/hooks now provide them; workflow already copies both).
3. GRUB rename hook: `s/Live system/Astra Live/g` (not "Install Astra").
4. Critical-package gate: after package list built, fail if any of
   plasma-desktop sddm dolphin nvidia-driver wine flatpak live-boot missing from list;
   do not silently skip critical packages in dry-run pruning.
5. Keep multipart RAR `-v1900m` + sha256; release notes = docs/LIVE-BOOT-SD.md steps.

## Boot speed (docs/BOOT-SPEED.md)
Repo hook 9999 masks boot-blocking services/timers, pre-generates caches,
disables Baloo/Discover-notifier, volatile journal. Biggest remaining win
is workflow-only: add to `lb config`
`--chroot-squashfs-compression-type zstd --chroot-squashfs-compression-level 19`
(default is xz, slowest decompression from SD). Rebuild required for both.
