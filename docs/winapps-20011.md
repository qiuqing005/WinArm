# 启舱 · WinArm 20011b 安装与使用

[下载主应用](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20011/WinArm-2.0.0.8-20011.apk) · [预览发布页](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20011) · [返回首页](../README.md)

2.0.0.8 公开预览版适用于 Android 11 及以上的 64 位系统。日常使用无需 Root 或 ADB。运行 EXE / MSI 需要 ARM64 设备，只需主应用和 Windows 应用组件。**本次环境选择、图形和音频改动在 Apps 20011 组件内，单独更新主应用不会生效。**

## 已经装过 WinArm

1. 保存并退出桌面，虚拟机正常关机，导出重要文件。直接覆盖安装上方的主应用，勿先卸载或清除数据。20011 与 [20001 正式版](https://github.com/qiuqing005/WinArm/releases/tag/v2.0.0-20001) 不能并排安装，想保留正式版请勿覆盖。
2. 已安装 20010、20009 或旧独立版 Windows 应用的用户，在主应用首页点「管理 Windows 应用环境」。看到 **GitHub 20011** 后点「从 GitHub 下载并更新 · 20011」，按系统提示确认。若这里仍显示旧版本，请先确认主应用首页显示 **WinArm 2.0.0.8**。
3. 返回管理页确认「当前 20011」，再从「打开 Windows 应用桌面」进入。组件升级后不再单独显示启动图标。快速 Linux 保持 20009，无需重装。

## 首次安装

1. 安装主应用并打开「启舱」。要运行 EXE，请点「准备 Windows 应用 · EXE / MSI」。建议预留 4 GiB，程序和存档另计。要使用快速 Linux，则点「安装轻量桌面」或「安装快速 XFCE」，主应用会自动选择架构。
2. 如果出现「前往系统设置」，允许启舱安装应用后返回。点「从 GitHub 下载并安装」，在 Android 窗口确认。下载中断可回到原页面继续。
3. 从主应用首页进入对应桌面。两种快速 Linux 桌面共用文件，切换前先结束会话。如需独立内核，在「Linux 图形桌面」中另装 Debian。完整 Windows 仍在「Windows ARM64」下。

## 离线下载

在新版主应用相应安装页点「选择本地文件」，按下表选择对应版本和架构。只下载需要的组件。

| 下载 | 用途 | 大小 |
| --- | --- | ---: |
| [WinArm 主应用 20011](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20011/WinArm-2.0.0.8-20011.apk) | 统一入口，先安装 | 24.81 MiB |
| [Windows 应用 20011 · ARM64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20011/WinArm-Apps-20011-arm64-v8a.apk) | EXE / MSI | 630.13 MiB |
| [快速 Linux 20009 · ARM64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-Linux-20009-arm64-v8a.apk) | 轻量桌面和 XFCE | 109.85 MiB |
| [快速 Linux 20009 · x86_64](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20009/WinArm-Linux-20009-x86_64.apk) | 轻量桌面和 XFCE | 116.49 MiB |

## 运行 EXE 和选择环境

1. 在 WinArm 首页点「导入文件」，或在桌面开始菜单打开「导入 / 导出」。导入整个目录或解压 ZIP，保留 DLL 和数据文件的相对位置，再点「运行 EXE」。双击打开，双指轻点右键，双指滚动，捏合缩放。
2. 保持「自动识别（推荐）」，直接打开下载目录里未手动指定环境的主 EXE。默认可用 Hangover；部分 32 位 Unity Mono 程序在识别到完整目录、匹配入口和可用的 Proton 时会自动选用 Proton。C 盘内的程序、快捷方式和 MSI 不会自动换环境。
3. Proton 可选。在「Windows 工具 → Proton 管理」下载 DroidDeck-Proton，或导入原名 `DroidDeck-Proton-11-19.12-aarch64.tar.gz` 后选「使用本地包」。从上游 GitLab 另取约 643 MiB，展开前需另留 3 GiB。
4. 已保存的手选优先。长按下载目录里的 EXE，在「运行环境」选择 Hangover、Proton 或「自动选择（推荐）」。想先试用，点「用本页设置运行一次（不保存）」。保存自动选择会清除此程序的手动启动设置。

**切换后找不到存档时，先选回原环境。** 两套环境共用下载目录，C 盘、注册表和运行库独立，盘内存档不会自动迁移。切换前请保存并退出。要检查依赖可长按 EXE；Hangover 的 .NET 选项在「Windows 工具」内。[游戏联动插件](../plugins/game-tools/)提供外部工具的入口和文件交接，第三方应用另装。

## 排查画面和声音

| 现象 | 在桌面开始菜单中查看 |
| --- | --- |
| 点开即退出或画面不显示 | 打开「图形渲染」，查看本次启动选择、原因、图形配置和引擎报告。自动模式可在图形桥失败时尝试备用桥。返回值 1 本身不能证明缺少运行库；桥已就绪也不能证明游戏在用手机 GPU。 |
| 声音断续 | 在应有声音的时段打开「运行信息」，连续看几次刷新，比较新收到的音频、非静音帧、播放进度和欠载。检测到持续有声且欠载时，最多临时提前 20 毫秒供给。 |
| 始终无声 | 如果持续收到音频但非静音帧一直为零，先检查程序音量和运行环境。提前供给无法把静音变成声音。播放头前进只说明设备消费了数据。 |

[反馈问题](https://github.com/qiuqing005/WinArm/issues/new)时，请附主应用和组件版本、所选环境、启动记录中的错误行，以及故障时是否主动关窗。可省略文件名、路径和画面。

## 本版验证范围

检查了 20011b 的 APK 内容和启动脚本，用匿名样本的程序头与模拟启动器核对了两条路径：A 选择 Hangover、FEX 与 OpenGL 兼容参数；B 在 Proton 就绪时选择 Proton 与 FEX。模拟图形服务切换和有声供给回归通过。这些检查没有运行游戏。

[上版的实际菜单交互记录](winapps-20010.md)不代表本版通过。样本 B 上版采集到的音频为静音。本版尚未验证 Android 覆盖安装、实际 GPU 加速、声音输出、完整游玩或存读档重开。

