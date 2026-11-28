<a id="top"></a>

# ThinkCentre neo P600 / i5-13420H macOS EFI

<p align="center"><a href="#english">English</a> | <a href="#chinese">中文</a></p>

<a id="chinese"></a>

## 中文说明

面向 **Lenovo ThinkCentre neo P600IRH-02（neo P600 台式机）** 的 OpenCore EFI。适用于 **Intel Core i5-13420H / Intel UHD Graphics A7A8**，已在 **macOS 26.7.1（25G241）** 验证。目标不是“能进系统”，而是在该 Raptor Lake-H 台式机平台上实现可用的核显加速和日常外设功能。

### 下载 EFI

- 发布 ZIP：[ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip)
- Release 页面：[https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest)
- 请下载上面的 ZIP 并解压，得到 `EFI` 文件夹；后面制作启动 U 盘时会用到。

### 安装教程（完整步骤）

#### 1. 准备 U 盘并获取官方 macOS 安装器

- 准备一个 **32GB 以上** U 盘；制作过程会清空 U 盘，请提前备份 U 盘中的所有数据。
- 推荐从 **Apple App Store** 搜索并下载官方 macOS 安装器（当前验证版本为 macOS 26.7.1）。
- 如果已有一台可运行的 macOS，也可以打开“终端”执行以下命令获取完整安装器：

  ```bash
  softwareupdate --fetch-full-installer --full-installer-version 26.7.1
  ```

  下载完成后，安装器通常位于 `/Applications/Install macOS 26.app`（具体名称以实际版本为准）。
- **不要使用来源不明的“懒人版/已集成 EFI”镜像**；本教程只接受从 Apple 官方安装器制作的 U 盘。

#### 2. 制作 macOS 启动 U 盘（macOS）

在 macOS 上用安装器自带的 `createinstallmedia`：

```bash
sudo "/Applications/Install macOS 26.app/Contents/Resources/createinstallmedia" \
  --volume "/Volumes/你的U盘卷名" \
  --nointeraction
```

- 把 `/Volumes/你的U盘卷名` 换成 U 盘在“访达/磁盘工具”中显示的实际卷名，例如 `/Volumes/USB`。
- 同时把 `Install macOS 26.app` 换成你实际下载的安装器名称。
- 此命令会**清空指定卷**，执行前再次确认选中的是 U 盘，不是系统盘或移动硬盘。

#### 2. 制作 macOS 启动 U 盘（Windows）

- Windows 无法直接运行 `createinstallmedia`。建议借一台 Mac、已有黑苹果或 macOS 虚拟机完成制作。
- 如果必须使用 Windows 工具，请只使用**可信工具**写入从 Apple 官方安装器提取的内容；**禁止写入来源不明的镜像**。
- 无论用哪种方式，目标盘都必须是那块 32GB+ 的 U 盘，**不要选系统盘**。

#### 3. 替换 U 盘上的 EFI

1. 下载上面的 Release ZIP 并解压，得到 `EFI` 文件夹。
2. 挂载 U 盘的 EFI 分区。
3. 删除 U 盘上原有的 `EFI` 文件夹。
4. 把解压出的 `EFI` 文件夹复制到 EFI 分区根目录。
5. 确认最终路径为：
   - `EFI/BOOT/BOOTX64.efi`
   - `EFI/OC/OpenCore.efi`
   - `EFI/OC/config.plist`

**macOS 挂载示例：**

```bash
diskutil list
sudo diskutil mount diskXs1
```

- `diskXs1` 请替换为 `diskutil list` 中 **U 盘的 FAT32 EFI 分区**，不要复制系统盘的分区号。
- 挂载后通常位于 `/Volumes/EFI`。确认它确实是 U 盘 EFI 分区后，再执行：

```bash
rm -rf /Volumes/EFI/EFI
cp -R /path/to/unzipped/EFI /Volumes/EFI/EFI
```

**再次强调：只操作 U 盘，不要选系统盘。**

**Windows 图形方式（DiskGenius / BOOTICE）：**

