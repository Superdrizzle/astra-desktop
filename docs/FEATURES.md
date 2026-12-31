# Astra vs Windows — honest feature table

| Windows | Astra equivalent | Status |
|---|---|---|
| Start/taskbar/Snap layouts | KDE Kickoff, centered panel, KWin snap + Snap Groups (window rules restore) | In ISO config |
| Widgets board | Plasma widgets: weather/calendar; news optional, no ads | Packages added |
| Phone Link | KDE Connect (Android full, iOS limited) | Preinstalled |
| Windows Hello | fprintd fingerprint; Howdy face (optional, off default) | Packages added |
| BitLocker/TPM | LUKS in Calamares + clevis TPM unlock optional | Installer guidance |
| Defender/firewall | ClamAV + UFW + AppArmor defaults | Packages added |
| Backup/restore points | Timeshift/Btrfs snapper + Deja Dup, Astra Backup | App added |
| Windows Update | Astra Update Center + Discover + fwupd | App added |
| Driver auto-install | Astra Driver Manager (NVIDIA/Wi-Fi/printer/fingerprint) | App added |
| DirectX/Xbox/Game Bar | Steam/Proton/DXVK/VKD3D, gamemode, MangoHud; HDR/VRR in Display settings | Game Mode added; no Game Pass, anti-cheat gaps remain |
| Copilot/Recall | Optional local AI, off by default, no telemetry, no Recall | Policy |
| WSL/Hyper-V | Distrobox/Podman + virt-manager/QEMU | Packages added |
| Remote Desktop host | KRDP (Plasma Remote Desktop) | Package added |
| Accessibility | Orca, KMagnifier, speech-dispatcher; live captions optional local Whisper | Packages added |
| Tablet/pen | libinput, iio-sensor-proxy, Onboard, brightness/power profiles | Packages added |
| .exe/.msi native | Wine/Bottles double-click — not 100%, Office/Adobe/anti-cheat gaps | Honest limit |
| Store | Discover + Flatpak/Flathub | Preinstalled |

Branding: Orbital Star only, no window panes / Windows logo.
ISO v0.1.0-alpha rebuilt (4.4 GB, 3 parts) but **not yet VM boot-tested**; desktop screenshot still owed.
