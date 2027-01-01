# Astra roadmap progress — sequential loop

Rule: implement ONE item → push → rebuild ISO/RAR → VM test → pass = next,
fail = fix + rebuild. Nothing marked done without VM evidence.

Baseline: run #8 VM-tested (autologin KDE, Bottles/Steam/Gear Lever, menu
waited for Enter, stock wallpaper).
Run #9 VM 2027-01-01: no-Enter auto-boot PASS (desktop ~600s TCG), but
stock KDE wallpaper, KDE Welcome still shown, panel left-aligned.
Run #10 VM 2027-01-01: RAR sha256 OK, no-Enter auto-boot PASS (Plymouth
by 60s, autologin desktop by 600s TCG), BUT panel still left-aligned
(not centered), wallpaper black (not Astra), KDE Welcome still shown —
2.1/2.2 FAIL, not done. Shortcut/tile key test did not complete (VM
process ended after 600s shot). Root cause: workflow deletes
astra-first-run* so layout/wallpaper script never ran; fix in tree:
astra-session-setup + plasma-welcome neutralization (hook 9999).
Spectacle was skipped in run #10 build (package name wrong for trixie);
fixed spectacle -> kde-spectacle in packages/astra-packages.list
(commit 8ce20b0). REBUILD REQUIRED (run #11) + VM retest before 2.1/2.2
or capture (Meta+Shift+S) can pass. Do not claim pass.

## Phase 2 (v1)
- [~] 2.1 Layout + shortcuts + snap/taskbar — implemented 2027-01-01:
  shipped `astra-layout.js` in ISO (was repo-only), first-run applies once,
  centered Kickoff/icontasks grouping+launchers, Meta shortcuts
  (E/I/V/D/L/Tab/arrows tile, Meta+T tile editor, Meta+Shift+S capture),
  kwinrc snap/tiling. Run #10 VM FAIL (see baseline); awaiting run #11 rebuild + VM screenshot/shortcut/tile test.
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
