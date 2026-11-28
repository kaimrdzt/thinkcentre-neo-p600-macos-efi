# ThinkCentre neo P600 / i5-13420H macOS EFI

面向 **Lenovo ThinkCentre neo P600IRH-02（neo P600 台式机）** 的 OpenCore EFI。目标不是“能进系统”，而是在该 Raptor Lake-H 台式机平台上实现可用的核显加速和日常外设功能。

## 测试环境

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

## 已实现并验证的功能

### 1. 核显 GPU 加速

- 使用 WhateverXe + Lilu + `AMFIAnchor` + AMFIAnchorInjector 驱动 A7A8。
- 系统报告显示：
  - `Intel UHD Graphics (Raptor Lake-H)`
  - `Device ID: 0xa7a8`
  - `VRAM (Dynamic, Max): 1536 MB`
  - `Metal Support: Metal 2`
- 输出：1920 x 1080 @ 60 Hz，主屏在线。

### 2. CPU 名称显示

- 使用 RestrictEvents 混合方案：
  - boot-args：`revcpu=1 revpatch=cpuname`
  - NVRAM：`revcpuname=Intel Core i5-13420H`
  - `ProcessorType=3841`（`0x0F01`，匹配 8 核 Apple CPU 标识）
- “关于本机”显示完整 `Intel Core i5-13420H`，不再是未知。
- 该补丁只修正显示名称，不代表改变 CPU 微码或性能。

### 3. 蓝牙

- 使用 BlueToolFixup + RealtekBluetoothFirmware。
- 控制器：`0x0bda:4853`，固件 `v64888 c4732`。
- 通过 `-btlfxallowanyaddr` 绕过新版 macOS 的蓝牙地址校验。
- 已验证可以扫描并发现手机、耳机等蓝牙设备。

### 4. 无线网卡

- 使用 AirPort_RTW89 0.4.0 + IO80211FamilyLegacy + IOSkywalkFamily。
- 识别为 `RTL8852BE (AirPort_RTW89 0.4.0)`。
- Wi-Fi 扫描连接可用。

### 5. 其他

- 有线网卡：RealtekRTL8111
- 声卡：AppleALC，`alcid=13`
- 传感器：VirtualSMC / SMCProcessor / SMCSuperIO
- NVMe 优化：NVMeFix
- USB：XHCI-unsupported
- 无 `-v`、无 `debug=0x100`、无 OpenCore 文件日志，启动干净。

## 当前 boot-args

```text
keepsyms=1 -allow3d -disablegfxfirmware npci=0x2000 alcid=13 -btlfxallowanyaddr revcpu=1 revpatch=cpuname
```

## 重要：使用前必须做的事

本仓库中的三码是**占位符**，不能直接用于真实机器：

- `SystemSerialNumber = C02RELEASE0001`
- `MLB = C02RELEASE0001A1A`
- `SystemUUID = 00000000-0000-4000-8000-000000000000`

请在使用前用 OpenCore Configurator / ProperTree / 在线生成器重新生成三码，否则可能导致 iMessage、FaceTime、Apple ID 或激活相关功能异常。

本 EFI 针对上述硬件 ID 和固件环境调校。相同 CPU 但不同主板、BIOS、显示器接口或无线网卡的机器不保证可直接启动。

## 已知未单独验证

- HEVC / H.264 硬件编解码吞吐
- AirPlay / Handoff / 连续互通
- 睡眠唤醒稳定性
- DisplayPort 路径（当前验证的是 HDMI）
- 其他 macOS 版本

## 目录结构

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

## 致谢

- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg)
- [Lilu](https://github.com/acidanthera/Lilu)
- [WhateverXe](https://github.com/b00t0x/WhateverXe)
- [RestrictEvents](https://github.com/acidanthera/RestrictEvents)
- [BlueToolFixup / BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM)
- [VirtualSMC](https://github.com/acidanthera/VirtualSMC)
- [AppleALC](https://github.com/acidanthera/AppleALC)
- [NVMeFix](https://github.com/acidanthera/NVMeFix)
- [AirPort_RTW89](https://github.com/OpenIntelWireless/AirPort_RTW89)
