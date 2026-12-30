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
