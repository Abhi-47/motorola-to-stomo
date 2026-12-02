# Stomo OS Unified Builder — Motorola (Android 15 / 16 / 17)

**Developer / Builder:** `Ak-47(Abhi-47)`  
**Primary Tested Device:** Motorola Edge 50 Pro (`eqe`) — Android 16 (EROFS)  
**Supports:** Any Motorola device included in `#STOMO_DEVICES` (auto-detected via folder name or `flashfile.xml`)

> [!IMPORTANT]
> Large archives (`#STOMO_BASE`, `#STOMO_DEVICES`, `platform-tools`, and Stock Firmware) are **not** stored directly in this GitHub repository due to GitHub file size limits. Download them from the Google Drive links below.

---

## 📦 Required Downloads (Google Drive)

Download `#STOMO_BASE_v*.zip`, `#STOMO_DEVICES_v*.zip`, `plataform-tools-latest-windows.zip`, and firmware files from the shared Google Drive folder:

👉 **[Download All Required Files on Google Drive](https://drive.google.com/drive/folders/1T54Qh6_FJrtXd5uB8K8-HIU57K32ZdrW)**

| Package | Required For | Link |
|---|---|---|
| `#STOMO_BASE_v*.zip` | Stomo OS base patches, overlays, fonts, themes & apps | [Google Drive Folder](https://drive.google.com/drive/folders/1T54Qh6_FJrtXd5uB8K8-HIU57K32ZdrW) |
| `#STOMO_DEVICES_v*.zip` | Device-specific overlays (`-50-pro-eqe`, `-50-ultra-ctwo`, etc.) | [Google Drive Folder](https://drive.google.com/drive/folders/1T54Qh6_FJrtXd5uB8K8-HIU57K32ZdrW) |
| `plataform-tools-latest-windows.zip` | Windows `fastboot.exe` & `adb.exe` bundled into output | [Google Drive Folder](https://drive.google.com/drive/folders/1T54Qh6_FJrtXd5uB8K8-HIU57K32ZdrW) |
| Stock Motorola Firmware | `boot.img`, `init_boot.img`, `vendor_boot.img`, `dtbo.img`, `vbmeta*.img`, `super.img_sparsechunk.*`, `flashfile.xml` | [Google Drive Folder](https://drive.google.com/drive/folders/1T54Qh6_FJrtXd5uB8K8-HIU57K32ZdrW) |

Official Stomo OS updates & base releases: [t.me/getstomo](https://t.me/getstomo)

---

## 📁 Files in This Repository

- [`build_stomo.sh`](build_stomo.sh) — All-in-one Termux root ROM builder & flashable ZIP64 packager
- [`guide.txt`](guide.txt) — Plain-text build & flashing guide
- [`guide.pdf`](guide.pdf) — Printable 2-page colorful A4 guide
- [`push_to_phone.bat`](push_to_phone.bat) — Windows ADB helper to push `build_stomo.sh` to `/sdcard/Movies/`

---

## 📂 Phone Folder Layout (`/sdcard/Movies/`)

Place all downloaded files in `/sdcard/Movies/` (or `/sdcard/Documents/`):

```text
/sdcard/Movies/
├── build_stomo.sh
├── #STOMO_BASE_v*.zip            # Auto-picks newest
├── #STOMO_DEVICES_v*.zip         # Auto-picks newest
├── plataform-tools*.zip          # Windows fastboot/adb
└── eqe/                          # Folder named by codename (or stock/)
    ├── boot.img, init_boot.img, vendor_boot.img
    ├── dtbo.img, recovery.img, vbmeta.img, vbmeta_system.img
    ├── radio.img, BTFM.bin, dspso.bin, logo.bin
    ├── super.img_sparsechunk.0 .. N
    └── flashfile.xml / servicefile.xml
```

---

## 🚀 Quick Start in Termux (Root)

### 1. One-Time Termux Setup
```bash
pkg update && pkg upgrade -y
pkg install root-repo -y
pkg install tsu python unzip tar erofs-utils android-tools -y
termux-setup-storage
```

### 2. Run the Builder
Interactive mode (auto-detects newest zips, codename, `#android_XX`, new Base/Device features, and opens the Y/N Feature Selector):
```bash
bash /sdcard/Movies/build_stomo.sh
```

Or run directly via `su`:
```bash
su -c "/data/data/com.termux/files/usr/bin/bash /sdcard/Movies/build_stomo.sh"
```

Non-interactive Android 16 build (all features ON by default):
```bash
bash /sdcard/Movies/build_stomo.sh -y
```

### Key Features
- **Dynamic Auto-Detection:** Picks newest `#STOMO_BASE`, `#STOMO_DEVICES`, `platform-tools`, stock folder/zip codename, and `#android_XX` targets — plus auto-discovers any **new** `.sh` scripts, apps, or overlays (`[11+]`, ON by default) when you update Base or Device zips.
- **Interactive Feature Selector:** Supports single-item `[Y/N]` prompt (`9`), inline `9 n` / `9 y`, `[S]` Step-by-Step Y/N, comma/range multi-select (`1,2,3,10` or `1-8`), `[A]` All ON, `[N]` All OFF.
- **Safety & Verification:** Preserves exact `fs_config` + SELinux `file_contexts`, deduplicates `OverlayConfig` `config.xml` across all partitions, clears `boot-framework*` caches when `framework.jar` is patched, patches `vbmeta*` (`0x03`), includes `boot`/`init_boot`/`vendor_boot`/`dtbo`/`vendor_dlkm`/firmware, and generates `#FLASH_STOMO_EN.bat` + dated Store ZIP64 (`STOMO_OS_<codename>_A<ver>_<YYYYMMDD>.zip`).

---

## ⚡ Flashing on Windows PC

1. Copy `/sdcard/Movies/STOMO_OUTPUT_<codename>_A<ver>/STOMO_OS_<codename>_A<ver>_<YYYYMMDD>.zip` to your PC and extract it.
2. Reboot phone into Bootloader: `adb reboot bootloader` (or **Vol Down + Power**).
3. Double-click `#FLASH_STOMO_EN.bat`.
4. Choose **`[1] Format data`** for a clean install and wait for bootloader + `fastbootd` dynamic partitions to finish.
