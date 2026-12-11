# Realme C11 2020 (RMX2185) — Stock-Parity Kernel + KernelSU-Next v3.2.0-legacy

> **Firmware Compatibility:** This custom kernel is built **strictly for stock firmware Realme UI 1.0 (Android 10 / Q)** on **Realme C11 2020 (`RMX2185` / `RM6765`, MediaTek Helio G35 MT6765, arm64)**. Do **not** flash on Realme UI 2.0 / Android 11+ or custom ROMs with incompatible vendor blobs.

Stock-parity Linux `4.9.190+` kernel with **KernelSU-Next `v3.2.0-legacy`** built-in.

## Supported Target
- **Device**: Realme C11 2020 (`RMX2185` / `RM6765`)
- **SoC**: MediaTek Helio G35 (`MT6765`, arm64)
- **Firmware**: **Realme UI 1.0 — Android 10 (Stock)**
- **Kernel Version**: `4.9.190+ SMP preempt mod_unload modversions aarch64`

## Highlights
- **Zero Bloat / 100% Stock Parity**: No OC/UV, no custom governor/scheduler/TCP/ZRAM/LMK tweaks, byte-for-byte identical DTB (`mtk.dtb`), and preserved stock `vermagic`.
- **KernelSU-Next `v3.2.0-legacy` (Manual Hooks)**: `CONFIG_KSU_MANUAL_HOOK=y` (`KPROBES` disabled), **SELinux Enforcing** preserved (`u:r:ksu:s0` / `u:r:su:s0`).
- **Full Stock OEM Vendor Module Compatibility**:
  - Restores Realme's stock 48-byte `struct mutex` and `struct rw_semaphore` ABI layout (`offsetof(struct module, init) == 352`) so all stock `/vendor/lib/modules/*.ko` (`wmt_drv`, `wmt_chrdev_wifi`, `wlan_drv_gen4m`, `bt_drv`, `gps_drv`, `fmradio_drv`, `fpsgo`) initialize cleanly.
  - Allows stock vendor `.ko` loading despite `genksyms` CRC drift while preserving `CONFIG_MODVERSIONS=y`.
- **Linux 4.9 FBE Allowlist Persistence**: Fixes `init_session_keyring` + `override_creds(ksu_cred)` during `/data/adb/ksu/.allowlist` read/write with `on_boot_completed` fallback retry.

## Build Requirements
- AOSP Clang `9.0.3` (`clang-r353983c`)
- GCC 4.9 (`aarch64-linux-android-4.9` and `arm-linux-androideabi-4.9`)
- Python 2.7 (for MTK `tools/dct/DrvGen.py`)

## Build Steps
```bash
# 1. Setup KernelSU-Next v3.2.0-legacy and apply Linux 4.9 FBE patch
curl -LSs "https://raw.githubusercontent.com/KernelSU-Next/KernelSU-Next/next/kernel/setup.sh" | bash -s v3.2.0-legacy
git -C KernelSU-Next apply ../patches/kernelsu-next-4.9-fbe.patch

# 2. Build Image.gz-dtb (configure toolchain paths inside build.sh or via env)
./build.sh
```

## Flashing
- **Recommended (OrangeFox / TWRP)**: Flash `AnyKernel3-ksun-v3.2.0-rmx2185.zip` directly from recovery.
- **Alternative (Fastboot / Recovery Image)**: Flash `boot-ksun-v3.2.0-rmx2185.img` to the `boot` partition.
