# 制作发布用的 ZIP

把编译好的插件和运行时需要的资源放进 ZIP。打开压缩包，第一层就应该能看到 `BepInEx` 文件夹。

## 按你的包类型选择文件

下面三行代表三个不同的 ZIP，每个示例只列出插件文件。

| 包 | ZIP 中的文件路径 |
| --- | --- |
| Mod · 背包搜索 | `BepInEx/plugins/BagSearch/BagSearch.dll` |
| Patch · 中文输入修复 | `BepInEx/plugins/BagSearchInputFix/BagSearchInputFix.dll` |
| Fork · 背包搜索增强版 | `BepInEx/plugins/BagSearchPlus/BagSearchPlus.dll` |

补丁只带自己的 DLL。派生版要带齐自己运行所需的文件。如果需要纹理、翻译等资源，建议放在插件旁边，例如 `BepInEx/plugins/BagSearch/lang/zh-CN.json`。

ZIP 根目录还可以放 `README.md`、`LICENSE`、`LICENSE.txt` 和 `cuprum.toml`。按许可证要求保留署名和许可文件。项目里的 `cuprum.toml` 用于投稿，可以不放进 ZIP。如果放进去，内容要与投稿时使用的文件一致。

## 上传前自查

- 打开 ZIP 能直接看到 `BepInEx/plugins/`，其中至少有一个 DLL。外面没有多余的项目文件夹。
- 没有打包游戏文件、个人配置、存档、密钥或无权分发的文件。
- 没有放入 `BepInEx/config` 或 `BepInEx/patchers`。以普通插件运行的 Harmony 补丁可以发布，预加载补丁暂不支持。
- 文件名没有重复，忽略大小写后也不重复。不要使用符号链接、绝对路径或 `..`。
- 用干净的游戏副本测试 ZIP，只装你列出的前置模组。确认插件能加载，资源能正常显示，安装说明没有遗漏。

大文件限制为 ZIP 最大 1 GiB，解压后总计最多 2 GiB，单文件最多 512 MiB，压缩包内的文件和目录合计最多 4096 项。

检查完成后，[上传 ZIP 并投稿](./publishing.md)。
