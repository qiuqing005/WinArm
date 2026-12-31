# 启舱 · WinArm 20009d 安装与使用

[下载主应用](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-2.0.0.6-20009.apk) · [全部安装包](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20009) · [返回首页](../README.md)

公开预览版 2.0.0.6，版本码 20009。Android 11 及以上，需 64 位系统。主应用提供统一入口，日常使用无需 Root 或 ADB。**只想运行 EXE 的 ARM64 用户只需主应用和 Windows 应用组件。**

## 首次安装

1. 安装主应用，打开「启舱」。根据用途在首页选择：
   - **运行 EXE / MSI**：点「准备 Windows 应用 · EXE / MSI」，建议预留 4 GiB，程序和个人文件所需空间另计。仅支持 ARM64。
   - **使用快速 Linux**：点「安装轻量桌面」或「安装快速 XFCE」。两者使用相同组件并共用文件，切换前先结束会话。
2. 如出现「前往系统设置」，允许启舱安装应用后返回。确认界面显示 **GitHub 20009**，点「从 GitHub 下载并安装」，在 Android 系统窗口确认。下载中断时可回到此页继续。
3. 之后从 WinArm 首页打开对应桌面。组件没有独立启动图标。若需要独立内核，选「Linux 图形桌面」安装 Debian；完整 Windows 在「Windows ARM64」下。虚拟机磁盘与快速桌面、Windows 应用环境彼此独立。

## 已有旧版

- **主应用 20001**：20009d 使用同一包名，覆盖安装会替换原主应用。要保留正式版就继续使用 [20001](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20001)。升级前正常关机、退出桌面并导出重要数据，勿先卸载或清除数据。Android 覆盖升级和数据保留尚未实测。
- **独立 Windows 应用 20003 / 20004 / 20006**：先装 20009 主应用，再从首页点「管理 Windows 应用环境 → 从 GitHub 下载并更新」。更新后从「打开 Windows 应用桌面」进入。若仍是旧界面，检查组件是否也已升到 20009。
- **快速 Linux**：已装旧组件时，可在主应用使用指南里点「安装或更新快速桌面」。

## 离线安装

网络不便时，先保存主应用和需要的组件。在对应安装页点「选择本地文件 · 20009」，选择匹配架构的 APK。无需下载两种架构。

| 文件 | 用途 | 大小 |
| --- | --- | ---: |
| [WinArm 主应用](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-2.0.0.6-20009.apk) | 统一入口 | 24.81 MiB |
| [Windows 应用 · ARM64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-Apps-20009-arm64-v8a.apk) | EXE / MSI | 630.09 MiB |
| [快速 Linux · ARM64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-Linux-20009-arm64-v8a.apk) | 轻量桌面和 XFCE | 109.85 MiB |
| [快速 Linux · x86_64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-Linux-20009-x86_64.apk) | 轻量桌面和 XFCE | 116.49 MiB |

## 运行程序与切换环境

1. 在 Windows 应用桌面点「导入文件」，或在开始菜单打开「导入 / 导出」。导入整个目录或解压 ZIP，保留 DLL 和数据文件的相对位置，再点「运行 EXE」。双击打开，双指轻点右键，双指滚动，捏合缩放。桌面动效可在「桌面 → 界面与动效」调整。
2. 默认使用 Hangover。长按下载目录中的 EXE，在「运行环境」中检查所选环境的运行库。发现随程序提供的安装器时可确认安装。Hangover 的 .NET 选项在「Windows 工具」中；退出码 1 本身不能证明缺少运行库。
3. 需要另一套环境时，在「Windows 工具 → Proton 管理」下载 DroidDeck-Proton 11-19.12 ARM64，或先导入原名 `DroidDeck-Proton-11-19.12-aarch64.tar.gz` 再选「使用本地包」。该包从上游 GitLab 另取，约 643 MiB，展开前需另留 3 GiB。手机端整包安装尚未验证。
4. 长按下载目录中的 EXE，选择「Proton · FEX」先试一次，再决定是否保存。失败时可选「用 Hangover 运行一次（不保存）」。两套 C 盘、注册表和运行库独立，下载目录共用。C 盘里的存档不会自动迁移，切换前请保存并退出。

[游戏联动插件](../plugins/game-tools/)提供外部工具的入口与文件交接，第三方应用另装，副本不会自动同步存档。

## 匿名样本回归

使用 20009d Windows 应用组件，在独立 ARM64 Linux 内核、Debian 13.8、XFCE、4 核、6 GiB、软件图形环境中运行两款游戏样本。每款先使用已保存的 Proton 设置，再单次切回 Hangover。

| 样本 | 运行环境 | 首次窗口更新 | 音频观测 | 关窗退出码 |
| --- | --- | ---: | --- | ---: |
| A | Proton | 29.8 秒 | 检测到非静音 | 1 |
| A | Hangover | 28.0 秒 | 检测到非静音 | 1 |
| B | Proton | 45.2 秒 | 仅静音 | 0 |
| B | Hangover | 55.6 秒 | 仅静音 | 0 |

四次都确认了目标进程、引擎主窗、资源访问和输入后的持续更新，排除了仅出现系统报错框的情况。两套 C 盘相互独立，切回后原设置保留。首次窗口更新不等于进入可玩场景，窗口尺寸也不完全相同，不能据此比较手机帧率。

**仍未通过完整可玩验收。** 样本 A 的退出异常和样本 B 的静音原因未确定，游戏内交互及存读档未验证。测试用组件由 APK 导出，Proton 从上游包在 Linux 中展开；这不代表已通过 Android 安装、触控或硬件 Vulkan 实测，也不表示手机可将组件一键装入独立 Debian。样本不随安装包分发。
