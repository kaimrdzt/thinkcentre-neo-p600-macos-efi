<p align="center">Language / 语言: <a href="README_EN.md">English</a> | 当前：中文（点击 English 切换）</p>

<a id="top"></a>

# ThinkCentre neo P600 / i5-13420H macOS EFI



## 中文说明

面向 **Lenovo ThinkCentre neo P600IRH-02（neo P600 台式机）** 的 OpenCore EFI。适用于 **Intel Core i5-13420H / Intel UHD Graphics A7A8**，已在 **macOS 26.7.1（25G241）** 验证。目标不是“能进系统”，而是在该 Raptor Lake-H 台式机平台上实现可用的核显加速和日常外设功能。

### 下载 EFI：必须分清两套

- **未加速 / SAFE EFI（安装阶段先用这个）**：[ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip)
  - 特征：`boot-args` 含 `-igfxvesa`，使用 WhateverGreen，SMBIOS 伪装 `0x3E9B`。
  - 用途：首次安装、首次进系统、加速失败后的回退。
- **加速 / ACCEL EFI（装完 pkg 后再换）**：[ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip)
  - 特征：`-allow3d -disablegfxfirmware`，使用 WhateverXe + `AMFIAnchor`。
  - 用途：进入系统并启用 Metal 2 加速。
- 旧文件 `ThinkCentre-neo-P600-macOS-EFI-2026-11-28.zip` 与 ACCEL 内容完全相同，只是旧名称，可以忽略；新说明只使用 SAFE / ACCEL 两个明确名称。
- Release 页面：[https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/latest)
- 两个 ZIP 各自解压后都会得到一个 `EFI` 文件夹；**不要混用两个文件夹里的文件**，替换时始终整个文件夹覆盖。

### Release 附件清单

