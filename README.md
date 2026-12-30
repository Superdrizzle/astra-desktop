# Slate

**A Debian-based desktop that feels familiar from the first click: Windows-like where it helps, cleaner and leaner everywhere else.**

> **Status:** Pre-alpha, design phase. There is no installable image yet.
> **Name:** "Slate" is a working title and can be changed before release.

Slate is a remix of Debian for people who want the familiar parts of Windows without the baggage: no ads, no forced accounts, no telemetry, no preinstalled bloat, and no surprises. It keeps the parts users rely on every day, such as the Start menu, taskbar, system tray, file manager, settings hub, and a store where installing an app takes one click. Underneath, it is standard Debian.

Slate is **not** a Windows clone. It does not use Microsoft code, icons, fonts, or other assets, and it is not affiliated with Microsoft or Debian.

---

## Why this exists

Switching to Linux should not require relearning how to open an app, find a file, or install software. At the same time, a familiar interface should not mean copying Windows' bloat, advertising, or resource usage.

Slate combines three things:

- **Debian stable** for reliability, security updates, and a huge package archive.
- **KDE Plasma** for a modern, flexible, Windows-familiar desktop.
- **A deliberately small set of opinionated defaults** so the system is useful immediately and stays out of the way.

---

## Goals for v1

- Install from one live ISO with a graphical installer.
- Boot to a clean, Windows-familiar desktop: bottom taskbar, Start menu, system tray, search, quick settings, and window snapping.
- Install popular applications by clicking an icon, using Discover backed by Debian APT repositories and Flatpak/Flathub.
- Update the system graphically. Security updates install automatically.
- Provide a curated set of default apps: browser, email, office suite, file manager, PDF viewer, image viewer, screenshot tool, media player, and archive manager.
- Ship an **NVIDIA edition** that includes Debian's packaged proprietary NVIDIA driver offline, so supported NVIDIA GPUs work without a terminal or a first-boot download.
- Stay lean: no telemetry, no ads, no sponsored tiles, no account requirement, no unused background services, and no Flatpak runtimes installed until an app needs them.
- Remain standard Debian underneath: APT, Flatpak, normal system directories, and no lock-in. Users can remove Slate's defaults and keep using Debian normally.

---

## Non-goals for v1

- Running every Windows program or game. Optional Wine/Bottles support will be installable from the app center, but compatibility is not guaranteed.
- Pixel-for-pixel copying of Windows. We want familiarity, not a counterfeit.
- Building a new desktop environment, package manager, kernel, or installer engine from scratch.
- Replacing Debian's package management with a custom app format.
- Windows-style preinstalled "partner" apps, trials, or upsells.
- Server, mobile, or immutable/atomic editions. Those can be evaluated later.

---

## What "Windows-like" means in practice

| Windows habit | Slate implementation | Notes |
| --- | --- | --- |
| Start menu | Plasma Kickoff menu | Windows-like layout, search, pinned and recent apps |
| Taskbar and system tray | Plasma panel | Bottom of screen, centered app icons; layout configured by default |
| Search | KRunner | Apps, settings, files, calculator, and web search |
| Task View | Plasma Overview | Virtual desktops and window overview |
| Snap Layouts | KWin tiling | Tiling layouts and keyboard shortcuts |
| Quick Settings / Action Center | Plasma Quick Settings | Wi-Fi, Bluetooth, audio, brightness, night light, Do Not Disturb |
| Notifications | Plasma notifications | Native notification history and per-app controls |
| File Explorer | Dolphin | Sidebar with Home, Desktop, Downloads, drives, and network |
| Control Panel / Settings | System Settings | One searchable settings hub |
| Microsoft Store | Discover + APT + Flatpak | Click-to-install, updates, and a curated "Slate Picks" section |
| Windows Update | Discover update notifier + `unattended-upgrades` | Security updates automatic; feature updates user-controlled |
| Snipping Tool | Spectacle | Screenshots and screen recording |
| Clipboard history | Plasma clipboard | Optional history, off or on by user choice |
| Default browser / mail / office | Firefox, Thunderbird, LibreOffice | OnlyOffice available from the app center |
| Terminal | Konsole | Available, but never required for normal use |

The exact configuration will live in versioned Plasma profiles and a small set of Slate packages, not in a pile of manual tweaks.

---

## NVIDIA out of the box

**Short answer: yes, this is possible with a custom Debian image. Official Debian live images do not preload the proprietary NVIDIA driver, so Slate will build its own NVIDIA edition.**

