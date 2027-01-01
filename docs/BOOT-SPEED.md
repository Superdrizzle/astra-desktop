# Why Astra Live boots slow — ranked causes + fixes

Measured from config, not yet from a timed VM/device boot. Verify on the
next build with: `systemd-analyze`, `systemd-analyze blame`,
`systemd-analyze critical-chain`, and removing `quiet splash` once.

## Ranked causes

1. **Squashfs compression defaults to xz (workflow).** `lb config` in
   `.github/workflows/build-iso.yml` sets no
   `--chroot-squashfs-compression-type`, and live-build's default is xz —
   the slowest decompressor. Every file read at boot (KDE, SDDM, NVIDIA,
   Wine, Flatpak runtimes) is xz-decompressed from SD. Fix (workflow):
   `--chroot-squashfs-compression-type zstd
   --chroot-squashfs-compression-level 19` — similar size, several times
   faster decompression. lz4 decompresses fastest but makes the ISO much
   bigger, so more SD reads; zstd is the sweet spot. **Needs rebuild.**
2. **Huge image on SD.** `--apt-recommends true` plus LibreOffice, GIMP,
   Thunderbird, Wine+mono, virt-manager/qemu/libvirt, ClamAV, Calamares
   and Flatpak Bottles/Gear Lever/Steam runtimes = ~5 GB ISO. Live boot is
   thousands of random squashfs reads; SD random-read speed (and Ventoy's
   extra layer/fragmentation vs a DD-written card) dominates. An A2/UHS-I
   card in a USB3 reader, DD-written, is the fastest option. Do not trim
   Caitlyn's software to fix this; fix compression + services first.
3. **Everything autostarts.** Hook 9997 enabled `clamav-daemon` (loads
   ~1 GB signatures); package defaults also start cups/samba/libvirtd/
   ModemManager/packagekit/fwupd/bluetooth, and apt-daily/unattended/
   man-db/fwupd-refresh/snapper timers all look "overdue" on a live
   system and fire at once. `NetworkManager-wait-online` can stall boot
   for its full timeout. Fixed in repo: hook
   `9999-astra-boot-speed.hook.chroot` masks/disables these for live boot
   (software stays installed, on-demand/manual start still works;
   `clamscan` still works, the daemon does not autostart).
4. **First-boot cache generation.** Font/icon/mime/desktop/schema caches
   were generated on first live boot through squashfs. Hook 9999 now
   pre-generates them at build time and clears apt lists/cache (smaller
   squashfs; Update Center/Discover refresh when opened).
5. **KDE Baloo indexing + Discover notifier** scan at login. Disabled via
   `/etc/skel/.config/baloofilerc` and an autostart override.
6. **Journal + 90 s systemd timeouts** on a RAM/SD overlay. Journal is now
   volatile/64 MB; default start/stop timeouts 45 s/30 s.
7. **NVIDIA DKMS.** Module should be prebuilt in the squashfs; hook 9999
   verifies `/lib/modules/*/updates/dkms/nvidia*.ko*` and only then masks
   `dkms.service`. If the build log warns it is missing, first boot
   rebuilds it — that alone can look like a multi-minute hang.
8. **`persistence` boot parameter** makes live-boot scan every device/
   partition for a persistence label each boot. Usually seconds, worse
   with many USB devices. Kept for the documented auto-persistence; drop
   it from bootappend if blame shows live-boot scanning is slow.
9. **Plymouth `quiet splash`** hides progress and `plymouth-quit-wait`
   can add delay (now masked). Removing `splash` is a workflow option.
10. **Firmware/microcode breadth** (all firmware-* + intel/amd microcode)
    makes initramfs big to load from SD. Kept for hardware coverage.

## Already fine
SDDM autologin (no login wait), no installer autostart, Flatpaks
preinstalled in squashfs (no first-boot download), AppArmor (fast, kept),
power-profiles-daemon (kept).

## Not done / needs a decision
- Workflow compression change (item 1) — biggest single win, rebuild.
- `--apt-recommends false` would shrink the ISO a lot but risks missing
  Plasma/app pieces; only with a VM core-path test.
- `toram` boot option copies the whole squashfs to RAM: slow start,
  fast afterwards. Offer as a second GRUB entry, not default.

## VM test run8 ISO (2027-01-01, QEMU TCG no KVM, 2GB, CD-ROM)
SHA OK. UEFI+BIOS both reach "Astra Live" menu but **menu had no timeout
and waited forever for Enter** — fixed by
`config/hooks/normal/9998-astra-boot-timeout.hook.binary` (GRUB 3s,
isolinux 3s). After Enter: Plymouth (Debian branding) ~90s, desktop
taskbar 580s total, KDE Welcome 641s, then idle lock screen — lock
disabled via skel `kscreenlockerrc`, KDE Welcome autostart hidden.
TCG times are NOT real-hardware times.
`systemd-analyze`: 46s kernel + 3m41s userspace = 4m28s.
Blame: live-config 2m05s, console-setup 1m02s, ldconfig 1m00s,
clamav-freshclam-once 45s (FAILED), dev-sr0 45s, dev-loop0 31s,
ufw 29s, accounts-daemon 11s. Now masked: clamav-freshclam-once,
ldconfig (cache pre-generated in hook). live-config/console-setup are
required live setup — main remaining cost on slow SD.
Failed units: clamav-freshclam-once, nvidia-persistenced (no GPU in VM).
Flatpaks verified: Bottles 67.13, Steam, Gear Lever. nvidia-smi present.
Desktop is stock Debian/KDE wallpaper+Welcome, no Astra theme applied.
**Rebuild required** for timeout/mask/lock fixes.

## VM test run9 ISO (2027-01-01, QEMU TCG no KVM, 2GB, CD-ROM, UEFI, NO Enter)
SHA OK (c26ddee7…). GRUB menu auto-executed (countdown 0s by 15s shot,
kernel black by 30s) — 3s timeout fix VERIFIED, no user help needed.
Menu still titled "Debian GNU/Linux 13" with invisible entries (theme).
Plymouth 90-240s, black+cursor 300-540s, desktop+taskbar by 600s.
systemd-analyze: 50.1s kernel + 2m58.9s userspace = 3m49s (run8: 4m28s).
Blame: live-config 2m00s, console-setup 56s, dev-sr0 50s, dev-loop0 35s,
ufw 29s, accounts-daemon 13s. ldconfig/clamav gone from blame (masks work).
Failed: nvidia-persistenced only (no GPU in VM).
BUG: desktop stock purple KDE wallpaper + KDE Welcome, no Astra theme.
Cause: workflow rm astra-first-run* deleted repo wallpaper script +
autostart; plasma-welcome ignored Hidden=true. Wallpaper file itself
shipped (457822 bytes). Fix: script renamed astra-session-setup +
autostart, hook neutralizes plasma-welcome binary. Rebuild + retest owed.