- 打开 DiskGenius，左侧只选择 **U 盘**，找到其 FAT32 EFI 分区，右键“分配盘符”，例如 `S:`。
- 也可用 BOOTICE 的分区管理功能确认 U 盘 EFI 分区并分配盘符。
- 分配后在资源管理器打开 `S:\`，删除原有 `EFI` 文件夹，再把解压出的 `EFI` 文件夹复制到 `S:\EFI`。
- **只选择 U 盘；误选系统盘会破坏 Windows 引导。**

**Windows 命令方式（diskpart）：**

```text
diskpart
list disk
select disk X
list partition
select partition 1
assign letter=S
exit
```

- `select disk X` 中的 `X` 必须是 `list disk` 里容量和型号都匹配 **U 盘** 的编号。
- `select partition 1` 只是示例；请用 `detail partition` 确认它是 FAT32 EFI 分区。
- **只选择 U 盘，绝不选择系统盘。**

#### 4. BIOS 设置

- 启动模式：**UEFI**
- **关闭 Secure Boot**
- **关闭 CSM**
- **开启 VT-x**
- 在 Windows 中关闭“快速启动”
- 如果按上述设置仍无法启动，再尝试 **关闭 Above 4G Decoding / Resize BAR**。

#### 5. 首次安装 macOS

1. 开机按联想 **F12**，选择带 **UEFI** 字样的 USB 启动项。
2. OpenCore 菜单选择 **Install macOS**。
3. 进入恢复环境后打开“磁盘工具”，把目标盘抹掉为 **GUID 分区图 + APFS**。
4. 开始安装；安装过程会多次重启，**每次都从 U 盘启动继续安装**。
5. 安装完成后再拔掉 U 盘。

#### 6. 安装后

- 把这份 EFI 复制到内部硬盘的 EFI 分区（操作前做好备份；双系统请保留其他引导文件）。
- 重新生成三码（见下方“重要：使用前必须做的事”）。
- 如果引导项丢失，可在 OpenCore 里执行 **ResetNVRAM** 一次。

### 测试环境

| 项目 | 值 |
|---|---|
| 主机 | Lenovo ThinkCentre neo P600IRH-02 |
| CPU | Intel Core i5-13420H，2.6 GHz，8 核 / 12 线程 |
| 内存 | 16 GB |
| GPU | Intel UHD Graphics (Raptor Lake-H) |
| GPU Device ID | `0xa7a8`，Revision `0x0004` |
| 显示器 | V2255，1920 x 1080 @ 60 Hz，HDMI |
| Wi-Fi | Realtek RTL8852BE |
| 蓝牙 | Realtek combo `0x0bda:0x4853` |
| 有线网卡 | Realtek RTL8111 |
| SMBIOS | `iMac20,1` |
| OpenCore | 1.0.8 RELEASE |
| macOS | 26.7.1，Build `25G241` |

### 已实现并验证的功能

#### 1. 核显 GPU 加速

- 使用 WhateverXe + Lilu + `AMFIAnchor` + AMFIAnchorInjector 驱动 A7A8。
- 系统报告显示：
  - `Intel UHD Graphics (Raptor Lake-H)`
  - `Device ID: 0xa7a8`
  - `VRAM (Dynamic, Max): 1536 MB`
  - `Metal Support: Metal 2`
- 输出：1920 x 1080 @ 60 Hz，主屏在线。

#### 2. CPU 名称显示

- 使用 RestrictEvents 混合方案：
  - boot-args：`revcpu=1 revpatch=cpuname`
  - NVRAM：`revcpuname=Intel Core i5-13420H`
  - `ProcessorType=3841`（`0x0F01`，匹配 8 核 Apple CPU 标识）
- “关于本机”显示完整 `Intel Core i5-13420H`，不再是未知。
- 该补丁只修正显示名称，不代表改变 CPU 微码或性能。

#### 3. 蓝牙

- 使用 BlueToolFixup + RealtekBluetoothFirmware。
- 控制器：`0x0bda:4853`，固件 `v64888 c4732`。
- 通过 `-btlfxallowanyaddr` 绕过新版 macOS 的蓝牙地址校验。
- 已验证可以扫描并发现手机、耳机等蓝牙设备。

#### 4. 无线网卡

- 使用 AirPort_RTW89 0.4.0 + IO80211FamilyLegacy + IOSkywalkFamily。
- 识别为 `RTL8852BE (AirPort_RTW89 0.4.0)`。
- Wi-Fi 扫描连接可用。

#### 5. 其他

- 有线网卡：RealtekRTL8111
- 声卡：AppleALC，`alcid=13`
- 传感器：VirtualSMC / SMCProcessor / SMCSuperIO
- NVMe 优化：NVMeFix
- USB：XHCI-unsupported
- 无 `-v`、无 `debug=0x100`、无 OpenCore 文件日志，启动干净。

### 当前 boot-args

```text
keepsyms=1 -allow3d -disablegfxfirmware npci=0x2000 alcid=13 -btlfxallowanyaddr revcpu=1 revpatch=cpuname
```

### 重要：使用前必须做的事

本仓库中的三码是**占位符**，不能直接用于真实机器：

- `SystemSerialNumber = C02RELEASE0001`
- `MLB = C02RELEASE0001A1A`
- `SystemUUID = 00000000-0000-4000-8000-000000000000`

请在使用前用 OpenCore Configurator / ProperTree / 在线生成器重新生成三码，否则可能导致 iMessage、FaceTime、Apple ID 或激活相关功能异常。

本 EFI 针对上述硬件 ID 和固件环境调校。相同 CPU 但不同主板、BIOS、显示器接口或无线网卡的机器不保证可直接启动。

### 已知未单独验证

- HEVC / H.264 硬件编解码吞吐
- AirPlay / Handoff / 连续互通
- 睡眠唤醒稳定性
- DisplayPort 路径（当前验证的是 HDMI）
- 其他 macOS 版本

### 目录结构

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
```

