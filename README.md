<p align="center">Language / 语言: <a href="README_EN.md">English</a> | 当前：中文（点击 English 切换）</p>

<a id="top"></a>

# ThinkCentre neo P600 / i5-13420H macOS EFI



## 中文说明

面向 **Lenovo ThinkCentre neo P600IRH-02（neo P600 台式机）** 的 OpenCore EFI。适用于 **Intel Core i5-13420H / Intel UHD Graphics A7A8**，已在 **macOS 26.7.1（25G241）** 验证。目标不是“能进系统”，而是在该 Raptor Lake-H 台式机平台上实现可用的核显加速和日常外设功能。

### 下载 EFI

- 发布 ZIP：[ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip)
- Release 页面：[https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest)
- 请下载上面的 ZIP 并解压，得到 `EFI` 文件夹；后面制作启动 U 盘时会用到。

### Release 附件清单

| 文件 | 用途 | SHA256 |
|---|---|---|
| [EFI ZIP](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip) | 最终加速 EFI，用于制作 / 替换启动盘 | `5adb8397ee37db4c8e168bda547d2c6eafe3ca6bc8c1e919c289a21d0aced194` |
| [WhateverXe Graphics 0.4.5 pkg](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/WhateverXe-Graphics-0.4.5.pkg) | 进系统后安装的显卡驱动 / 补丁，**换加速 EFI 前必装** | `f6ec2bdcc4d826d9b5be4858da5f4c1b79cc5872ee93ab0ba9abfc3609e9aa37` |
| [加速验收脚本](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-P600-WEX-verify-step3.sh) | 在 macOS 终端运行，检查 CPU 与 Metal 并保存报告 | `7fa7424cfe5006b5aec5750f39e9425a065f8e86fca6944d5f7093970e5ef504` |

pkg 用法：先用非加速 EFI 进入 macOS，双击 `WhateverXe-Graphics-0.4.5.pkg` 安装并重启，再按上面的顺序替换加速 EFI。

脚本用法：打开“终端”，输入 `bash `（末尾留一个空格），把下载的 `.sh` 文件拖进终端窗口，按回车。详细结果会保存到桌面的 `wex-report` 文件夹。

> [!IMPORTANT]
> 首次安装前请务必按以下顺序操作；不要跳过 pkg 驱动。

### 首次使用顺序：先非加速进系统，安装 pkg 驱动，再替换加速 EFI

1. 首次安装/首次进入系统时，先使用非加速/safe EFI（特征：`-igfxvesa`、仅 WhateverGreen、0x3E9B 伪装）启动，确认能正常进入系统。
2. 进入 macOS 后，先安装 WhateverXe 的 Graphics pkg 驱动（例如 `Graphics-0.4.5.pkg`），重启确认系统正常。这是 pkg 驱动/补丁，不能只在 Windows 里替换文件代替。
3. 关机回到 Windows，先备份原 EFI，再把本项目 Release 包里的加速 EFI（OC-WEX，包含 WhateverXe + `AMFIAnchor`）复制/替换到 U 盘或硬盘 EFI 分区。
4. 再次开机，在 OpenCore 里执行一次 **ResetNVRAM**，然后进系统确认“系统信息/关于本机”显示 Intel Iris Xe / Metal 2。
5. **警告：不要在未安装 pkg 前直接使用加速 EFI，否则可能黑屏；若加速启动黑屏，先用非加速 EFI 启动，恢复/撤销到备份的 EFI 后再排查。**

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

##### 在 Windows 上下载官方 macOS 安装器 / 恢复模式在线下载

- Windows 上可使用 GitHub 开源项目 [gibMacOS](https://github.com/corpnewt/gibMacOS) 下载 Apple 官方安装器：下载项目 ZIP 并解压，运行 `gibMacOS.bat`，选择版本（如 26.7.1 或最新），下载 `InstallAssistant.pkg` / 完整安装器。
- 只接受 **Apple 官方 CDN 来源**；禁止使用论坛“懒人包”或已集成 EFI 的镜像。
- 如果暂时不制作 U 盘，可在 OpenCore 引导菜单选择 **Recovery / macOS Recovery**（若配置中开启了 Minimal Boot / Recovery 启动项）进入恢复环境，然后选择“重新安装 macOS”在线下载；该方式依赖 Apple 恢复服务器可达，失败时回退到 gibMacOS 方案。
- 后续安装仍建议使用本项目 EFI 的 U 盘引导。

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

- 首次安装/首次进入系统时请先使用非加速/safe EFI；安装 Graphics pkg 后再替换为 Release 包里的加速 EFI，详见“首次使用顺序”。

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

- 前提是已按上面的顺序安装 Graphics pkg 后再换加速 EFI。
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
- [gibMacOS](https://github.com/corpnewt/gibMacOS)


