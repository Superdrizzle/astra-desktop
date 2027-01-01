# Astra

![Astra](docs/branding/banner.jpg)

**A Debian-based desktop that feels familiar from the first click: Windows-like where it helps, cleaner and leaner everywhere else.**

> **Status:** Live-boot ISO: unrar, write/copy to SD or USB, boot straight to the desktop (autologin, NVIDIA + all apps preinstalled, no installer prompt). See [docs/LIVE-BOOT-SD.md](docs/LIVE-BOOT-SD.md).
> **Name:** "Astra" is a working title and can be changed before release.

Astra is a remix of Debian for people who want the familiar parts of Windows without the baggage: no ads, no forced accounts, no telemetry, no preinstalled bloat, and no surprises. It keeps the parts users rely on every day, such as the Start menu, taskbar, system tray, file manager, settings hub, and a store where installing an app takes one click. Underneath, it is standard Debian.

Astra is **not** a Windows clone. It does not use Microsoft code, icons, fonts, or other assets, and it is not affiliated with Microsoft or Debian.

---

## Why this exists

Switching to Linux should not require relearning how to open an app, find a file, or install software. At the same time, a familiar interface should not mean copying Windows' bloat, advertising, or resource usage.

Astra combines three things:

- **Debian stable** for reliability, security updates, and a huge package archive.
- **KDE Plasma** for a modern, flexible, Windows-familiar desktop.
- **A deliberately small set of opinionated defaults** so the system is useful immediately and stays out of the way.

---

## Desktop: KDE Plasma

Astra uses **KDE Plasma** for the classic Windows layout — bottom panel, Start-style menu, system tray, grouped window list — branded deep blue / sky cyan / Aero glass / Start green with the Orbital Star logo and hill-and-sky wallpaper. First launch runs `desktop/first-run/astra-first-run.sh` once to apply the branding, pins and Welcome.

## Windows functionality

**Wine preinstalled** (Wine + Winetricks + Bottles + DXVK) so many Windows apps run out of the box, plus Samba/NTFS/exFAT, Remote Desktop (Remmina), Phone Link-style KDE Connect, Timeshift System Restore, printer/scanner support, Calibri/Cambria-metric fonts and 7-Zip/RAR. Full list: `packages/windows-compat.md`.

## Goals for v1

- Install from one live ISO with a graphical installer.
- Boot to a clean, Windows-familiar desktop: bottom taskbar, Start menu, system tray, search, quick settings, and window snapping.
- Install popular applications by clicking an icon, using Discover backed by Debian APT repositories and Flatpak/Flathub.
- Update the system graphically. Security updates install automatically.
- Provide a curated set of default apps: browser, email, office suite, file manager, PDF viewer, image viewer, screenshot tool, media player, and archive manager.
- Close the highest-impact Windows-vs-Linux integration gaps where practical in v1: fingerprint sign-in, phone pairing, taskbar and snap-layout polish, a curated one-click store, driver and firmware updates, a per-app audio mixer, a unified capture tool, first-run accessibility setup, and a switch-from-Windows import wizard.
- Ship an **NVIDIA edition** that includes Debian's packaged proprietary NVIDIA driver offline, so supported NVIDIA GPUs work without a terminal or a first-boot download.
- Stay lean: no telemetry, no ads, no sponsored tiles, no account requirement, no unused background services, and no Flatpak runtimes installed until an app needs them.
- Remain standard Debian underneath: APT, Flatpak, normal system directories, and no lock-in. Users can remove Astra's defaults and keep using Debian normally.

