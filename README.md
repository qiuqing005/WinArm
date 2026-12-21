# 启舱 · WinArm 0.4.0

**[下载 Android 安装包（约 55 MiB）](https://github.com/qiuqing005/WinArm/releases/download/v0.4.0/WinArm-0.4.0.apk)** · [安装包校验值](https://github.com/qiuqing005/WinArm/releases/download/v0.4.0/SHA256SUMS.txt) · [版本说明](https://github.com/qiuqing005/WinArm/releases/tag/v0.4.0)

适用于 Android 15 及以上的 ARM64 或 x86_64 设备，无需 Root、ADB 或 Termux。**手机只需安装 APK。** Linux 命令行已内置，Windows 可在应用内直接下载、校验并安装。

## 首次运行

1. 安装后打开「启舱」。已有同签名旧版请先正常关闭客体，再直接覆盖安装。**卸载或清除应用数据会删除工作盘和 Linux 存档。**
2. 在 Windows ARM64 区域点「下载环境包」，选择下面的一种环境。建议用 Wi-Fi，允许通知后可以在后台查看进度。

| 环境 | 下载量 | 建议可用空间 | 安装完成后 |
| --- | ---: | ---: | --- |
| Windows 11 ARM64 中文桌面 | 6.95 GiB | 30 GiB | 点「启动 Windows」，建议先选 2 核、4 GiB |
| Windows PE ARM64 只读命令行 | 603 MiB | 2 GiB | 点「启动 Windows PE」，输入 `ver` 查看版本 |

应用自动校验每个附件和完整环境包，直接读取 Windows 11 的 14 卷，**无需手动合并或解压**。点「停止并保留下载」后，再次选择同一环境即可续传。安装完成后自动清理该环境的下载缓存。

**两个环境共用一个工作盘槽。** 已有工作盘时会阻止新安装。移除工作盘会丢失其中的改动。使用 Windows 时，请在系统内正常关机后再返回。

只用 Linux 可直接点「启动 Linux」，输入 `uname -a`。退出前点「存档 → 保存会话」。要先检查本机显示和引导，可点「测试本机显示与引导」。

## 环境包

以下是**离线导入备选方式**。应用内下载使用同一批已发布的 0.3.0 环境资源，无需另下载这些文件。也可用「导入并检查系统盘」选择本机已安装系统的 ARM64 GPT RAW 整盘。请仅使用有权使用的介质。

### Windows PE ARM64 · 只读命令行

[下载 windows-pe-03.waimg（约 603 MiB）](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-pe/windows-pe-03.waimg) · [SHA-256](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-pe/windows-pe-03.waimg.sha256) · [PE 版本说明](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0-pe)

无需解压。点「安装环境包」，选择下载的 `.waimg`，装好后点「启动 Windows PE」。展开为 768 MiB，客体内存 3 GiB。可输入 `ver` 检查版本，输入 `wpeutil shutdown` 关机。

### Windows 11 ARM64 · 中文桌面

[全部 14 卷（约 6.95 GiB）](https://github.com/qiuqing005/WinArm/releases/tag/v0.3.0-windows) · [分卷和整包 SHA-256](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.sha256)

逐卷下载：[001](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.001) · [002](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.002) · [003](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.003) · [004](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.004) · [005](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.005) · [006](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.006) · [007](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.007)

[008](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.008) · [009](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.009) · [010](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.010) · [011](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.011) · [012](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.012) · [013](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.013) · [014](https://github.com/qiuqing005/WinArm/releases/download/v0.3.0-windows/windows-mobile-03.7z.014)

1. 把 `.001` 至 `.014` 全部放在同一个文件夹，保持文件名不变。用 7-Zip 或支持 7z 分卷的工具打开 **`.001`，只解压一次**。
2. 得到 `windows-mobile-03.waimg`（7,463,906,163 字节）。建议在电脑解压，只将这个文件复制到手机。手机上保留整包和初装工作盘实测共约 23.7 GiB，还需预留运行空间。手机本地解压需额外存放分卷。
3. 点「安装环境包」，选择 `.waimg`，安装后点「启动 Windows」。建议先用 2 核、4 GiB。保持前台，出现「系统准备工具」时点「取消」。
4. 退出前保存文件，在 Windows 开始菜单关机。看到「客体已正常关机」再返回。

## 实测范围

0.4.0 在 Android 16 x86_64 模拟器中实测了两套环境的 GitHub 断点续传、校验和安装。测试使用部分预填的缓存，Windows 11 的 14 卷均由 APK 联网补齐。两套工作盘的 SHA-256 均与验收原盘一致。未做全量联网下载或 ARM64 真机测试。

[选择环境](docs/images/choose-040.png) · [Windows 11 安装完成](docs/images/windows-040.png) · [PE 安装完成](docs/images/pe-040.png)

下面的运行画面来自 0.3.0 的 Android 16 x86_64 模拟器。Windows 使用 QEMU 软件模拟，双核、4 GiB 的测试中约 21 分钟时看到桌面。本版不提供 Windows 客体联网、音频或 3D 加速。

![WinArm 内运行的 Windows 11 ARM64 中文桌面](docs/images/windows.png)

[应用首页](docs/images/home.png) · [PE 命令行实测](docs/images/pe.png)

## 源码和诊断

下载 [WinArm-0.4.0-source.zip](https://github.com/qiuqing005/WinArm/releases/download/v0.4.0/WinArm-0.4.0-source.zip) 查看本版项目源码、依赖索引和验收记录。压缩包内的文档记录了发布前的状态，环境包下载入口以本页为准。GitHub 自动生成的 `Source code` 只打包此分发仓库的文件。手机安装无需 [电脑端 ADB 诊断程序](https://github.com/qiuqing005/WinArm/releases/download/v0.4.0/WinArm-Adb-0.4.0.jar)。
