# 启舱 · WinArm 2.0.0（构建 20001）

**[下载 Android 安装包（约 24.3 MiB）](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-2.0.0-20001.apk)** · [文件大小清单](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/FILES.txt) · [本次修复](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20001) · [保留的首发版](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0)

在 Android 手机上本地运行 Linux 或 Windows。目标系统为 Android 15 及以上的 ARM64 或 x86_64。**只需安装 APK**，日常无需 Root、ADB、Termux 或电脑。首次打开先看「本机适配建议」。

| [应用首页](docs/images/home-200.png) | [Debian 13 · LXQt](docs/images/lxqt-200.png) | [Windows 11 精简版](docs/images/slim11-200.png) | [Windows 10 精简版](docs/images/slim10-200.png) |
| --- | --- | --- | --- |
| ![首页](docs/images/home-200.png) | ![Linux 桌面](docs/images/lxqt-200.png) | ![Windows 11 桌面](docs/images/slim11-200.png) | ![Windows 10 桌面](docs/images/slim10-200.png) |

## 环境包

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

**升级已有系统**：从客体正常关机后覆盖安装 APK。已有 Win10 工作盘可直接用。若交换盘里有旧脚本，先在「文件交换 → 放入 Windows 运行环境工具」确认更新，再下载运行库。不要卸载或清除数据。

## 第一次进入桌面

- **Linux**：启动前可勾选共享网络。从底部「运行」打开终端、运行环境或交换盘，等命令填好后按回车。中文输入可用剪贴板。
- **Windows**：建议从两核、4096 MiB 开始，另给 Android 留出内存。出现「系统准备工具」时点「取消」。联网请勾选 NAT，精简版直接选「VirtIO 网卡 · 已装驱动」。完整原版首次选「VirtIO 网卡 + 只读驱动盘」，在 `WADRIVERS` 盘以管理员身份运行 `INSTALL.CMD`，正常关机后改用已装驱动选项。
- **文件与运行库**：在首页「文件交换」导入文件，或下载 [VC++ v14 和 .NET 10 桌面运行时](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-runtimes)。Windows 客体中打开 `WINARM` 盘，运行 `WinArm-Runtime.cmd`，按程序架构选择组件。
- **保存与升级**：关机后再切换实例、备份或覆盖安装。0.4.0 工作盘会作为默认实例保留。应用内备份未加密，不含交换盘。卸载或清除应用数据前，将所需备份和交换盘文件导出。

默认使用软件模拟，Windows 启动可能需要数十分钟。切至后台默认暂停，可选限时后台。Root 增强仅提供可选检测和临时进程保护。截图来自 Android 16 x86_64 模拟器，尚无 ARM64 实体手机、Root 授权、KVM、游戏帧率或续航实测。

## 离线安装与源码

Debian 导入 `.wagui`，Windows 导入 `.waimg`。两套精简版是从 `.001` 开始的原始分卷，离线时按顺序二进制拼接并核对 SHA-256。完整原版为 7z 分卷，打开 `.001` 解压一次。**应用内安装不需要手动处理分卷。**

[项目源码与验收记录](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-2.0.0-20001-source.zip) · [可选电脑诊断程序](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-Adb-2.0.0-20001.jar) · [0.4.0 与原版分卷离线说明](README-0.4.0.md)。GitHub 自动生成的 Source code 只包含分发仓库文件。

引擎构建：[QEMU 11.1.4 上游源码](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/qemu-11.1.4.tar.xz)。补丁和构建说明见项目源码中的 `runtime/CROSS-BUILD.md`。
