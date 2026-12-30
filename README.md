# OrangeFox Recovery for the Samsung Galaxy M13 (`m13`)

Unofficial OrangeFox R12.0 device tree (`fox_12.1` branch) for the **SM-M135M**.

> **Not tested on a device yet.** The recovery reached its main screen in an
> emulator with a simulated 1080×2408 display. Touch, brightness, USB, the SD
> card and writing to partitions can only be tested on the phone.

**Do not use it on other models.** It was not built for or checked against the
SM-M135F, SM-M135FU or the Galaxy M13 5G (SM-M136B), which has different hardware.

## Device specifications

| | |
|---|---|
| Model / codename | SM-M135M / `m13` (product `m13ub`) |
| SoC | Samsung Exynos 850 (`universal3830`), 8× Cortex-A55 up to 2.0 GHz |
| GPU | Mali-G52 |
| Display | 6.6" LCD, 1080×2408, V-shaped center notch |
| Panels supported by the kernel | FT8720, HX83112F, ILI7807 |
| Touch controllers | FocalTech, Himax, Ilitek (firmware built into the kernel) |
| Storage | eMMC and microSD |
| Battery | 5000 mAh |
| Launch Android version | Android 12 |

## Recovery image

| | |
|---|---|
| Base firmware | `M135MUBSEEZE2` (Android 14, May 2026 security patch) |
| Kernel | Stock 4.19.198, arm64, unmodified |
| DTB and DTBO | Stock, unmodified |
| Userspace | 32-bit ARM, like the stock recovery |
| Boot header | v2, 2048-byte pages |
| Recovery partition | 55,574,528 bytes (53 MiB) |
| Dynamic partitions | `system`, `vendor`, `product`, `odm` |

## Status

| Feature | Status |
|---|---|
| Interface and colors | Works in the emulator |
| Boot, touch, brightness, battery | Needs testing on a device |
| ADB, MTP, fastbootd | Needs testing on a device |
| microSD and USB OTG | Needs testing on a device |
| Backup, restore and flashing | Needs testing on a device |
| `/data` decryption | Not supported |
| Vibration | Disabled |

Without decryption, internal storage only opens after **Format Data**, which
erases everything. If the ROM encrypts `/data` again, the recovery can no longer
read it. Use an SD card, a USB OTG drive or `adb sideload` to install files.

## Building

1. Get the OrangeFox `fox_12.1` source with
   [orangefox_sync.sh](https://gitlab.com/OrangeFox/sync) (`--branch 12.1`).
   Run the next steps from the top of the source.
2. Clone this tree:

   ```bash
   git clone -b fox_12.1 https://github.com/zanfss0/android_device_samsung_m13-orangefox device/samsung/m13
   ```

3. Extract the kernel, DTB and DTBO. Samsung's binaries are not included here.
   `recovery.img` is inside the firmware's `AP_*.tar.md5`:

   ```bash
   lz4 -d recovery.img.lz4 recovery.img
   python3 device/samsung/m13/tools/extract-stock.py recovery.img
   ```

4. Apply the color patch:

   ```bash
   git -C bootable/recovery apply "$PWD/device/samsung/m13/patches/bootable_recovery-exynos850-colors.patch"
   ```

5. Build:

   ```bash
   export FOX_BUILD_DEVICE=m13
   source build/envsetup.sh
   lunch twrp_m13-eng
   mka adbd recoveryimage
   ```

The images are written to `out/target/product/m13/`. After changing
`BoardConfig.mk`, run `mka installclean` before building again.

## Installing

1. Back up your data. Unlocking the bootloader **erases everything** and
   permanently trips Knox.
2. Keep the full stock firmware and Odin ready so you can go back.
3. With the bootloader unlocked, use Odin's **AP** slot to flash a tar containing
   `recovery.img` and a `vbmeta.img` with verification disabled (`--flags 3`).
   Turn off **Auto Reboot**. The tar made by the build only has the recovery.
4. Keep the USB cable connected. Hold **Volume Down + Power** until the screen
   turns off, then switch to **Volume Up + Power**. If Android starts first, it
   may restore the stock recovery.
5. Before anything else, back up **EFS, Sec EFS and CP EFS** to an SD card. They
   hold the IMEI and calibration data. Never share them.

If something fails, get the log with `adb pull /tmp/recovery.log` and remove the
serial number before sharing it.

## Technical notes

- **SELinux must stay on `enforce`.** The stock kernel is built without
  `SECURITY_SELINUX_DEVELOP`, so it refuses permissive mode. With
  `androidboot.selinux=permissive`, `init` aborts and the phone reboots. The
  recovery's own domains are already permissive in its policy.
- **Colors:** the display driver reports BGRA but shows RGBA. The patch in
  `patches/` handles this. Without it, red and blue are swapped.
- **Size:** the stock kernel takes 32 MB of the 53 MiB partition, so the `nano`
  editor was left out.

## Credits

- [OrangeFox](https://gitlab.com/OrangeFox) and TeamWin
- [zgabas](https://github.com/zgabas/twrp_device_samsung_m13): Galaxy M13 TWRP tree
- [xlwnx](https://github.com/xlwnx/device_samsung_m12-twrp): Galaxy M12 TWRP tree
  (USB setup and Exynos 850 color fix)

---

Made with **Anthropic Claude Opus 5.6**.