### 致谢

- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg)
- [Lilu](https://github.com/acidanthera/Lilu)
- [WhateverXe](https://github.com/b00t0x/WhateverXe)
- [RestrictEvents](https://github.com/acidanthera/RestrictEvents)
- [BlueToolFixup / BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM)
- [VirtualSMC](https://github.com/acidanthera/VirtualSMC)
- [AppleALC](https://github.com/acidanthera/AppleALC)
- [NVMeFix](https://github.com/acidanthera/NVMeFix)
- [AirPort_RTW89](https://github.com/OpenIntelWireless/AirPort_RTW89)

<p align="center"><a href="#top">返回顶部</a> | <a href="#english">Switch to English</a></p>

<a id="english"></a>

## English

An OpenCore EFI for **Lenovo ThinkCentre neo P600IRH-02 (neo P600 desktop)**. It targets **Intel Core i5-13420H / Intel UHD Graphics A7A8** and has been verified on **macOS 26.7.1 (25G241)**. The goal is not merely "to boot", but to provide working iGPU acceleration and everyday peripheral support on this Raptor Lake-H desktop platform.

### Download the EFI

- Release ZIP: [ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip)
- Releases page: [https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest)
- Download the ZIP above and extract it to get the `EFI` folder; you will need it when creating the bootable USB drive.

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

1. Download the Release ZIP above and extract it to get the `EFI` folder.
2. Mount the USB drive's EFI partition.
3. Delete the existing `EFI` folder on the USB drive.
4. Copy the extracted `EFI` folder to the root of the EFI partition.
5. Confirm the final paths are:
   - `EFI/BOOT/BOOTX64.efi`
   - `EFI/OC/OpenCore.efi`
   - `EFI/OC/config.plist`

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

- Copy this EFI to the internal drive's EFI partition (back up first; keep other boot files if you dual-boot).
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
- Sleep/wake stability
- DisplayPort path (currently verified via HDMI)
- Other macOS versions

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

<p align="center"><a href="#top">Back to Top</a> | <a href="#chinese">切换到中文</a></p>
