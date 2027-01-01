# 启舱 · WinArm

在 Android 上运行 Windows 程序，或使用 Linux、Windows 桌面。**试用 20014 只需先下载主应用**，桌面和运行环境可在应用内按需安装。

| 选择版本 | 下载 | 适用范围 |
| --- | --- | --- |
| **20014 · 公开预览版** | **[WinArm 主应用 · 24.81 MiB](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20014/WinArm-2.0.0.11-20014.apk)** | Android 11+，ARM64 可运行 EXE / MSI；ARM64 和 x86_64 可选快速 Linux |
| **20001 · 正式版** | [WinArm 主应用 · 24.3 MiB](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-2.0.0-20001.apk) | Android 15+，ARM64 或 x86_64；Debian、Windows 10 / 11 虚拟机和 PE |

> 20014 与 20001 是同一主应用的不同版本，不能并排安装。需要留在正式版的用户可继续使用 20001。升级前先保存、退出桌面并备份重要文件，勿卸载旧版。

## WinArm 20014 · 桌面工具、中文输入与后台会话

**已经装过？** 覆盖安装上方主应用，确认首页为 **2.0.0.11**。点「管理 Windows 应用环境 → 从 GitHub 下载并更新 · 20014」，直到管理页显示 **当前 20014**。只更新主应用仍会进入旧桌面。请勿清除数据。

**第一次使用？** 点「准备 Windows 应用 · EXE / MSI」，按提示安装 Apps（631.45 MiB）。从首页「导入文件」导入完整目录或解压 ZIP，再运行主程序。无需另装 Windows 镜像或快速 Linux。快速 Linux 两种架构仍是 20009，已安装的用户无需重装。

- **桌面工具**：在「Windows 工具」里打开 Debian 终端、Windows 命令提示符、兼容性设置或卸载程序。修复小屏设置窗口的底部按钮被任务栏遮挡的问题。
- **中文输入**：点目标输入框，打开「中文输入」，用离线拼音选字，粘贴到应用或终端。Proton 补齐中文字体回退，保留已有自定义映射。
- **运行 EXE**：默认自动选择兼容层，已保存的手选优先。长按下载目录中的 EXE 可安装 Proton 或只试用一次。两个环境共用下载目录，C 盘和盘内存档独立。找不到存档时先选回原环境。
- **切换应用**：切到后台时暂停画面和声音。允许通知后可点通知回到原桌面。结束会话需确认，重要进度请先保存。
- **游戏插件**：内置 JoiPlay 和 MTool 联动规则，可离线识别目录并复制文件。第三方工具本体和引擎需另装。

