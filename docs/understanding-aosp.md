# Understanding AOSP before rooting an Android device

## Why start with AOSP?

**AOSP — the Android Open Source Project — is essential background for understanding how an Android device works.** Learning the fundamentals helps you distinguish the Android framework, kernel, bootloader, vendor software, system partitions, verified boot, SELinux policy, and recovery mechanisms. It also helps explain *why* a rooting procedure works and what can go wrong.

AOSP is a central reference for Android's **open-source platform code and official technical documentation**. It is a valuable place to locate Android source files and study the operating system instead of copying commands without understanding them.

Start here:

- [Android Open Source Project documentation](https://source.android.com/)
- [AOSP source browser](https://cs.android.com/)
- [Android architecture](https://source.android.com/docs/core/architecture)
- [Android security](https://source.android.com/docs/security)
- [Bootloader and flashing fundamentals](https://source.android.com/docs/setup/test/running)

## Google and Android resources for Pixel beginners

Google's official Android and Pixel developer resources are **excellent starting points for beginners**. They bring together AOSP documentation and source code, Pixel factory images, device-specific development resources, and explanations of Android internals. You can learn the foundations before attempting a root or custom-ROM installation.

- [AOSP documentation](https://source.android.com/) — understand how Android works.
- [Android source browser](https://cs.android.com/) — explore code online without downloading the complete source tree.
- [Google Pixel factory images](https://developers.google.com/android/images) — find official Pixel recovery images and important flashing warnings.
- [Android Developers](https://developer.android.com/) — learn platform concepts and development tools.

**Beginner tip:** Start by researching your exact Pixel model and codename. These official resources cover a lot, but **not every third-party Pixel project or every proprietary device file**. Check the correct instructions and compatibility for each build, root method, and recovery image.

## Finding SELinux policy and Pixel firmware resources

AOSP is also a valuable starting point for finding **SELinux (SEPolicy) source files**, Android security documentation, and references that help you understand Pixel firmware.

- **SELinux:** Study the platform policy in [`system/sepolicy`](https://cs.android.com/android/platform/superproject/main/+/main:system/sepolicy/) and the [AOSP SELinux guides](https://source.android.com/docs/security/features/selinux). Device-specific policy may be maintained in the device/vendor source trees and included in shipped partition images.
- **Pixel firmware:** Google provides official [Pixel factory images](https://developers.google.com/android/images) and [full OTA packages](https://developers.google.com/android/ota), which are useful for firmware identification and recovery planning.
- **Device binaries:** AOSP [source download guidance](https://source.android.com/docs/setup/download) explains when additional device-specific proprietary binaries are needed.

**Important:** AOSP does not itself contain every complete factory firmware package, proprietary driver, or vendor-specific SELinux rule. Use the exact **Pixel model/codename and build** when selecting factory or OTA images. Source code, individual partition images, and complete flashable firmware packages are different things. Never substitute one for another without verified device-specific instructions.

## Build your own Android operating system

AOSP isn't just documentation or a place to find firmware: **it's the open-source foundation for building and customizing Android itself.** You can study the platform, change its source code, compile your own Android OS image, bring up Android on supported hardware, and develop a custom ROM or even a new Android-powered device project.

Google provides instructions for [building Android](https://source.android.com/docs/setup/build/building), [adding a new device target](https://source.android.com/docs/setup/create/new-device), and [building Android kernels](https://source.android.com/docs/setup/build/building-kernels). The [AOSP source browser](https://cs.android.com/) is a good place for beginners to explore code before downloading the massive source tree.

### What is and isn't available

AOSP includes extensive open-source Android platform components and project repositories, **but not all source code for every Android device**. A fully working phone often also needs hardware-specific device trees, kernel support, vendor components, proprietary binaries and drivers, plus device-specific testing. Manufacturer builds may include closed-source components. AOSP gives you the foundation to *create your own operating system for suitable hardware*; it does not mean you can flash one generic build on every phone.

For beginners, learn the architecture first, then check **your exact device and compatible sources** before attempting a build or flash.

## Using AOSP to verify a build

AOSP is one of the most useful **reference sources for checking how an Android build is assembled**. Its source trees, release tags, build-system documentation, security policy, and version metadata help you understand what belongs in a build and compare a source-based build with its claimed Android version.

However, **AOSP source alone cannot prove that a downloaded Pixel firmware ZIP is genuine, or that an image is safe to flash**. For a specific Pixel build, verify multiple things:

1. **Device identity:** confirm the actual model and codename (`panther` for Pixel 7).
2. **On-device identifiers:** record `ro.build.fingerprint`, `ro.build.id`, `ro.build.version.incremental`, and `ro.build.version.security_patch`, recognizing that custom ROMs may report different values.
3. **Build source and release:** compare the official manufacturer's build/release information, or the exact custom-ROM release and device instructions, with the file being considered.
4. **Integrity and provenance:** verify package signatures when supported, and compare SHA-256 with a trusted publisher checksum if one is available.
5. **Flash compatibility:** verify bootloader requirements, partition target, kernel and ROM dependencies, and device-specific anti-rollback/update constraints.

Read-only identifier examples from an authorized working phone:

```sh
adb shell getprop ro.product.device
adb shell getprop ro.build.fingerprint
adb shell getprop ro.build.id
adb shell getprop ro.build.version.incremental
adb shell getprop ro.build.version.security_patch
```

AOSP is excellent for studying **the platform fundamentals and source-level build behavior**. For **the precise firmware running on a Pixel**, use its official build resources and factory-image/OTA release information as well. **A matching version label, codename, or hash alone is not sufficient proof of compatibility.**

### Pixel build verification through Google's Android resources

Google's Android/AOSP developer ecosystem contains more than source code: it also provides [Pixel factory image release listings](https://developers.google.com/android/images), [full OTA packages](https://developers.google.com/android/ota), [device driver binaries](https://developers.google.com/android/drivers), and [Pixel Binary Transparency](https://developers.google.com/android/binary_transparency/pixel_overview). These are excellent official starting points for researching a Pixel build.

For supported Pixel factory images, **Pixel Binary Transparency** offers a particularly useful authenticity check: it records the **build fingerprint** and **VBMeta digest** in Google's transparency log. See the [verification procedure](https://developers.google.com/android/binary_transparency/pixel_verification) for how those values can be checked against the log.

**Distinguish the resources:** the AOSP source tree is not itself a complete archive of every shipped firmware image or proprietary vendor component. Google makes additional official Pixel images and build-verification information available on its related Android developer sites. A matching transparency-log entry provides evidence about an official Pixel factory image; it does **not** guarantee an image is safe for a different model, build, partition, custom ROM, or rooting procedure.

## Storage and download requirements

> [!IMPORTANT]
> **A full AOSP source checkout is very large. Check your available storage before downloading.** AOSP is a collection of many repositories, not one small file. The downloaded source can occupy **hundreds of gigabytes**, and compiling Android requires **substantially more free space** for build outputs and temporary files. Requirements vary by Android version, branch, and build configuration.

- Check the **current official AOSP build-environment storage requirements** for the branch you're using before starting.
- Make sure the drive has enough space for the **source checkout, build output, and additional working room**, not just the initial download.
- Use a suitable computer and reliable internet connection; do not assume a phone or small SD card has enough space.
- If you only want to **read Android source code or documentation**, use [cs.android.com](https://cs.android.com/) and [source.android.com](https://source.android.com/) online. **You do not need to download the full AOSP tree just to learn the fundamentals.**

## What to study before modifying a phone

1. **Boot flow:** how the device progresses from bootloader through kernel to Android userspace.
2. **Partitions and A/B slots:** which images exist on the *specific* device, how updates interact with slots, and why blindly flashing a partition can cause boot loops.
3. **Verified Boot:** how image verification and bootloader state affect system integrity and recovery.
4. **Android security fundamentals:** SELinux domains, application sandboxing, and permissions.
5. **Device and vendor separation:** which components belong to the open Android platform and which depend on the hardware manufacturer.
6. **Recovery planning:** how to obtain trusted, build-matched factory images and validate off-device backups.

## AOSP is not a complete firmware warehouse

**AOSP does not house every Android device's firmware, drivers, proprietary vendor blobs, or device-specific documents.** Much of that material is vendor-owned, model-specific, and distributed separately. Android's open-source code is also not necessarily identical to a manufacturer's shipping build.

For the Pixel 7 (`panther`), cross-check AOSP concepts with Google's official Pixel factory images, the particular LineageOS device instructions, and the exact KernelSU-compatible kernel/build details.

> **Research the exact device first.** Never flash a random image just because it appears in an AOSP source tree or another phone's guide. Confirm model/codename, firmware and kernel version, partition, source, hash, and recovery procedure before taking action.

This guide is educational context, **not** a substitute for device-specific upstream installation instructions.
