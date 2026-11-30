<p align="center">Language / 语言: <a href="README.md">中文</a> | Current: English (click 中文 to switch)</p>


## English

An OpenCore EFI for **Lenovo ThinkCentre neo P600IRH-02 (neo P600 desktop)**. It targets **Intel Core i5-13420H / Intel UHD Graphics A7A8** and has been verified on **macOS 26.7.1 (25G241)**. The goal is not merely "to boot", but to provide working iGPU acceleration and everyday peripheral support on this Raptor Lake-H desktop platform.

### Download the EFI: two separate packages

- **Non-accelerated / SAFE EFI (use this first)**: [ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip)
  - Characteristics: `boot-args` contains `-igfxvesa`, uses WhateverGreen, SMBIOS spoof `0x3E9B`.
  - Purpose: first installation, first boot into macOS, and fallback if acceleration fails.
- **Accelerated / ACCEL EFI (switch only after installing the pkg)**: [ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip)
  - Characteristics: `-allow3d -disablegfxfirmware`, uses WhateverXe + `AMFIAnchor`.
  - Purpose: used after entering macOS to enable Metal 2 acceleration.
- The old file `ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip` has exactly the same content as ACCEL; it is only an older name and can be ignored. These instructions use only the explicit SAFE / ACCEL names.
- Releases page: [https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest)
- Each ZIP extracts to an `EFI` folder. **Never mix files from the two packages**; always replace the whole folder.

### Release assets

| File | Purpose | SHA256 |
|---|---|---|
| [SAFE EFI ZIP](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip) | Non-accelerated installation EFI, for first install / fallback | `baf52b4d16dd411c20915afb845714c19e1c52a4d74ae16b3c01fd87b78129d3` |
| [ACCEL EFI ZIP](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip) | Final acceleration EFI, switch to it after installing the pkg | `5adb8397ee37db4c8e168bda547d2c6eafe3ca6bc8c1e919c289a21d0aced194` |
| [WhateverXe Graphics 0.4.5 pkg](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/WhateverXe-Graphics-0.4.5.pkg) | Graphics driver/patch installed after entering macOS; **required before switching to the acceleration EFI** | `f6ec2bdcc4d826d9b5be4858da5f4c1b79cc5872ee93ab0ba9abfc3609e9aa37` |
| [Acceleration verification script](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-P600-WEX-verify-step3.sh) | Run in macOS Terminal to check CPU and Metal, then save a report | `6456e300f2eb154e8c05474ccb46687f9062e1214ad93e6e2d88fd32b47dc91c` |

How to use the pkg: first boot macOS with the SAFE EFI, double-click `WhateverXe-Graphics-0.4.5.pkg` to install it, reboot, and then replace the entire `EFI` folder on the EFI partition with the one from the ACCEL ZIP.

How to use the script: open Terminal, type `bash ` (leave a trailing space), drag the downloaded `.sh` file into the Terminal window, and press Enter. Detailed results are saved to the `wex-report` folder on the Desktop.

> [!IMPORTANT]
> Follow this order for the first installation. Do not skip the pkg driver.

### First-use order: boot without acceleration, install the pkg, then replace the acceleration EFI

1. Download the **SAFE EFI ZIP** and extract it; the EFI partition of the USB drive should contain only this ZIP's `EFI` folder. Use it for the first installation/first boot into macOS (characteristics: `-igfxvesa`, WhateverGreen only, 0x3E9B spoof) and confirm that macOS boots normally.
2. After entering macOS, first install `WhateverXe-Graphics-0.4.5.pkg` from the Release assets and reboot to confirm the system is normal. This is a pkg driver/patch and cannot be replaced by copying files in Windows.
3. Shut down and return to Windows. Copy the currently working SAFE `EFI` folder somewhere as a backup. Then download the **ACCEL EFI ZIP** and extract it, **delete** the existing `EFI` folder on the USB drive or internal drive EFI partition, and copy the ACCEL ZIP's entire `EFI` folder into place. Do not copy only `config.plist` or individual kexts; replace the whole folder.
4. Boot again, perform **ResetNVRAM** once in OpenCore, then enter macOS and confirm that System Information / About This Mac shows Intel Iris Xe / Metal 2. You can also run the verification script from the Release assets.
5. **Warning: Do not use the ACCEL EFI before installing the pkg; it may cause a black screen. If accelerated boot results in a black screen, overwrite the EFI partition with the entire `EFI` folder from the SAFE ZIP again, confirm that you can boot, and then continue troubleshooting.**

