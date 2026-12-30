# Google Pixel 7 (panther) — Rooting & Recovery Guide

> [!CAUTION]
> **RESEARCH YOUR EXACT DEVICE BEFORE FLASHING ANYTHING.** This documents my own Google Pixel 7 (`panther`) project, **not** a universal Android rooting recipe. Never flash a file simply because it worked for somebody else.

## Before modifying your phone

- Confirm your exact **model, codename, region/carrier restrictions, Android build, partition layout and bootloader state**. Pixel 7 (`panther`), Pixel 7 Pro (`cheetah`), and Pixel 7a (`lynx`) are **not** interchangeable.
- Download only trusted, compatible files for the **specific device and build**. Don't guess which `boot`, `init_boot`, or vendor image to flash.
- **Unlocking the bootloader erases user data.** Back up personal information to a computer or external drive **before** unlocking. Do not assume a locked phone permits low-level partition backups.
- Keep matching factory/ROM recovery packages off the phone. **A backup stored only on a boot-looping phone may be inaccessible.**
- Use SHA-256 to check file integrity against a *trusted published* checksum when available. **A matching hash does not prove device compatibility.**
- Do not relock a bootloader running unverified or incompatible firmware. Relocking can make recovery harder.
- Stop if any prerequisite, command, or recovery step is unclear.

## About the project

This repository is a record of my hands-on experience rooting a **Google Pixel 7 (`panther`)**, installing LineageOS, and testing **KernelSU for the first time** after previously using **Magisk**. It also documents an optional Kali NetHunter environment, mistakes, boot loops, preparation, and recovery considerations.

**Scope:** Android unlocking, rooting, firmware verification, backup planning, and recovery. **No AI project or AI-related code.**

### Archived environment (not recommended downloads)

The project session notes listed:

| Item | Recorded file |
| --- | --- |
| Pixel 7 ROM | `lineage-23.2-20260522-nightly-panther-signed.zip` |
| KernelSU Manager | `KernelSU_v3.2.4_32457-release.apk` |
| NetHunter ZIP | `kali-nethunter-2026.1-generic-arm64-full.zip` |
| NetHunter filesystem | `kalifs-full-arm64.tar.xz` |

These are **historical filenames**, not an assertion they remain current or compatible. **Installing the KernelSU Manager APK alone does not root the device**; the root mechanism must be supported by the exact device kernel and installation path.

## Guides

1. [Identify your device and research firmware](docs/device-and-firmware.md)
2. [Backups and boot-loop recovery planning](docs/backups-and-bootloops.md)
3. [Bootloader unlock process](docs/bootloader-unlock.md)
4. [LineageOS / KernelSU research notes](docs/lineageos-kernelsu.md)
5. [SHA-256 checksum verification](docs/hash-verification.md)
6. [Optional NetHunter notes](docs/nethunter.md)

## Inventory script

[scripts/backup_pixel_env.sh](scripts/backup_pixel_env.sh) collects build information, installed third-party package names, provisioning status, and a partition *map*.

> [!IMPORTANT]
> **It does not back up any partition images or personal data.** Review the script and its outputs for private device details before sharing. Use only on your own or an authorized device.

## Recommended official references

- [Google Pixel factory images](https://developers.google.com/android/images)
- [Android platform flashing information](https://source.android.com/docs/setup/test/running)
- [LineageOS Wiki](https://wiki.lineageos.org/devices/)
- [KernelSU installation documentation](https://kernelsu.org/guide/installation.html)
- [Kali NetHunter documentation](https://www.kali.org/docs/nethunter/)

## Licensing

Original **documentation**: [CC BY-SA 4.0](LICENSE). Original **scripts**: [MIT](scripts/LICENSE). Third-party projects retain their own licenses. Earlier versions published under MIT remain subject to their earlier grants.

**Educational and authorized device research only. No warranty.**
