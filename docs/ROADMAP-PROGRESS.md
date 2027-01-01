# Astra roadmap progress — sequential loop

Rule: implement ONE item → push → rebuild ISO/RAR → VM test → pass = next,
fail = fix + rebuild. Nothing marked done without VM evidence.

Baseline: run #8 VM-tested (autologin KDE, Bottles/Steam/Gear Lever, menu
waited for Enter, stock wallpaper). Run #9 fixes menu timeout/theme/lock;
retest download in progress 2027-01-01, no result yet.

## Phase 2 (v1)
- [~] 2.1 Layout + shortcuts + snap/taskbar — implemented 2027-01-01:
  shipped `astra-layout.js` in ISO (was repo-only), first-run applies once,
  centered Kickoff/icontasks grouping+launchers, Meta shortcuts
  (E/I/V/D/L/Tab/arrows tile, Meta+T tile editor, Meta+Shift+S capture),
  kwinrc snap/tiling. AWAITING rebuild + VM screenshot/shortcut test.
- [ ] 2.2 Theme/branding applied (wallpaper in run9, verify in VM)
- [ ] 2.3 Discover APT+Flathub, Astra Picks, one update view
- [ ] 2.4 Graphical updates + unattended security + fwupd GUI
- [ ] 2.5 Installer NVIDIA detection + Secure Boot guidance
- [ ] 2.6 astra-welcome full (network/defaults/accessibility/fingerprint/
      KDE Connect/import) — current welcome is info dialog only
- [ ] 2.7 System Settings Astra home / Fix & Reset entry
- [ ] 2.8 Astra Capture + clipboard/emoji defaults
- [ ] 2.9 Per-app mixer, pinned output, Bluetooth codec/battery

## Phase 3 lean/perf
- [ ] Package audit, service audit, publish numbers, smoke tests in CI
  (boot-speed work started: zstd squashfs, masked autostarts, BOOT-SPEED.md)

## Phase 5 feasible (v1.x)
- [ ] Troubleshooters, Add-a-Device, Display&Color, captions research,
      Recovery, Upgrade Assistant, sync/import expansion, compat labels

## Audit notes 2027-01-01
Done in ISO config: live autologin, NVIDIA, Wine/Bottles/Steam/Gear Lever
Flatpak preinstall, KDE Connect, fprintd, fwupd, Discover, PipeWire,
Orca/KMag, Timeshift, Astra Backup/Update/Driver/Game apps (dialog-level).
Not done: snap picker UI (tile editor shortcut only), Astra Picks,
welcome wizard steps, capture app, mixer pinning, installer guidance flow.