The full 15-item gap analysis is in [15 things Windows does well and how Astra responds](#15-things-windows-does-well-and-how-astra-responds). Only items marked `v1` are promised for the first release; `v1.x` items are planned follow-ups.

---

## Non-goals for v1

- Running every Windows program or game. Optional Wine/Bottles support will be installable from the app center, but compatibility is not guaranteed.
- Delivering all 15 gap-closing features in the first release. Features marked `v1.x` are explicitly deferred.
- Full enterprise management parity (Active Directory, Group Policy, Intune) in v1.
- Pixel-for-pixel copying of Windows. We want familiarity, not a counterfeit.
- Building a new desktop environment, package manager, kernel, or installer engine from scratch.
- Replacing Debian's package management with a custom app format.
- Windows-style preinstalled "partner" apps, trials, or upsells.
- Server, mobile, or immutable/atomic editions. Those can be evaluated later.

---

## What "Windows-like" means in practice

| Windows habit | Astra implementation | Notes |
| --- | --- | --- |
| Start menu | KDE Plasma Kickoff menu | Windows-like layout, search, pinned and recent apps |
| Taskbar and system tray | KDE Plasma panel | Bottom of screen, centered app icons, jump lists, badges, and progress where supported |
| Search | KRunner | Apps, settings, files, calculator, and web search |
| Task View | KDE Plasma Overview | Virtual desktops and window overview |
| Snap Layouts | KWin tiling + Astra snap-layout picker | Hover-to-snap layout picker, tiling layouts, and keyboard shortcuts |
| Quick Settings / Action Center | KDE Plasma Quick Settings | Wi-Fi, Bluetooth, audio, brightness, night light, Do Not Disturb |
| Notifications | KDE Plasma notifications | Native notification history and per-app controls |
| File Explorer | Dolphin | Sidebar with Home, Desktop, Downloads, drives, and network |
| Control Panel / Settings | System Settings + Astra troubleshooters | One searchable settings hub plus guided diagnostics |
| Microsoft Store | Discover + APT + Flatpak + Astra Picks | Click-to-install, source labels, verified publishers where available, permissions, and updates |
| Windows Update | Discover update notifier + `unattended-upgrades` + fwupd | Security updates automatic; firmware updates and device status in the GUI |
| Snipping Tool | Astra Capture (Spectacle core) | Screenshot and screen recording, annotate, OCR when available, save/copy/share |
| Clipboard history | KDE Plasma clipboard + emoji picker | Clipboard history and emoji picker, enabled by default with low overhead |
| Default browser / mail / office | Firefox, Thunderbird, LibreOffice | OnlyOffice available from the app center |
| Terminal | Konsole | Available, but never required for normal use |

The exact configuration will live in versioned KDE Plasma profiles and a small set of Astra packages, not in a pile of manual tweaks.

The table above covers everyday interface habits. The next section covers the deeper platform gaps that make Windows feel more "finished" to many users.

---

## 15 things Windows does well and how Astra responds

Windows' advantage is rarely that Linux has no equivalent at all. It is that the Windows version usually comes from one vendor, is enabled by default, and is wired into the rest of the operating system. This list names the 15 gaps Astra considers most worth closing and states honestly how far we intend to go.

**Only items marked `v1` are promised for the first release. `v1.x` items are planned follow-ups. `partial` items will never reach full parity and will be labeled clearly.**

| # | Feature Windows does well | The usual Linux gap | How Astra responds | Target |
| --- | --- | --- | --- | --- |
| 1 | **Windows Hello sign-in.** One gesture for face, fingerprint, PIN, security keys, and passkeys across login, UAC, apps, and websites. | `fprintd`, Howdy, PAM, and browser passkeys exist, but enrollment, lock screen, `sudo`/polkit prompts, and app support are stitched together per distro. Face unlock is not standard. | Guide fingerprint enrollment during first run. Wire `fprintd` through PAM for login, lock screen, `sudo`, and polkit where supported. Support PIN and passkeys. Add IR face unlock only after hardware validation. Password fallback always works. | `v1` fingerprint, PIN, passkeys; `v1.x` face unlock |
| 2 | **Phone Link.** Calls, texts, notifications, photos, screen mirroring, and clipboard between PC and phone. | KDE Connect and GSConnect are strong for notifications, files, clipboard, and remote input, but setup is manual. iPhone support, calling, and screen mirroring are limited or absent. | Preinstall KDE Connect with guided pairing in first run. Add optional Android screen mirroring and messaging helpers. State iPhone limitations up front. No vendor phone clouds or phone-home services. | `v1` core pairing; `v1.x` calling, messaging, mirroring |
| 3 | **Snap Layouts and taskbar polish.** Hover the maximize button for layouts, grouped taskbar buttons, jump lists, badges, progress, and tab previews. | KWin tiling and Overview are powerful, but KDE Plasma does not put layout choices where Windows users look for them. Taskbar details depend on the app and are not consistently surfaced. | Build a hover-to-snap layout picker with KWin/KDE Plasma. Ship sensible tiling shortcuts. Configure taskbar grouping, jump lists, badges, and progress where apps support them. | `v1` |
| 4 | **One Settings app with search and troubleshooters.** A single hub for system, devices, network, accounts, privacy, updates, and guided fixes. | KDE Plasma System Settings is searchable, but disks, boot, drivers, networking, printers, and repairs spill into separate tools. Diagnostics are scattered and terminal-heavy. | Make System Settings the single entry point and add a Astra "Fix & Reset" page for common audio, network, display, Bluetooth, printer, and NVIDIA problems. Every guided fix explains what it changes and can produce a shareable support report. | `v1` unified entry point; `v1.x` full set of troubleshooters |
| 5 | **Store plus winget.** One trusted place to find, install, update, and remove apps, with publisher identity and source clarity. | APT, Flatpak, Snap, AppImage, vendor `.deb` files, and shell scripts fragment discovery. Discover can use APT and Flatpak, but curation, permissions, and trust signals are not newcomer-friendly by default. | Configure Discover with Debian APT and Flathub, verified-publisher badges where available, clear source labels, permission summaries, one update view, and an editor-curated "Astra Picks" list. No paid placement. | `v1` |
| 6 | **Drivers, firmware, and device setup.** Windows Update and "Add a device" cover graphics, Wi-Fi, printers, scanners, and common peripherals. | The Linux kernel and fwupd cover a lot, but NVIDIA, the newest Wi-Fi/printers/scanners, vendor firmware, and peripherals often need separate downloads or manual configuration. LVFS vendor coverage varies. | Ship the NVIDIA edition, surface fwupd/LVFS firmware updates in the GUI, detect hardware during install, and add one "Add a Device" wizard for printers, scanners, Bluetooth, and controllers. Be explicit when hardware is unsupported. | `v1` NVIDIA and firmware updates; `v1.x` device wizard |
| 7 | **Touch, pen, and precision touchpad.** Consistent gestures, palm rejection, pen buttons, calibration, and per-device settings. | Wayland and libinput are capable, but behavior depends on hardware, settings live in different places, and gesture or pen configuration is not consistently exposed. | One Input Devices page for touchpad, touchscreen, and pen; gesture bindings; calibration and test area; disable touchpad while typing; a published hardware test matrix. | `v1.x` |
| 8 | **HDR, color, and multi-monitor displays.** HDR calibration, per-monitor profiles, night light, VRR, mixed-DPI scaling, and per-app GPU choice in one place. | KDE Plasma 6 has made major progress, but HDR and color workflows are less consistent, calibration tools are separate, and mixed-DPI or multi-monitor behavior still has edge cases. | Add a Display & Color page with safe previews and auto-revert for HDR/VRR, ICC profile installation, mixed-DPI presets, and per-app GPU selection where the driver stack supports it. Nothing is enabled unless the hardware reports support. | `v1.x` |
| 9 | **Audio and Bluetooth that just work.** Per-app volume mixer, obvious output switching, Bluetooth headset controls, battery status, and stable reconnects. | PipeWire and WirePlumber are capable, but settings are split across tools, per-app routing is not front and center, and Bluetooth headset switching can still be flaky. | Put a per-app mixer and pinned output switcher in Quick Settings, save device routing rules, show Bluetooth codec and battery information, and publish a headset/headphone test matrix. Spatial audio is not a v1 promise. | `v1` |
| 10 | **Built-in accessibility.** Narrator, Magnifier, Voice Access, Live Captions, high-contrast themes, keyboard navigation, and guided first-run setup. | Orca, KMag, Onboard, speech-dispatcher, and KDE Plasma accessibility settings exist, but discovery, first-run setup, and system-wide captions or voice control are weaker or absent. | Put an Accessibility page in first-run setup, make magnifier, high contrast, and sticky keys one-click, provide Orca onboarding, and investigate open system-wide captions and dictation. Test with actual assistive-technology users. | `v1` basics; `v1.x` research on live captions and voice control |
| 11 | **Snipping Tool, clipboard history, emoji, and sharing.** One capture flow with annotation, OCR, copy/save/share, plus Win+V and emoji shortcuts. | Spectacle, Klipper, emoji pickers, and KDE Connect cover pieces, but they are separate, and OCR, capture, and sharing are not one obvious flow. | Ship Astra Capture, built on Spectacle where possible, for region/window/screen capture and recording, annotation, OCR when available, and save/copy/share. Bind familiar shortcuts. Enable clipboard history and emoji picker by default with low overhead. | `v1` |
| 12 | **Reset this PC, Startup Repair, and System Restore.** A guided way to keep files or wipe everything, roll back, and repair boot problems. | Linux recovery is a toolkit: live USB, Timeshift, Btrfs snapshots, and `chroot`. Snapshots are not configured by default on Debian, and there is no single guided reset flow. | Build Astra Recovery: keep-files or clean reset, snapshot rollback, bootloader repair, and recovery-USB creation, with a GRUB recovery entry. Offer Btrfs snapshots as an install-time option and test every restore path before shipping. | `v1.x` |
| 13 | **Seamless in-place upgrades.** Move to the next OS release with compatibility checks and a clear rollback window. | Debian stable upgrades work but are manual and infrequent. Third-party repositories, NVIDIA DKMS, Flatpaks, and configs can break, and rollback is not automatic. | Build an Upgrade Assistant that checks disk space, repositories, drivers, Flatpaks, and pending updates; takes a snapshot when possible; runs a post-upgrade health check; and documents rollback. Follow Debian stable releases rather than inventing a faster cadence. | `v1.x`, after the first stable Astra release |
| 14 | **Windows app and game compatibility.** Decades of Win32 software, DirectX, and titles with kernel anti-cheat. | Wine/Proton, Bottles, Steam, and VMs cover a lot, but kernel anti-cheat, DRM, UWP, some Adobe/Office/vendor tools, and many titles do not work reliably. There is no compatibility guarantee. | Offer Wine/Bottles and Steam/Proton as optional app-center installs with honest compatibility labels, plus a documented VM path for unsupported software. No anti-cheat workarounds or DRM circumvention. Astra will never advertise itself as Windows-compatible. | `partial`, optional |
| 15 | **Account sync, Windows Backup, and PC migration.** Settings follow the user, OneDrive is in File Explorer, and a new PC can restore files and preferences. | Linux has no OS-level settings sync, cloud storage needs separate clients, and moving from Windows is mostly manual file copying plus browser exports. | Ship an "Import from Windows" wizard for files, browser bookmarks and passwords via export, wallpaper, and app suggestions. Provide optional end-to-end-encrypted settings sync using self-hostable storage, with no Astra account required. Offer OneDrive through a third-party client in the app center. | `v1` migration wizard; `v1.x` optional sync |

---

## NVIDIA out of the box

**Short answer: yes, this is possible with a custom Debian image. Official Debian live images do not preload the proprietary NVIDIA driver, so Astra will build its own NVIDIA edition.**

Debian already packages the proprietary NVIDIA driver and firmware in its `non-free` and `non-free-firmware` archive areas. Astra can include those packages on the ISO, so the live session and the installed system both use the NVIDIA driver without downloading anything.

Two build profiles are planned:

| Profile | Intended hardware | Graphics stack | Notes |
| --- | --- | --- | --- |
| **Standard** | Intel, AMD, and NVIDIA via open-source Nouveau | Open-source drivers + firmware | Smaller image; NVIDIA driver can be added later from the app center |
| **NVIDIA** | NVIDIA GPUs | Debian's packaged `nvidia-driver`, firmware, and `nvidia-settings` | Works offline; larger image because of the proprietary driver |

Decisions for the NVIDIA edition:

- Use **Debian's packaged driver**, not a vendor installer downloaded at first boot.
- Detect NVIDIA hardware during install and configure the correct packages, kernel module, and initramfs.
- Support hybrid laptops with PRIME render offload where the hardware and driver allow it.
- Handle Secure Boot properly. DKMS kernel modules must be signed and enrolled, and the installer must explain or automate that step.
- Document GPU support honestly. Very new GPUs may need a newer driver from Debian backports or NVIDIA's own repository; very old GPUs may require a legacy driver branch.
- Keep the Standard edition fully usable without proprietary graphics drivers.

If one universal image with reliable hardware detection proves practical in testing, the two editions can be merged. Until then, separate images are simpler and more reliable.

---

## Design principles

1. **Familiar, not fake.** Copy the interaction patterns people already know, with original Astra branding, icons, and artwork.
2. **Configure upstream first.** Use KDE Plasma's own settings and packages. Fork or patch only when upstream cannot do the job.
3. **Lean by default, capable on demand.** Ship what a typical user needs on day one. Let everything else be one click away.
4. **No monetized attention.** No telemetry, ads, sponsored placements, or default-search kickbacks.
5. **One obvious way to do common things.** Install apps in Discover, update in Discover, connect to Wi-Fi from Quick Settings, change settings in System Settings.
6. **Standard Debian underneath.** A user should be able to run `apt`, install any Debian package, use Flatpak, and leave Astra without breaking their system.
7. **Measure before claiming "faster."** Performance targets are tested on reference hardware and published with each release.
8. **Legal hygiene.** No Microsoft assets, fonts, logos, or trade dress. Include NVIDIA's license notices in the NVIDIA image. Call the project "based on Debian," not "Debian."

---

## Planned architecture

| Layer | Choice | Why |
| --- | --- | --- |
| Base | Debian 13 "Trixie" stable, amd64 | Predictable, well-tested, long support window; revisit each Debian stable release |
| Desktop | KDE Plasma 6 on Wayland, X11 fallback available | Closest upstream fit for a Windows-familiar layout; strong multi-monitor and tiling support |
| Installer | Calamares or Debian Installer (decision pending) | Needs graphical install, NVIDIA detection, and Secure Boot support |
| Image build | Debian `live-build` with versioned profiles | Debian-native, scriptable, reproducible builds are a goal |
| App installation | Discover + APT + Flatpak (Flathub) | One-click graphical installs without inventing another package format |
| Updates | APT + Flatpak, security updates automatic | Familiar update flow; no custom update daemon |
| NVIDIA | Separate `nvidia` build profile | Proprietary driver included offline; standard profile stays clean |
| Sign-in | `fprintd` + PAM + KDE lock screen; browser passkeys; IR face unlock research | Closes the Windows Hello gap without a custom authentication stack |
| Devices and firmware | fwupd/LVFS, CUPS, SANE, BlueZ, libinput | Uses mature Linux plumbing behind a simpler GUI |
| Capture and clipboard | Astra Capture on a Spectacle core; KDE Plasma clipboard and emoji picker | One coherent capture flow instead of four disconnected utilities |
| Recovery and upgrades | Astra Recovery + Timeshift/Btrfs snapshots + Upgrade Assistant | Makes rollback and reset a guided workflow rather than a toolkit |
| Phone and migration | KDE Connect + Astra import wizard; optional self-hosted settings sync | Closes the Phone Link and PC-migration gaps without a Astra account |
| Branding | Original Astra theme, icons, wallpaper, and sounds | Clean and modern, inspired by familiar desktop conventions without copying |
| Windows app support | Bottles/Wine available in the app center | Optional, clearly labeled, never required for the core system |

### Planned Astra-specific components

Most of the work is configuration of existing Debian and KDE packages. The Astra-specific pieces are kept deliberately small:

- **`astra-welcome`** — first-run setup: network, defaults, optional Flathub, accessibility basics, fingerprint enrollment, KDE Connect pairing, and "Import from Windows" (features 1, 2, 4, 5, 10, 15).
- **`astra-theme`** — original icons, wallpaper, sounds, login screen, and KDE Plasma defaults.
- **`astra-capture`** — screenshot and recording, annotation, OCR when available, save/copy/share, and recent-captures tray (feature 11).
- **`astra-settings`** — a System Settings home page and guided troubleshooting wizards with support-report export (feature 4).
- **`astra-devices`** — "Add a Device" wizard for printers, scanners, Bluetooth, controllers, firmware, and input-device testing (features 6 and 7).
- **`astra-recovery`** — keep-files or clean reset, snapshot rollback, bootloader repair, and recovery-USB creation (feature 12).
- **`astra-upgrade`** — preflight checks, snapshot hook, post-upgrade health check, and rollback guidance (feature 13).
- **`astra-import` / `astra-sync`** — Windows migration wizard and optional end-to-end-encrypted settings sync (feature 15).

### Planned repository layout

```text
astra-desktop/
├── README.md
├── docs/
│   └── decisions/       # Architecture Decision Records (ADRs)
├── build/               # live-build configuration and build profiles
├── config/              # KDE Plasma defaults, /etc/skel, Flatpak, theme, branding
├── packages/            # Debian packaging for Astra-specific components
├── scripts/             # Build, release, and validation scripts
└── tests/               # VM boot tests, smoke tests, benchmarks
```

Only this README exists right now. Directories will be added when the first real content for them is ready.

---

## Provisional performance targets

These are targets to validate, not claims. They will be measured on documented reference hardware before the first alpha.

| Metric | v1 target |
| --- | --- |
| Idle RAM after login | 1.0 GiB or less |
| Cold boot to usable desktop | 20 seconds or less |
| Installed disk usage, excluding user files and Flatpaks | 10 GiB or less (Standard), 12 GiB or less (NVIDIA) |
| Background services | Explicitly allowlisted and documented; nothing telemetry-related |
| Preinstalled Flatpak runtimes | None until an app needs them |

The ISO size target will be set after the first baseline build is measured.

---

## Roadmap

### Phase 0: Foundation (current)

- [x] Create repository and project README
- [ ] Confirm project name and license
- [ ] Define reference hardware for performance testing
- [ ] Record architecture decisions: base version, desktop, installer, build tool, NVIDIA strategy, Flathub policy, default apps, Secure Boot
- [ ] Create the first issue list and milestone

**Exit:** Decisions are written down and the project has a clear first build checklist.

### Phase 1: Bootable proof

- [ ] Build a Standard profile ISO from Debian 13 + KDE Plasma 6 using `live-build`
- [ ] Boot it in a VM and on at least one real Intel/AMD machine
- [ ] Build an NVIDIA profile ISO and boot it on a real NVIDIA machine
- [ ] Verify live session, installer, bootloader, Secure Boot, and first boot
- [ ] Measure baseline RAM, boot time, and disk usage

**Exit:** Both editions boot, install, and reach a working desktop. No custom branding required yet.

### Phase 2: Core desktop experience (v1)

- [ ] Apply the Windows-familiar KDE Plasma layout and keyboard shortcuts
- [ ] Build the Astra snap-layout picker and configure taskbar jump lists, badges, and progress where supported (feature 3)
- [ ] Create original Astra theme, wallpaper, and branding
- [ ] Configure Discover with APT and Flathub, source labels, verified-publisher badges, a curated "Astra Picks" list, and one update view (feature 5)
- [ ] Configure graphical updates, automatic security updates, and fwupd/LVFS firmware updates (feature 6)
- [ ] Build the installer flow, including NVIDIA hardware detection and Secure Boot guidance
- [ ] Build `astra-welcome`: network, defaults, optional Flathub, accessibility basics, fingerprint enrollment, KDE Connect pairing, and "Import from Windows" (features 1, 2, 4, 10, 15)
- [ ] Add a Astra home page to System Settings as the single entry point for common tasks (feature 4)
- [ ] Build Astra Capture; configure clipboard history, emoji picker, and capture shortcuts (feature 11)
- [ ] Configure the per-app volume mixer, pinned output switcher, and Bluetooth codec and battery display (feature 9)

**Exit:** A new user can finish setup, enroll a fingerprint, install apps, update the system, capture and share, pair a phone, and enable basic accessibility without opening a terminal.

### Phase 3: Lean and fast (v1)

- [ ] Audit installed packages and remove anything that does not justify its place
- [ ] Audit enabled services and document every background process
- [ ] Publish performance numbers against the targets above
- [ ] Add smoke tests and benchmarks to CI or a repeatable test script

**Exit:** Performance targets are met or explicitly revised with evidence.

### Phase 4: Alpha and v1.0

- [ ] Signed ISO and checksums
- [ ] Release notes and known-issues list
- [ ] Install, upgrade, and hardware test matrix
- [ ] Public alpha with a feedback process
- [ ] Close release blockers and tag v1.0

**Exit:** Testers can install Astra v1.0 and report issues without needing to build it themselves.

### Phase 5: Platform parity (v1.x)

- [ ] Build Astra troubleshooters and support-report export (feature 4)
- [ ] Add an "Add a Device" wizard covering printers, scanners, Bluetooth, controllers, firmware, and input-device testing (features 6 and 7)
- [ ] Add the Display & Color page with HDR/VRR previews and auto-revert, ICC installation, mixed-DPI presets, and per-app GPU selection (feature 8)
- [ ] Research system-wide live captions and dictation with assistive-technology users (feature 10)
- [ ] Build Astra Recovery: keep-files or clean reset, snapshot rollback, bootloader repair, recovery-USB creation, and an install-time Btrfs snapshot option (feature 12)
- [ ] Build the Upgrade Assistant: preflight checks, snapshot hook, post-upgrade health check, and rollback guidance (feature 13)
- [ ] Add optional end-to-end-encrypted settings sync and expand the Windows import wizard (feature 15)
- [ ] Add app-center entries for Wine/Bottles, Steam/Proton, and a documented VM path, with honest compatibility labels (feature 14)

**Exit:** Every `v1.x` item is shipped or explicitly deferred with a written reason.

---

## Open decisions

These need answers before or during Phase 1:

- **Name and license.** Keep "Astra" or choose something else? What license for code, artwork, and branding?
- **Reference hardware.** Which CPU, RAM, SSD/HDD, Intel/AMD GPU, and NVIDIA GPU define the performance targets?
- **Installer.** Calamares or Debian Installer? Which gives the most reliable NVIDIA and Secure Boot path?
- **NVIDIA edition strategy.** Separate ISO by default until a single universal image is proven reliable?
- **New GPU support.** Debian stable packages by default; when do we enable backports or NVIDIA's repository for newer cards?
- **Flathub.** Enable by default for one-click installs, or keep it a one-time opt-in during first-run setup?
- **Default app set.** LibreOffice vs. OnlyOffice, media player, archive tool, and image editor.
- **Biometrics.** Fingerprint-only for v1, or invest in IR face unlock? Which hardware do we commit to testing?
- **Filesystem and rollback.** Btrfs snapshots by default, or ext4 with Timeshift? This affects installer, recovery, and upgrade promises.
- **Phone and sync.** KDE Connect only, or a Astra helper for calling, messaging, and mirroring? Which self-hostable sync backend comes first?
- **First v1.x priorities.** Are recovery, HDR/color, input devices, accessibility, and mobile integration the right order after v1.0?
- **Accessibility review.** Which assistive-technology users and organizations will review the first-run and troubleshooting flows?
- **Windows app support.** Provide optional Bottles/Wine only, or also document a VM path for unsupported apps?
- **Release cadence and signing.** How often do ISO snapshots ship, and who holds the release keys?

---

## Contributing

The project is not ready for code contributions yet. The most useful input right now is feedback on the goals, constraints, and open decisions above. Once Phase 1 starts, this section will be expanded with build instructions and contribution guidelines.

Please do not submit Microsoft assets, icons, fonts, or proprietary code. Do not include NVIDIA binaries directly in this repository; the build pulls them from Debian's archive and includes the required license notices in the image.
