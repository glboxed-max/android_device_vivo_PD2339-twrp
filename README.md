# TWRP Device Tree for iQOO Neo9 Pro (PD2339 / V2339A)

Adapted from the vivo X100 (PD2309) tree by rtyutechstudio for the
iQOO Neo9 Pro, same MediaTek Dimensity 9300 (MT6989) platform.

## Device
| Item | Value |
| --- | --- |
| Codename | PD2339 (V2339A) |
| Model | iQOO Neo9 Pro |
| SoC | MediaTek Dimensity 9300 (MT6989) |
| Display | 1260x2800, 560dpi |
| OS base | Android 16 / OriginOS 6 (BP2A.250605.031.A3) |

## Build
```
repo init --depth=1 -u https://github.com/nebrassy/platform_manifest_twrp_aosp.git -b twrp-14
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
git clone -b main https://github.com/glboxed-max/android_device_vivo_PD2339-twrp device/vivo/PD2339
source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_PD2339-ap2a-eng
mka vendorbootimage
```

Output: out/target/product/PD2339/vendor_boot.img

## What was changed vs PD2309 tree
- product.version cmdline -> PD2339_A_16.2.13.1.W10
- kernel prebuilt -> dumped from this device (boot_b, LZ4-decoded)
- kernel modules -> stock vendor_boot platform fragment (matches stock kernel CRCs)
- fstab / recovery.fstab -> stock PD2339 fstab
- vintf manifests -> stock PD2339
- touch / haptic firmware -> PD2339 set (MODID 0xE01)
- txt flags partition names -> lk_a/lk_b, modem, preloader_raw; super size fixed
