# 启舱 · WinArm 0.3.0

**[下载 Android 安装包（约 55 MiB）](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0/WinArm-0.3.0.apk)** · [安装包校验值](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0/SHA256SUMS.txt) · [版本说明](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0)

适用于 Android 15 及以上的 ARM64 或 x86_64 设备。应用在本机运行，无需 Root、ADB 或 Termux。**只用 Linux 就只下载 APK。** 要用 Windows，请用浏览器另行下载下方的一种环境包，应用本身不联网。

## 首次运行

1. 安装 APK，打开「启舱」。已有同签名旧版可直接覆盖安装。卸载或清除应用数据会删除工作盘和 Linux 存档。
2. 点「启动 Linux」，输入 `uname -a`。内置的是 Linux 命令行，使用 64 MiB 客体内存。退出前点「存档 → 保存会话」。
3. 要试 Windows，先点「测试本机显示与引导」，在横屏工具栏的「运行信息」中查看 UEFI 回执。此测试无需环境包，只检查显示和引导。

## 环境包

**Windows PE 和完整 Windows 共用一个工作盘槽，二选一。** 已有工作盘时无法安装另一个环境。移除工作盘会丢失其中的改动。请仅使用有权使用的介质。

### Windows PE ARM64 · 只读命令行

[下载 windows-pe-03.waimg（约 603 MiB）](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-pe/windows-pe-03.waimg) · [SHA-256](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-pe/windows-pe-03.waimg.sha256) · [PE 版本说明](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0-pe)

无需解压。点「安装环境包」，选择下载的 `.waimg`，装好后点「启动 Windows PE」。展开为 768 MiB，客体内存 3 GiB。可输入 `ver` 检查版本，输入 `wpeutil shutdown` 关机。

### Windows 11 ARM64 · 中文桌面

完整桌面环境正在上传。全部分卷核对通过后，下载入口会显示在这里。

## 实测范围

以下为 Android 16 x86_64 模拟器内的实际画面。Windows 使用 QEMU 软件模拟，双核、4 GiB 的测试中约 21 分钟时看到桌面。尚未实测 ARM64 手机性能。本版不提供 Windows 客体联网、音频或 3D 加速。

![WinArm 内运行的 Windows 11 ARM64 中文桌面](docs/images/windows.png)

[应用首页](docs/images/home.png) · [PE 命令行实测](docs/images/pe.png)

## 源码和诊断

下载 [WinArm-0.3.0-source.zip](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0/WinArm-0.3.0-source.zip) 查看本版项目源码、依赖索引和验收记录。压缩包内的文档记录了发布前的状态，环境包下载入口以本页为准。GitHub 自动生成的 `Source code` 只打包此分发仓库的文件。手机安装无需 [电脑端 ADB 诊断程序](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0/WinArm-Adb-0.3.0.jar)。
