#!/system/bin/sh
# Read-only Android device inventory; NOT a backup of user data/partition images.
# SPDX-License-Identifier: MIT
set -eu
DIR="/sdcard/pixel7_inventory_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$DIR"
{
  echo "DEVICE INFORMATION"
  getprop ro.product.device
  getprop ro.build.display.id
  getprop ro.build.fingerprint
  uname -a
  getprop ro.boot.slot_suffix
} > "$DIR/device_info.txt" 2>&1 || true
{
  echo "PROVISIONING STATUS (READ ONLY)"
  settings get global secure_frp_mode
  settings get global device_provisioned
  settings get secure user_setup_complete
} > "$DIR/provisioning_status.txt" 2>&1 || true
pm list packages -3 > "$DIR/user_packages.txt" 2>&1 || true
ls -l /dev/block/by-name/ > "$DIR/partition_map.txt" 2>&1 || true
echo "Device inventory saved to $DIR"
echo "Review outputs for private details before sharing."
echo "This script DOES NOT back up partitions or personal data."
echo "From your computer: adb pull \"$DIR\" ."
