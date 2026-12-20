# AERA Recovery Project Device Tree — Google Pixel 7a (`google/lynx`)

**Status: UNTESTED port, prepared 21 Dec 2026.** Adapted from the hardware-verified
cheetah tree by Miustone (https://github.com/Miustone/android_device_google_cheetah-AERA),
same gs201 / Tensor G2 platform. Nothing here has booted on lynx yet.

- **Maintainer:** hiemz
- **Target Branch:** `aera-16.0`
- **Build Target:** `vendorbootimage` (GKI `vendor_boot` v4, 64 MB partition)
- **Target OS / Kernel:** Resurrected Remix lynx, kernel `6.1.162-android14-11-maybe-dirty`

## lynx adaptations vs cheetah
- Display 1080x2400 @ 90 Hz, panel S6E3FC5 (`panel-samsung-s6e3fc5.ko`)
- Touch GT9895: `goodix_brl_touch` + `focal_touch` + `goog_touch_interface`,
  `heatmap`, `touch_offload`, `touch_bus_negotiator` (syna_touch removed)
- Charger/PMIC MAX77759 module set (max77779 set removed)
- dtbo.img from RR lynx, vendor_kernel_dtb.img = DTB 4.2 (886583 byte, sha256 a9852f0d...)
- All bundled .ko taken from RR lynx vendor_dlkm so vermagic matches the
  `6.1.162-android14-11-maybe-dirty` kernel. They will NOT load on a stock-vermagic kernel.

## Known gaps / TODO before first flash
- Wi-Fi: lynx uses Qualcomm WCN6855, cheetah Broadcom stack removed.
  `wlan.ko` (15.5 MB) + cnss modules + WCN6855 firmware not bundled yet.
- `BOARD_SUPER_PARTITION_SIZE` / `AERA_DYNAMIC_FULL_SIZE` still carry cheetah values
  (8531214336); verify against the device (`lpdump` / fastboot getvar) before building.
- Brightness max/default still cheetah values (4095/2047); verify on panel.
- Build fingerprint in twrp_lynx.mk still generic; set to the installed ROM build.

## Build
```bash
git clone -b aera-16.0 <this repo> device/google/lynx
source build/envsetup.sh
lunch twrp_lynx-bp2a-eng
mka libaera_a17_compat storageproxyd_recovery adbd vendorbootimage
```

## Safety
Back up `vendor_boot` on both slots before flashing. Verify the built image is
vendor_boot v4, <= 64 MB, and that the platform ramdisk fragment (frag 0) is
byte-identical to the installed ROM's vendor_boot before flashing one slot.