| 文件 | 用途 | SHA256 |
|---|---|---|
| [SAFE EFI ZIP](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-SAFE-2026-11-28.zip) | 未加速安装版，首次安装 / 回退用 | `baf52b4d16dd411c20915afb845714c19e1c52a4d74ae16b3c01fd87b78129d3` |
| [ACCEL EFI ZIP](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-neo-P600-macOS-EFI-ACCEL-2026-11-28.zip) | 最终加速版，装完 pkg 后替换用 | `5adb8397ee37db4c8e168bda547d2c6eafe3ca6bc8c1e919c289a21d0aced194` |
| [WhateverXe Graphics 0.4.5 pkg](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/WhateverXe-Graphics-0.4.5.pkg) | 进系统后安装的显卡驱动 / 补丁，**换加速 EFI 前必装** | `f6ec2bdcc4d826d9b5be4858da5f4c1b79cc5872ee93ab0ba9abfc3609e9aa37` |
| [加速验收脚本](https://github.com/kaimrdzt/thinkcentre-neo-p600-macos-efi/releases/download/v1.0.0/ThinkCentre-P600-WEX-verify-step3.sh) | 在 macOS 终端运行，检查 CPU 与 Metal 并保存报告 | `6456e300f2eb154e8c05474ccb46687f9062e1214ad93e6e2d88fd32b47dc91c` |

pkg 用法：先用 SAFE EFI 进入 macOS，双击 `WhateverXe-Graphics-0.4.5.pkg` 安装并重启，再把 EFI 分区里的整个 `EFI` 文件夹替换为 ACCEL ZIP 里的 `EFI` 文件夹。

脚本用法：打开“终端”，输入 `bash `（末尾留一个空格），把下载的 `.sh` 文件拖进终端窗口，按回车。详细结果会保存到桌面的 `wex-report` 文件夹。

> [!IMPORTANT]
> 首次安装前请务必按以下顺序操作；不要跳过 pkg 驱动。

### 首次使用顺序：先非加速进系统，安装 pkg 驱动，再替换加速 EFI

1. 下载 **SAFE EFI ZIP** 并解压；U 盘 EFI 分区里只放这个 ZIP 里的 `EFI` 文件夹。首次安装/首次进入系统时用它启动（特征：`-igfxvesa`、仅 WhateverGreen、0x3E9B 伪装），确认能正常进入系统。
2. 进入 macOS 后，先安装 Release 附件里的 `WhateverXe-Graphics-0.4.5.pkg`，重启确认系统正常。这是 pkg 驱动/补丁，不能只在 Windows 里替换文件代替。
3. 关机回到 Windows，先把当前可正常启动的 SAFE `EFI` 文件夹整个复制一份作为备份；再下载 **ACCEL EFI ZIP** 并解压，**删除** U 盘或硬盘 EFI 分区里原有的 `EFI` 文件夹，然后把 ACCEL ZIP 里的 `EFI` 文件夹整个复制进去。不要只复制 `config.plist` 或个别 kext，必须整个文件夹替换。
4. 再次开机，在 OpenCore 里执行一次 **ResetNVRAM**，然后进系统确认“系统信息/关于本机”显示 Intel Iris Xe / Metal 2；也可以运行 Release 里的验收脚本确认。
5. **警告：不要在未安装 pkg 前直接使用 ACCEL EFI，否则可能黑屏；若加速启动黑屏，重新用 SAFE ZIP 里的 `EFI` 文件夹整个覆盖回去，确认能进系统后再排查。**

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

1. 首次安装请下载 **SAFE EFI ZIP** 并解压，得到 `EFI` 文件夹；装完 pkg 后再下载 **ACCEL EFI ZIP**，用同样方式整个覆盖。
2. 挂载 U 盘的 EFI 分区。
3. 删除 U 盘上原有的 `EFI` 文件夹（先备份）。
4. 把对应 ZIP 解压出的 `EFI` 文件夹**整个**复制到 EFI 分区根目录；替换 ACCEL 时也一样，不要只复制部分文件。
5. 确认最终路径为：
   - `EFI/BOOT/BOOTX64.efi`
   - `EFI/OC/OpenCore.efi`
   - `EFI/OC/config.plist`

- **SAFE 和 ACCEL 是两个完整包，不能混用内部文件。** 首次安装 / 黑屏回退用 SAFE；装完 `WhateverXe-Graphics-0.4.5.pkg` 后再换成 ACCEL，详见“首次使用顺序”。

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

- 装完 `WhateverXe-Graphics-0.4.5.pkg` 并确认加速正常后，把 **ACCEL ZIP** 里的 `EFI` 文件夹整个复制到内部硬盘的 EFI 分区（操作前先备份；双系统请保留其他引导文件）。如果只想稳定使用，也可以继续保留 SAFE EFI。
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

### 已知问题：休眠会卡死（请禁用休眠）

本机**手动休眠会停在 S3 入口彻底卡死**，键鼠无响应，只能长按电源键断电。这不是显卡加速本身失效，而是桌面平台电源管理路径没适配：进入 S3 时 ACPI `_PRW`、XHCI 唤醒源和 `-disablegfxfirmware` 的 host scheduler 路径同时参与电源切换，联想桌面 BIOS 的深度睡眠策略与 macOS 期望不一致。

桌面机不需要休眠，请长期保持禁用。在“终端”运行：

```bash
sudo pmset -a sleep 0 disksleep 0 powernap 0 standby 0 autopoweroff 0 hibernatemode 0 womp 0
sudo pmset -a powerbutton 0
```

或直接运行仓库里的脚本（会打印修改前后的状态）：

```bash
sudo sh scripts/disable-sleep.sh
```

- `sleep 0` 只关闭**自动**休眠；苹果菜单里的“睡眠”仍会触发，请不要点击。
- 再到“系统设置 → 节能”，关闭 **Power Nap** 与 **唤醒以供网络访问**。
- 显示器休眠（`displaysleep`）是独立的，保留没问题；`displaysleep 0` 表示连屏幕都不休眠。
- 若以后想继续排查：先用 SAFE EFI（`-igfxvesa`，无加速）测试手动休眠。SAFE 也卡死说明是 ACPI/USB 平台问题，需要 `_PRW`/GPRW 补丁与 USB 端口映射；只有 ACCEL 卡死则属于 WhateverXe 加速路径的唤醒问题。断电重启后可用 `pmset -g log | grep -iE "sleep|wake|failure"` 查看停在哪一步。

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
- DisplayPort 路径（当前验证的是 HDMI）
- 其他 macOS 版本

休眠不是“未验证”，而是已知会卡死，见上方“已知问题：休眠会卡死”。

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

scripts/
└── disable-sleep.sh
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