### Installation Guide (Complete Steps)

#### 1. Prepare the USB drive and obtain the official macOS installer

- Prepare a USB drive of **32 GB or larger**. Creating the installer will erase the drive, so back up all data on it first.
- Recommended: search for and download the official macOS installer from the **Apple App Store** (currently verified version: macOS 26.7.1).
- If you already have a working macOS system, open Terminal and run the following command to fetch the full installer:

  ```bash
  softwareupdate --fetch-full-installer --full-installer-version 26.7.1
  ```

  When the download finishes, the installer is usually at `/Applications/Install macOS 26.app` (the exact name depends on the downloaded version).
- **Do not use unverified "one-click/lazy" images or images with EFI already integrated.** This guide only accepts USB drives created from the official Apple installer.

##### Downloading the official macOS installer on Windows / online download via Recovery

- On Windows, you can use the GitHub open-source project [gibMacOS](https://github.com/corpnewt/gibMacOS) to download the official Apple installer: download the project ZIP, extract it, run `gibMacOS.bat`, select a version (such as 26.7.1 or the latest), and download `InstallAssistant.pkg` / the full installer.
- Only accept downloads from **Apple's official CDN**; do not use forum "one-click/lazy" packages or images with EFI already integrated.
- If you are not making a USB drive yet, select **Recovery / macOS Recovery** in the OpenCore boot menu (if the Minimal Boot / Recovery entry is enabled in the configuration) to enter the recovery environment, then choose "Reinstall macOS" to download online. This method depends on Apple's recovery servers being reachable; if it fails, fall back to gibMacOS.
- For the subsequent installation, it is still recommended to boot from a USB drive using this project's EFI.

#### 2. Create the bootable USB drive (macOS)

Use `createinstallmedia` bundled with the installer on macOS:

```bash
sudo "/Applications/Install macOS 26.app/Contents/Resources/createinstallmedia" \
  --volume "/Volumes/你的U盘卷名" \
  --nointeraction
```

- Replace `/Volumes/你的U盘卷名` with the actual volume name shown in Finder / Disk Utility, for example `/Volumes/USB`.
- Also replace `Install macOS 26.app` with the name of the installer you actually downloaded.
- This command will **erase the specified volume**. Before running it, confirm again that the selected volume is the USB drive, not the system disk or another external drive.

#### 2. Create the bootable USB drive (Windows)

- Windows cannot run `createinstallmedia` directly. It is recommended to borrow a Mac, an existing Hackintosh, or a macOS virtual machine to create the drive.
- If you must use a Windows tool, use only a **trusted tool** to write content extracted from the official Apple installer. **Never write an image from an unknown source.**
- Regardless of the method, the target disk must be that 32 GB+ USB drive. **Do not select the system disk.**

#### 3. Replace the EFI on the USB drive

1. For the first installation, download the **SAFE EFI ZIP** and extract it to get the `EFI` folder. After installing the pkg, download the **ACCEL EFI ZIP** and overwrite it in the same way.
2. Mount the USB drive's EFI partition.
3. Delete the existing `EFI` folder on the USB drive (back it up first).
4. Copy the extracted `EFI` folder from the corresponding ZIP **as a whole** to the root of the EFI partition; when switching to ACCEL, also replace the whole folder, not just part of it.
5. Confirm the final paths are:
   - `EFI/BOOT/BOOTX64.efi`
   - `EFI/OC/OpenCore.efi`
   - `EFI/OC/config.plist`

- **SAFE and ACCEL are two complete packages; never mix their internal files.** Use SAFE for the first installation / black-screen fallback; switch to ACCEL only after installing `WhateverXe-Graphics-0.4.5.pkg`. See "First-use order" above.

**macOS mount example:**

```bash
diskutil list
sudo diskutil mount diskXs1
```

- Replace `diskXs1` with the **USB drive's FAT32 EFI partition** shown by `diskutil list`. Do not copy the partition number of the system disk.
- After mounting, it is usually at `/Volumes/EFI`. After confirming it is really the USB EFI partition, run:

```bash
rm -rf /Volumes/EFI/EFI
cp -R /path/to/unzipped/EFI /Volumes/EFI/EFI
```

**Once again: only work on the USB drive. Do not select the system disk.**

**Windows GUI method (DiskGenius / BOOTICE):**

- Open DiskGenius, select only the **USB drive** in the left pane, find its FAT32 EFI partition, right-click and choose "Assign Drive Letter", for example `S:`.
- You can also use BOOTICE's partition management to confirm the USB EFI partition and assign a drive letter.
- After assigning the letter, open `S:\` in File Explorer, delete the existing `EFI` folder, then copy the extracted `EFI` folder to `S:\EFI`.
- **Select only the USB drive; choosing the system disk by mistake will break the Windows bootloader.**

**Windows command-line method (diskpart):**

```text
diskpart
list disk
select disk X
list partition
select partition 1
assign letter=S
exit
```

- The `X` in `select disk X` must be the number that matches the **USB drive** in both capacity and model in `list disk`.
- `select partition 1` is only an example; use `detail partition` to confirm it is the FAT32 EFI partition.
- **Select only the USB drive. Never select the system disk.**

#### 4. BIOS settings

- Boot mode: **UEFI**
- **Disable Secure Boot**
- **Disable CSM**
- **Enable VT-x**
- Disable Windows "Fast Startup"
- If it still cannot boot after the above settings, try **disabling Above 4G Decoding / Resize BAR**.

#### 5. First-time macOS installation

1. Power on and press Lenovo **F12**, then select the USB boot entry marked **UEFI**.
2. In the OpenCore menu, choose **Install macOS**.
3. In Recovery, open Disk Utility and erase the target disk as **GUID Partition Map + APFS**.
4. Start the installation. The system will restart several times; **boot from the USB drive every time to continue the installation**.
5. Remove the USB drive only after the installation is complete.

#### 6. After installation

- After installing `WhateverXe-Graphics-0.4.5.pkg` and confirming acceleration works, copy the **entire `EFI` folder from the ACCEL ZIP** to the internal drive's EFI partition (back up first; keep other boot files if you dual-boot). If you only want a stable setup, you can keep using the SAFE EFI.
- Regenerate the three identifiers (see "Important: Must Do Before Use" below).
- If the boot entry disappears, choose **ResetNVRAM** once in OpenCore.

### Tested Environment

| Item | Value |
|---|---|
| Machine | Lenovo ThinkCentre neo P600IRH-02 |
| CPU | Intel Core i5-13420H, 2.6 GHz, 8 cores / 12 threads |
| Memory | 16 GB |
| GPU | Intel UHD Graphics (Raptor Lake-H) |
| GPU Device ID | `0xa7a8`, Revision `0x0004` |
| Display | V2255, 1920 x 1080 @ 60 Hz, HDMI |
| Wi-Fi | Realtek RTL8852BE |
| Bluetooth | Realtek combo `0x0bda:0x4853` |
| Wired Ethernet | Realtek RTL8111 |
| SMBIOS | `iMac20,1` |
| OpenCore | 1.0.8 RELEASE |
| macOS | 26.7.1, Build `25G241` |

### Verified Working Features

#### 1. iGPU Acceleration

- The prerequisite is to install the Graphics pkg in the order above before switching to the acceleration EFI.
- Uses WhateverXe + Lilu + `AMFIAnchor` + AMFIAnchorInjector to drive the A7A8.
- System Information shows:
  - `Intel UHD Graphics (Raptor Lake-H)`
  - `Device ID: 0xa7a8`
  - `VRAM (Dynamic, Max): 1536 MB`
  - `Metal Support: Metal 2`
- Output: 1920 x 1080 @ 60 Hz, primary display online.

#### 2. CPU Name Display

- Uses a RestrictEvents hybrid approach:
  - boot-args: `revcpu=1 revpatch=cpuname`
  - NVRAM: `revcpuname=Intel Core i5-13420H`
  - `ProcessorType=3841` (`0x0F01`, matching the 8-core Apple CPU identifier)
- About This Mac shows the full `Intel Core i5-13420H` instead of Unknown.
- This patch only corrects the displayed name; it does not change CPU microcode or performance.

#### 3. Bluetooth

- Uses BlueToolFixup + RealtekBluetoothFirmware.
- Controller: `0x0bda:4853`, firmware `v64888 c4732`.
- Uses `-btlfxallowanyaddr` to bypass the Bluetooth address check in newer macOS versions.
- Verified that phones, headphones, and other Bluetooth devices can be scanned and discovered.

#### 4. Wi-Fi

- Uses AirPort_RTW89 0.4.0 + IO80211FamilyLegacy + IOSkywalkFamily.
- Recognized as `RTL8852BE (AirPort_RTW89 0.4.0)`.
- Wi-Fi scanning and connection work.

#### 5. Others

- Wired Ethernet: RealtekRTL8111
- Audio: AppleALC, `alcid=13`
- Sensors: VirtualSMC / SMCProcessor / SMCSuperIO
- NVMe optimization: NVMeFix
- USB: XHCI-unsupported
- Clean boot: no `-v`, no `debug=0x100`, no OpenCore file logging.

### Current boot-args

```text
keepsyms=1 -allow3d -disablegfxfirmware npci=0x2000 alcid=13 -btlfxallowanyaddr revcpu=1 revpatch=cpuname
```

### Known Issue: Sleep Hangs the Machine (Disable Sleep)

On this machine **manual sleep hangs hard at the S3 entry point** — keyboard and mouse stop responding and the only way out is holding the power button. This is not the GPU acceleration failing; it is the desktop platform's power-management path. Entering S3 involves the ACPI `_PRW` data, the XHCI wake sources, and the `-disablegfxfirmware` host-scheduler path all at once, and the Lenovo desktop BIOS deep-sleep policy does not match what macOS expects.

A desktop does not need sleep, so keep it disabled. In Terminal:

```bash
sudo pmset -a sleep 0 disksleep 0 powernap 0 standby 0 autopoweroff 0 hibernatemode 0 womp 0
sudo pmset -a powerbutton 0
```

Or run the script in this repository, which prints the state before and after:

```bash
sudo sh scripts/disable-sleep.sh
```

- `sleep 0` only disables **idle** sleep. The Sleep item in the Apple menu still works, so do not use it.
- In System Settings → Energy, turn off **Power Nap** and **Wake for network access**.
- Display sleep (`displaysleep`) is independent and safe to keep; `displaysleep 0` keeps the screen on too.
- To investigate later: test manual sleep with the SAFE EFI (`-igfxvesa`, no acceleration). If SAFE also hangs it is an ACPI/USB platform problem and needs `_PRW`/GPRW patches plus USB port mapping; if only ACCEL hangs it is the WhateverXe acceleration wake path. After a power cycle, `pmset -g log | grep -iE "sleep|wake|failure"` shows where it stopped.

### Important: Must Do Before Use

The three identifiers in this repository are **placeholders** and cannot be used on a real machine:

- `SystemSerialNumber = C02RELEASE0001`
- `MLB = C02RELEASE0001A1A`
- `SystemUUID = 00000000-0000-4000-8000-000000000000`

Regenerate the three identifiers with OpenCore Configurator / ProperTree / an online generator before use. Otherwise iMessage, FaceTime, Apple ID, or activation-related features may not work properly.

This EFI is tuned for the hardware IDs and firmware environment listed above. A machine with the same CPU but a different motherboard, BIOS, display interface, or Wi-Fi card is not guaranteed to boot directly.

### Known Not Individually Verified

- HEVC / H.264 hardware encode/decode throughput
- AirPlay / Handoff / Continuity
- DisplayPort path (currently verified via HDMI)
- Other macOS versions

Sleep is not "unverified" — it is a known hang, see "Known Issue: Sleep Hangs the Machine" above.

### Directory Structure

```text
EFI/
├── BOOT/
│   └── BOOTX64.efi
└── OC/
    ├── OpenCore.efi
    ├── config.plist
    ├── Kexts/
    ├── Drivers/
    └── Resources/

scripts/
└── disable-sleep.sh
```

### Credits

- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg)
- [Lilu](https://github.com/acidanthera/Lilu)
- [WhateverXe](https://github.com/b00t0x/WhateverXe)
- [RestrictEvents](https://github.com/acidanthera/RestrictEvents)
- [BlueToolFixup / BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM)
- [VirtualSMC](https://github.com/acidanthera/VirtualSMC)
- [AppleALC](https://github.com/acidanthera/AppleALC)
- [NVMeFix](https://github.com/acidanthera/NVMeFix)
- [AirPort_RTW89](https://github.com/OpenIntelWireless/AirPort_RTW89)
- [gibMacOS](https://github.com/corpnewt/gibMacOS)