Debian already packages the proprietary NVIDIA driver and firmware in its `non-free` and `non-free-firmware` archive areas. Slate can include those packages on the ISO, so the live session and the installed system both use the NVIDIA driver without downloading anything.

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

1. **Familiar, not fake.** Copy the interaction patterns people already know, with original Slate branding, icons, and artwork.
2. **Configure upstream first.** Use KDE Plasma's own settings and packages. Fork or patch only when upstream cannot do the job.
3. **Lean by default, capable on demand.** Ship what a typical user needs on day one. Let everything else be one click away.
4. **No monetized attention.** No telemetry, ads, sponsored placements, or default-search kickbacks.
5. **One obvious way to do common things.** Install apps in Discover, update in Discover, connect to Wi-Fi from Quick Settings, change settings in System Settings.
6. **Standard Debian underneath.** A user should be able to run `apt`, install any Debian package, use Flatpak, and leave Slate without breaking their system.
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
| Branding | Original Slate theme, icons, wallpaper, and sounds | Clean and modern, inspired by familiar desktop conventions without copying |
| Windows app support | Bottles/Wine available in the app center | Optional, clearly labeled, never required for the core system |

### Planned repository layout

```text
slate-desktop/
├── README.md
├── docs/
│   └── decisions/       # Architecture Decision Records (ADRs)
├── build/               # live-build configuration and build profiles
├── config/              # Plasma defaults, /etc/skel, Flatpak, theme, branding
├── packages/            # Debian packaging for Slate-specific components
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

- [ ] Build a Standard profile ISO from Debian 13 + Plasma 6 using `live-build`
- [ ] Boot it in a VM and on at least one real Intel/AMD machine
- [ ] Build an NVIDIA profile ISO and boot it on a real NVIDIA machine
- [ ] Verify live session, installer, bootloader, Secure Boot, and first boot
- [ ] Measure baseline RAM, boot time, and disk usage

**Exit:** Both editions boot, install, and reach a working desktop. No custom branding required yet.

### Phase 2: Core desktop experience

- [ ] Apply the Windows-familiar Plasma layout and keyboard shortcuts
- [ ] Create original Slate theme, wallpaper, and branding
- [ ] Enable Discover with APT and Flathub; add a curated app list
- [ ] Configure graphical updates and automatic security updates
- [ ] Build the installer flow, including NVIDIA hardware detection and Secure Boot guidance
- [ ] Add a first-run welcome app: connect to network, choose defaults, and learn where things are

**Exit:** A new user can install apps, update the system, and use the desktop without opening a terminal.

### Phase 3: Lean and fast

- [ ] Audit installed packages and remove anything that does not justify its place
- [ ] Audit enabled services and document every background process
- [ ] Publish performance numbers against the targets above
- [ ] Add smoke tests and benchmarks to CI or a repeatable test script

**Exit:** Performance targets are met or explicitly revised with evidence.

### Phase 4: Alpha

- [ ] Signed ISO and checksums
- [ ] Release notes and known-issues list
- [ ] Install, upgrade, and hardware test matrix
- [ ] Public alpha with a feedback process

**Exit:** Testers can install Slate and report issues without needing to build it themselves.

---

## Open decisions

These need answers before or during Phase 1:

- **Name and license.** Keep "Slate" or choose something else? What license for code, artwork, and branding?
- **Reference hardware.** Which CPU, RAM, SSD/HDD, Intel/AMD GPU, and NVIDIA GPU define the performance targets?
- **Installer.** Calamares or Debian Installer? Which gives the most reliable NVIDIA and Secure Boot path?
- **NVIDIA edition strategy.** Separate ISO by default until a single universal image is proven reliable?
- **New GPU support.** Debian stable packages by default; when do we enable backports or NVIDIA's repository for newer cards?
- **Flathub.** Enable by default for one-click installs, or keep it a one-time opt-in during first-run setup?
- **Default app set.** LibreOffice vs. OnlyOffice, media player, archive tool, and image editor.
- **Windows app support.** Provide optional Bottles/Wine only, or also document a VM path for unsupported apps?
- **Release cadence and signing.** How often do ISO snapshots ship, and who holds the release keys?

---

## Contributing

The project is not ready for code contributions yet. The most useful input right now is feedback on the goals, constraints, and open decisions above. Once Phase 1 starts, this section will be expanded with build instructions and contribution guidelines.

Please do not submit Microsoft assets, icons, fonts, or proprietary code. Do not include NVIDIA binaries directly in this repository; the build pulls them from Debian's archive and includes the required license notices in the image.
