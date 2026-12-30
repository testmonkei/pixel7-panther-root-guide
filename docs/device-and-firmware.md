# Verify your exact device and firmware

> **STOP: Never flash arbitrary firmware.** This guide is for **Google Pixel 7 (panther)**. Pixel 7 Pro (`cheetah`) and 7a (`lynx`) use different images.

Before installing a ROM or patched boot image, document the exact manufacturer, model, device codename, regional/carrier restrictions, Android build, bootloader version, partition layout, kernel and active A/B slot. Check the release's **device-specific** instructions and obtain compatible recovery firmware first.

Read-only checks on a working, authorized device:

```sh
adb devices
adb shell getprop ro.product.device
adb shell getprop ro.build.fingerprint
adb shell getprop ro.build.version.release
adb shell getprop ro.boot.slot_suffix
```

Corroborate these details with official manufacturer and project documentation; device-reported properties alone are not proof of hardware identity.

Use trusted manufacturer and project sources. Verify SHA-256 against a trusted published hash if available. **A matching hash checks file integrity, not compatibility.**

**If you cannot independently establish that an image matches your exact device, build, partition and method, do not flash it.**

References: [Pixel factory images](https://developers.google.com/android/images), [LineageOS devices](https://wiki.lineageos.org/devices/).
