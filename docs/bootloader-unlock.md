# Unlock the Pixel 7 bootloader

> **WARNING:** Unlocking the bootloader factory-resets the device. Back up personal data **before unlocking**. This is a general device-specific procedure, not a verified transcript of the original unlocking session.

1. Confirm your hardware is **Google Pixel 7 (panther)**; check ownership, OEM-unlock eligibility and carrier restrictions.
2. Copy photos, documents, authenticator recovery material and other essential data to a computer or external storage; **verify** the copies.
3. Install trusted Android SDK Platform-Tools on your computer; use a reliable USB data cable and sufficient battery charge.
4. In Android Developer Options, enable **OEM unlocking** (if permitted) and **USB debugging**; authorize your computer.
5. Verify connectivity and enter the bootloader:

```sh
adb devices
adb reboot bootloader
fastboot devices
fastboot flashing get_unlock_ability
```

If unlocking is not allowed, or the device is not recognized, **stop**. For an eligible, user-owned device:

```sh
fastboot flashing unlock
```

Read the warning on the phone and confirm with device buttons **only if you accept the wipe**. Follow on-screen setup instructions afterward. Do not attempt to bypass ownership or carrier restrictions.

**Never relock with mismatched or unverified modified firmware.** Secure relocking requirements must be checked against official guidance.

References: [Android platform flashing](https://source.android.com/docs/setup/test/running), [Pixel factory images](https://developers.google.com/android/images).
