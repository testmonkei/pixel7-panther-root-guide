# Google Pixel 7 (panther) — Rooting & Recovery Guide

> [!CAUTION]
> **RESEARCH YOUR EXACT DEVICE BEFORE FLASHING ANYTHING.** This documents my own Google Pixel 7 (`panther`) project, **not** a universal Android rooting recipe. Never flash a file simply because it worked for somebody else.

## Why AOSP matters

**AOSP (Android Open Source Project) is one of the best starting points for understanding the fundamentals of an Android device.** Before modifying a bootloader, kernel, partition, or operating system, learn how Android is built and how its components work together.

AOSP provides the Android platform's open-source code, architecture explanations, build and flashing documentation, security model, SELinux guidance, and references useful for diagnosing boot problems. It is a central place to research Android internals and find official platform documentation and source files.

**Important distinction:** AOSP does **not** contain every file for every Android phone. Device-specific proprietary drivers, vendor blobs, firmware, and some manufacturer implementations must come from the appropriate verified device or vendor sources. Never assume an AOSP image or instructions are automatically compatible with your device.

> [!IMPORTANT]
> **Storage warning:** Downloading the complete AOSP source tree can require hundreds of gigabytes, and building Android needs additional space. Check the current official requirements and your free disk space first. You can browse AOSP documentation and source online without downloading everything.

Start at [source.android.com](https://source.android.com/) and read the [AOSP fundamentals and resources](docs/understanding-aosp.md) before following a rooting procedure.

**New to Pixel development?** Google's [Android Open Source Project](https://source.android.com/), [Android source browser](https://cs.android.com/), and [official Pixel factory images](https://developers.google.com/android/images) are great starting points to learn the fundamentals and locate trustworthy Pixel resources. They don't include every third-party project or proprietary file; always confirm your **exact model and build**. See [the beginner resources](docs/understanding-aosp.md#google-and-android-resources-for-pixel-beginners).

**SELinux and firmware research:** AOSP contains important Android SELinux policy sources and security documentation. Google's official [Pixel factory images](https://developers.google.com/android/images) and [full OTA packages](https://developers.google.com/android/ota) are key firmware references. See [where to find SELinux and Pixel firmware resources](docs/understanding-aosp.md#finding-selinux-policy-and-pixel-firmware-resources). Always verify the exact Pixel model and build; not all proprietary firmware files are in AOSP.

**AOSP is also a development platform:** you can modify Android source code and build your own Android OS for supported hardware, not just download rooting tools. Google's [build instructions](https://source.android.com/docs/setup/build/building) and [new-device guidance](https://source.android.com/docs/setup/create/new-device) are great learning resources. However, proprietary vendor files and device-specific support are **not available for every Android device**; see [building your own Android OS](docs/understanding-aosp.md#build-your-own-android-operating-system).

**Verifying a build:** AOSP source and build documentation are valuable references for understanding Android build components and security policy. To verify a *specific Pixel firmware image*, also confirm the device codename, build fingerprint, official release, package provenance/checksum, and bootloader/partition compatibility. See [AOSP-based build research and verification](docs/understanding-aosp.md#using-aosp-to-verify-a-build).

**Official Pixel build verification:** Beyond the AOSP source tree, Google's Android developer resources provide [factory images](https://developers.google.com/android/images), [OTA packages](https://developers.google.com/android/ota), and [Pixel Binary Transparency](https://developers.google.com/android/binary_transparency/pixel_overview) for verifying supported factory-image build fingerprints and VBMeta digests. See [the build-verification resources](docs/understanding-aosp.md#pixel-build-verification-through-googles-android-resources).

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

1. [Understand AOSP and Android fundamentals](docs/understanding-aosp.md)
2. [Identify your device and research firmware](docs/device-and-firmware.md)
3. [Backups and boot-loop recovery planning](docs/backups-and-bootloops.md)
4. [Bootloader unlock process](docs/bootloader-unlock.md)
5. [LineageOS / KernelSU research notes](docs/lineageos-kernelsu.md)
6. [SHA-256 checksum verification](docs/hash-verification.md)
7. [Optional NetHunter notes](docs/nethunter.md)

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
