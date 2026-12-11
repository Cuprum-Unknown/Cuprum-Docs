# 认识 cuprum.toml

Manifest 就是随你的项目维护的一份包说明。你可以从下面这个最小示例开始，不需要把所有可选字段都写上。

```toml
[package]
id = "cur:alice/inventory-fix"
version = "1.0.0"
name = "Inventory Fix"
category = "patch"
source = "https://github.com/alice/inventory-fix"
license = "MIT"
```

## 基本信息

| 字段 | 作用 | 示例 |
| --- | --- | --- |
| `id` | 包的长期身份，不是显示名称 | `cur:alice/inventory-fix` |
| `version` | 当前发布版本 | `1.0.0` |
| `name` | 玩家看到的名称 | Inventory Fix |
| `category` | 包的类型 | `mod`、`patch`、`fork` |
| `source` | 源码地址 | GitHub 仓库的 HTTPS URL |
| `license` | 分发许可证 | MIT |

以上六项都必填。ID 的命名空间和名称分别允许 1–48 个小写 ASCII 字母、数字及内部连字符。版本必须是三个无前导零的数字（每段不超过 4294967295）。名称、许可证不得为空或含控制字符，最多 128 UTF-8 字节，不留首尾空白。来源地址不能带凭据、非默认端口、查询参数或片段。

普通插件用 `mod`，修复插件可用 `patch`，直接维护另一个项目的派生版本用 `fork` 并补充 `fork_of`。

## 写一段玩家能看懂的介绍

在 `[package]` 内加入：

```toml
description = """
# Inventory Fix

修复背包中物品显示异常的问题。

- 不改变存档格式
- 无需额外配置
"""
```

介绍支持标题、列表、强调、引用、代码、链接和图片。使用普通 Markdown，不要写 HTML、JavaScript 或 CSS。最多 16 KiB UTF-8，除换行和制表符外不允许控制字符。链接只打开 HTTPS；图片暂时仅支持 GitHub raw 上的 PNG（2 MiB、2048×2048 以内），玩家点击后加载。

::: warning 兼容性
旧客户端不认识 description。等支持它的客户端发布后，再将含此字段的条目提交到正式索引。
:::

## 其他可选字段

| 字段 | 用途 |
| --- | --- |
| `dependencies` | 所需 CUR 包或 Cuprum 虚拟依赖的版本约束 |
| `fork_of` | Fork 的上游 ID 或 HTTPS 源码地址 |
| `relations.provides` | 本包提供的精确上游 `cur:namespace/name@版本` |
| `relations.conflicts` | 不允许同时启用的实际包 ID |

见 [依赖与冲突](./dependencies.md) 和 [Fork 与补丁](./forks.md)。未定义的字段会被拒绝；下载链接、哈希和发布时间由发布工具写入索引，不放进 Manifest。
