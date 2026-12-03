# 快速开始

Cuprum 是面向 **Casualties: Unknown** 的非官方桌面模组管理器与 Steam 启动器。

::: warning Alpha
Cuprum 仍处于早期开发阶段。本文档描述当前开发版本，已发布版本的界面和功能可能有所不同。操作已有模组环境前，建议自行备份存档和配置。
:::

## 1. 下载并启动

前往 [GitHub Releases](https://github.com/Cuprum-Unknown/Cuprum/releases)，选择与你的系统匹配的发行文件。

- **Windows**：运行安装器，或解压 ZIP 后启动 Cuprum。
- **Linux**：解压发行压缩包，需要 GTK 4.14 或更新版本。若可执行文件没有执行权限，在解压后的目录运行：

  ```sh
  chmod +x Cuprum
  ./Cuprum
  ```

macOS 尚未经过实机验证，不作为当前推荐平台。

## 2. 设置游戏目录

首次启动时，设置向导会引导你选择游戏目录、检查 BepInEx、设置下载目录与外观。也可以在 **设置** 中重新运行向导。

优先尝试自动检测 Steam 游戏目录。如果检测失败，在 Steam 库中右键游戏，选择管理 → 浏览本地文件，然后在 Cuprum 中选择打开的游戏根目录。

## 3. 安装 BepInEx

BepInEx 是模组加载器，不是普通模组。先关闭游戏，进入 **设置 → BepInEx**。

1. 首次安装建议选择 BepInEx 5 LTS；6 Mono 是实验性选项。
2. 点击安装，等待下载和校验。
3. 打开右侧任务中心，检查目标路径、替换文件和警告，确认应用。
4. 若已有安装但文件缺失，可使用修复功能。修复前检查备份位置和替换范围。

修复不会覆盖 BepInEx 的 plugins、config 和 patchers 目录。

## 4. 安装第一个模组

打开 **模组 → 模组浏览**，选择 Thunderstore 或 Nexus，或者在 **已安装** 页面导入本地文件。具体步骤见[模组管理](./mods)。

完成后，从侧栏底部点击 **启动游戏**。Cuprum 会通过 Steam 启动游戏，而不是直接执行游戏 EXE；Linux 玩家仍使用 Steam 配置的 Proton 环境。

## 下一步

- [管理模组档案](./profiles)
- [创建或加入联机房间](./multiplayer)
- [排查常见问题](../support/)
