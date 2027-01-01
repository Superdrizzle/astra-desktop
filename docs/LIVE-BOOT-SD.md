# Astra Live — unrar, put it on an SD card / USB, boot

Astra Live boots straight to the KDE desktop. No login, no installer prompt,
no downloads, no setup. Live user `astra` auto-logs in. NVIDIA driver, Wine,
Bottles, Gear Lever (AppImages), Steam, Lutris, DXVK/VKD3D and all Astra apps
are preinstalled inside the image.

## 1. Unrar
Download all `astra-desktop-amd64.part*.rar` parts into one folder. Open
`part1` with WinRAR or 7-Zip and extract `astra-desktop-amd64.iso`.
Verify: `sha256sum -c astra-desktop-amd64.iso.sha256` (optional).

## 2. Put it on the card — pick ONE
**A. Ventoy (simplest, copy the file):** install Ventoy once on the SD/USB
(ventoy.net), then simply copy `astra-desktop-amd64.iso` onto it. Boot, pick Astra.
**B. Write the image:** balenaEtcher or Rufus (choose **DD mode**) select the ISO
and the SD/USB, write. Linux: `sudo dd if=astra-desktop-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync`
(replace sdX — this erases that card).
Just copying the ISO onto a normal FAT32 card will NOT boot — use A or B.

## 3. Boot
Restart, open the boot menu (often F12/F8/Esc/Del), choose the SD/USB
(UEFI entry if shown). Astra loads to the desktop by itself.
Note: some laptops cannot boot from their built-in SD slot at all (firmware
limit, not Astra) — use a USB card reader or USB stick then. Secure Boot may
need to be off for the NVIDIA driver to load.

## Persistence (optional, keep files/settings)
Live sessions forget changes on reboot unless persistence is set up. With
Ventoy, add a persistence image; or create a second partition labelled
`persistence` containing `persistence.conf` with the line `/ union`.
Astra boots with the `persistence` parameter and uses it automatically if present.

## Install (optional)
Calamares is included but never auto-starts. Run "Install Astra" only if you
want Astra on the internal drive.