[安装、离线下载与排查](docs/winapps-20014.md) · [20014 发布页](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20014) · [上版 20013](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20013) · [自动选择说明](docs/winapps-20013.md) · [游戏联动插件](plugins/game-tools/) · [反馈问题](https://github.com/qiuqing005/WinArm/issues/new)

**验证范围**：Android 16 x86_64 模拟器实测主应用从 20013 升级后保留所选空实例。Apps 分别在 Android 测试包和 ARM64 Debian 快照验证桌面操作、工具及 Proton 中文显示和重开。ARM64 手机整包、实际游戏、硬件 GPU 和音频流畅度尚未验证。

## Windows 应用 20006 · 旧版独立预览

[下载独立版 · 625.52 MiB](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-apps-20006/WinArm-Apps-20006-arm64-v8a.apk) · [20006 说明](docs/winapps-20006.md) · [JoiPlay 联动 v1](plugins/game-tools/joiplay.waplugin) · [MTool 联动 v1](plugins/game-tools/mtool.waplugin)

适用于 Android 11+ ARM64。要继续使用独立启动图标，请保留 20006；将此组件更新到 20014 后，改从 WinArm 主应用进入。

内置 Linux 图形桌面、Wine、初始 C 盘和可选的 .NET 10 运行库。无需 Root、ADB 或 Windows 镜像。独立安装，不会升级 20001，也不共用虚拟机工作盘。

1. 首次打开等待解包。安装后建议另留至少 3 GiB，程序、游戏和存档空间另计。从旧版升级请先保存，退出桌面后覆盖安装，别先卸载。
2. **运行 EXE**：点「菜单 → 导入 / 导出」，导入完整目录或解压 ZIP，选择主程序。保留 20004 的触控手势、程序设置和启动诊断。
3. **联动 JoiPlay / MTool**：解压后点「游戏插件」，选游戏查看入口与组件建议。复制到手机后，在对应工具中添加或刷新。可从手机导回独立副本。第三方本体与运行组件从官网另装，存档不自动同步。

> **预览范围**：已验证 GitHub 插件下载安装代码和合成目录往返。Android 覆盖安装、工具跳转、游戏兼容性与性能待实测，Unity 正式验收 0/82。20006 增加了联网权限，首次在线获取插件失败时使用内置版。

[20006 发布页](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-apps-20006) · [20004 发布页](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-apps-20004) · [20003 游戏设置与备份](docs/winapps-20003.md) · [反馈问题](https://github.com/qiuqing005/WinArm/issues/new)

## WinArm 20001 · 正式版

首次打开先看「本机适配建议」，再从应用内选择环境包。日常无需 Root、ADB、Termux 或电脑。下方截图、系统下载、升级和源码说明均属于 **20001 主应用**。

[文件大小清单](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/FILES.txt) · [20001 修复记录](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20001) · [保留的首发版](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0)

| [应用首页](docs/images/home-200.png) | [Debian 13 · LXQt](docs/images/lxqt-200.png) | [Windows 11 精简版](docs/images/slim11-200.png) | [Windows 10 精简版](docs/images/slim10-200.png) |
| --- | --- | --- | --- |
| ![首页](docs/images/home-200.png) | ![Linux 桌面](docs/images/lxqt-200.png) | ![Windows 11 桌面](docs/images/slim11-200.png) | ![Windows 10 桌面](docs/images/slim10-200.png) |

## 主应用 20001 · 环境包

在应用里选择系统即可下载、校验和安装。下表的链接供离线准备时使用。下载中途可以点「停止并保留下载」，重选同一环境继续。已有 Windows 工作盘时先到「Windows 实例与备份」新建空实例。

| 系统 | 应用内入口与用途 | 下载量 | 建议可用空间 |
| --- | --- | ---: | ---: |
| Linux 命令行 | 启动 Linux 命令行，可保存会话 | 已内置 | 另留存档空间 |
| [Debian 13 ARM64](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-linux) | Linux 图形桌面 → 下载并安装 Debian。XFCE 和 LXQt 共用文件，正常关机后切换 | 669 MiB | 2.8 GiB 起 |
| [Windows 11 深度精简版](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-win11-slim) | 下载环境包 → Windows 11 深度精简版。首次占用 8.81 GiB，带网卡驱动和 VC++ v14 | 6.88 GiB | 20 GiB |
| [Windows 10 深度精简版](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-win10-slim) | 下载环境包 → Windows 10 深度精简版。首次占用 5.88 GiB，带网卡驱动，优先用 ARM64 程序 | 4.76 GiB | 15 GiB |
| [完整 Windows 11](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0-windows) | 下载环境包 → Windows 11。首次占用 16.73 GiB | 6.95 GiB | 30 GiB |
| [Windows PE](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0-pe) | 下载环境包 → Windows PE。只读维护命令行 | 603 MiB | 2 GiB |

**如何选 Windows**：运行桌面软件优先用 Windows 11。Windows 10 精简版不支持 x64，桌面 VC++ 需要另装。修复版已通过 x86 命令行、PowerShell 和 x86 C 运行库样例测试。部分从自定义入口直接返回的 x86 程序仍可能退出缓慢、退出码不符。安装运行库时请保持前台，避免暂停。两套精简版都保留系统更新、Defender、商店和组件存储。系统包不附带授权或密钥。

**升级主应用**：从客体正常关机后覆盖安装 20001 主应用 APK。已有 Win10 工作盘可直接用。若交换盘里有旧脚本，先在「文件交换 → 放入 Windows 运行环境工具」确认更新，再下载运行库。不要卸载或清除数据。

## 主应用 20001 · 第一次进入桌面

- **Linux**：启动前可勾选共享网络。从底部「运行」打开终端、运行环境或交换盘，等命令填好后按回车。中文输入可用剪贴板。
- **Windows**：建议从两核、4096 MiB 开始，另给 Android 留出内存。出现「系统准备工具」时点「取消」。联网请勾选 NAT，精简版直接选「VirtIO 网卡 · 已装驱动」。完整原版首次选「VirtIO 网卡 + 只读驱动盘」，在 `WADRIVERS` 盘以管理员身份运行 `INSTALL.CMD`，正常关机后改用已装驱动选项。
- **文件与运行库**：在首页「文件交换」导入文件，或下载 [VC++ v14 和 .NET 10 桌面运行时](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-runtimes)。Windows 客体中打开 `WINARM` 盘，运行 `WinArm-Runtime.cmd`，按程序架构选择组件。
- **保存与升级**：关机后再切换实例、备份或覆盖安装。0.4.0 工作盘会作为默认实例保留。应用内备份未加密，不含交换盘。卸载或清除应用数据前，将所需备份和交换盘文件导出。

默认使用软件模拟，Windows 启动可能需要数十分钟。切至后台默认暂停，可选限时后台。Root 增强仅提供可选检测和临时进程保护。截图来自 Android 16 x86_64 模拟器，尚无 ARM64 实体手机、Root 授权、KVM、游戏帧率或续航实测。

## 主应用 20001 · 离线安装与源码

Debian 导入 `.wagui`，Windows 导入 `.waimg`。两套精简版是从 `.001` 开始的原始分卷，离线时按顺序二进制拼接并核对 SHA-256。完整原版为 7z 分卷，打开 `.001` 解压一次。**应用内安装不需要手动处理分卷。**

[20001 主应用源码与验收记录](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-2.0.0-20001-source.zip) · [可选电脑诊断程序](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-Adb-2.0.0-20001.jar) · [0.4.0 与原版分卷离线说明](README-0.4.0.md)。GitHub 自动生成的 Source code 只包含分发仓库文件。

引擎构建：[QEMU 11.1.4 上游源码](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/qemu-11.1.4.tar.xz)。补丁和构建说明见项目源码中的 `runtime/CROSS-BUILD.md`。
