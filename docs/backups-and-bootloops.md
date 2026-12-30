# Backups and boot-loop recovery

I experienced boot loops during Pixel 7 rooting. **Prepare recovery resources before making changes.**

## Before bootloader unlocking

Unlocking erases personal data. Save photos, files, account recovery codes and other irreplaceable information **off-device**, and verify that you can restore or open them. A locked phone generally cannot provide privileged partition dumps, so do not confuse a user-data backup with a partition-image backup.

## Keep a recovery kit on your computer

- Exact model/codename, Android build, original firmware, root method, kernel, bootloader state and active slot.
- Verified official factory/ROM downloads appropriate to the exact device and build.
- Hash manifest and sources for trusted expected checksums.
- Applicable build-matched original boot-related images, where available and appropriate.
- Working Platform-Tools, data cable and a log of installed modifications.

## When the device boot loops

1. **Stop making additional changes.** Record what changed before the last successful boot.
2. Check whether Android, recovery or Fastboot remains reachable.
3. Determine whether the recent change was a module, patched boot image, kernel, OTA or ROM.
4. Consult the exact project's documented recovery method.
5. **Never flash random images**, switch slots indiscriminately, or relock a modified system to troubleshoot.
6. Check whether the proposed recovery method erases data.

Some partitions cannot be safely restored independently. **Do not attempt generic partition flash instructions without confirming the exact layout and build.**

> The included `scripts/backup_pixel_env.sh` captures device information only. **It does NOT back up partitions or personal data.**
