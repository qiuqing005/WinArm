# Windows ARM64 软件模拟冷启动实验

目标是测出三项改动分别对完整桌面时间的影响。每组从同一份正常关机备份恢复到独立测试实例。实验后删除测试实例即可回退。精简镜像启用了 CompactOS，解压可以减少客体 CPU 的解压工作，也可能增加磁盘读取。更大的翻译缓存只有在重复翻译开销明显时才可能受益。

## 已安装的精简系统

通过文件交换把 [GuestTrial.ps1](GuestTrial.ps1) 复制到客体。在文件所在目录打开原生 ARM64 Windows PowerShell，用当前桌面用户运行。脚本检查 C 盘序列号 WINARMOS。

Windows 客户端默认的 Restricted 策略会阻止本地脚本运行。核对脚本内容后，在每个用于测试的 PowerShell 窗口先运行 `Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned`，只对当前进程生效。若组策略限制运行或文件带有网络来源标记，请使用管理员认可的签名版本和执行策略。

| 分组 | 操作 |
| --- | --- |
| 对照 | 运行 `./GuestTrial.ps1`，记录压缩状态、透明度、任务栏动画和窗口动画 |
| 系统盘 | 确认 Android 有足够的工作盘增长空间，客体 C 盘至少空余 12 GiB。以管理员身份运行 `./GuestTrial.ps1 Expand`，等待 CompactOS 解压完成，记录空间变化 |
| 显示 | 运行 `./GuestTrial.ps1 Effects`，关闭当前用户的透明效果、任务栏动画和窗口最小化动画，重新登录后核对效果 |

两个修改命令均可追加 `-WhatIf` 预览。操作失败时重新从备份恢复测试实例。每组完成准备后正常关机，再计时冷启动。

## 翻译缓存

下载 [构建 20001 项目源码](https://github.com/qiuqing005/WinArm/releases/download/v2.0.0-20001/WinArm-2.0.0-20001-source.zip)，解压并把 [cache.patch](cache.patch) 放进 winarm-loader 根目录，在该目录执行以下命令。

```sh
git apply --check cache.patch
git apply cache.patch
python tests/test_profiles.py
```

按源码构建说明准备 Android SDK 36、JDK、固件和运行组件，在独立测试环境安装自行签名的 APK。用同一 APK 和原始备份分别测默认 128 MiB 和勾选「本次试用 256 MiB 翻译缓存」。每次启动都以运行信息显示的实际值分组。256 MiB 需要扣除系统预留和客体内存后至少剩余 1024 MiB，且温控为正常或轻微。仅启动时检查。

## 记录

Win10、Win11 分开测。固定设备、2 核、4096 MiB、网络、音频、显示色深和采样间隔。每组交替冷启动至少三次，记录启动到 EFI 移交、首见完整桌面（背景、图标和任务栏齐全）、Win+R 可输入的秒数，以及读写字节、温控、异常和采样间隔。按组报告中位数和范围，单独列出超时或失败。五分钟目标以完整桌面为准。KVM、Root 和持续负载温控分别验收。
