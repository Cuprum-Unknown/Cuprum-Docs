# 填写 cuprum.toml

第一次发布，先复制一份 [Mod、Patch 或 Fork 示例](./forks.md)。下面这张表可以帮你把示例改成自己的包。所有基本信息都放在 `[package]` 下。

## 必填信息

| 字段 | 填什么 | 例子 |
| --- | --- | --- |
| `id` | 给包取一个长期使用的唯一标识，格式为 `cur:作者或团队/包名` | `cur:alice/bag-search` |
| `name` | 玩家在列表里看到的名称，可以用中文 | `背包搜索` |
| `version` | 你这次发布的版本 | `1.0.0` |
| `category` | 小写的包类型 | `mod`、`patch` 或 `fork` |
| `source` | 你维护这个项目的源码地址 | `https://github.com/alice/bag-search` |
| `license` | 实际允许你分发这些文件的许可证 | `MIT` |
| `fork_of` | **仅 Fork 必填**。原版的 CUR ID 或 HTTPS 源码地址 | `cur:alice/bag-search` |

给包改显示名称或更换维护者时，保留原来的 `id`。如果要独立发布另一个项目的派生版，给自己的版本选一个新 ID。

## 写给玩家看的介绍

`description` 可选。建议先写玩家能用它做什么，再写使用方法、前置要求和已知限制。下面的内容放在 `[package]` 中，替换示例原有的 `description`。

```toml
description = """
在背包顶部输入物品名称，列表会只显示匹配的物品。

- 清空搜索框即可显示全部物品。
- 目前只支持按名称搜索，不能搜索物品说明。
"""
```

可以用 Markdown 写标题、列表、强调、引用、代码和 HTTPS 链接。介绍最多 16 KiB。图片请使用 `raw.githubusercontent.com` 上的 PNG 直链，每张不超过 2 MiB 和 2048 × 2048 像素。玩家点开后才会加载图片，所以请把必要步骤写在正文里。

## 哪些字段可以省略？

没有前置模组、冲突或替代关系，就不必写对应字段。需要时，把 `dependencies` 放在 `[package]` 下，把 `provides` 和 `conflicts` 放在单独的 `[package.relations]` 下。详见[依赖与兼容性](./dependencies.md)。

下载地址和发布时间在[发布时](./publishing.md)填写。不要把它们或其他自定义字段加入 `cuprum.toml`。

## 格式检查

- ID 的两段各用 1–48 个小写英文字母、数字或连字符。连字符不能在开头或结尾。
- 版本用三段数字，不加前导零。写 `1.0.0`，不要写 `v1.0`、`1.0.0-beta` 或 `1.0.0+build`。
- 名称和许可证不能为空，首尾不留空格，每项最多 128 个 UTF-8 字节。
- 源码地址使用 HTTPS，去掉账号、密码、端口、查询参数和页内锚点。
