#!/bin/sh

### Make sure you keep stuff ready before running this script
echo "TB-X606V Installation script..."
### Also edit the field that are required                    

# Reboot the device to fastboot mode
adb reboot bootloader

# Check for fastboot devices
fastboot devices

# Unlock the flashing mode using fastboot
fastboot flashing unlock

# Push the boot.img file to device
adb push boot.img /sdcard/Download/

# Patch the boot.img with Magisk app (inside device through app)
# Pull the patched image from the device magisk_patched-xyz.img
adb pull /sdcard/Download/magisk_patched-xyz.img

# Reboot the device back to fastboot mode
adb reboot bootloader

# Flash the patched boot.img to device
fastboot flash boot magisk_patched-xyz.img

# Reboot your device
fastboot reboot
