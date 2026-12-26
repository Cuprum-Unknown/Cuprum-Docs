# 编写 CUR v3 配方

所有 CUR 包均采用 **CUR v3 声明式配方**（`.toml` 或 `.json`，单文件不超过 2 MiB，拒绝未知字段）。顶层声明 `schema_version = 3`（TOML 中省略时默认为 3），包含 `[package]`、`[relations]`、`[[sources]]`、`[[install]]` 以及提交到远程仓库时填写的 `[publication]`（本机测试配方必须省略 `[publication]`）。完整技术规范见 [recipe-v3.md](https://github.com/Cuprum-Unknown/Cuprum-Store/blob/main/cur/recipe-v3.md)。

## `[package]` 字段 {#v3-recipe}

| 字段 | 必填 | 说明 |
| --- | --- | --- |
| `id` | 是 | 官方：`cur:<ns>/<name>`；本机测试：`cur:local/<ns>/<name>`；第三方仓库：`cur:<repo>/<ns>/<name>`（`<repo>` 不能为 `official` 或 `local`） |
| `version` | 是 | 上游三段数字版本，不加前导零，例如 `1.4.0` |
| `revision` | 否 | 打包修订号（`pkgrel`，默认 `1`，须 `>= 1`）。`revision > 1` 时规范版本键为 `1.4.0-2`，排序高于 `1.4.0` |
| `kind` | 是 | `mod`、`patch`、`fork`、`assets`、`localization` 或 `metapack` |
| `name` | 是 | 玩家在列表中看到的名称，非空、无首尾空格、最多 128 UTF-8 字节 |
| `upstream` | 是 | 上游项目主页或源码仓库的干净公开 HTTPS 地址 |
| `license` | 是 | 允许分发该内容的许可证，非空、无首尾空格、最多 128 UTF-8 字节 |
| `summary` | 否 | 单行简介，最多 200 UTF-8 字节 |
| `description` | 否 | Markdown 详细介绍，最多 16 KiB |
| `tags` | 否 | 最多 16 个不重复的小写标签（`1–32` 位 `[a-z0-9-]`） |
| `fork_of` | 仅 `fork` 必填 | 上游 CUR ID（不能是自身）或干净公开 HTTPS 地址 |

给包改显示名称或更换维护者时，保留原来的 `id`。独立维护他人的派生版时，使用自己的新 ID。

## `[[sources]]` 与下载来源信任分层

`metapack` 必须省略 `sources`；其他类型声明 1–16 个来源。每项包含唯一 `id`（`1–32` 位 `[a-z0-9_-]`，首字符为字母或数字）、`kind`（`archive` 须填 `format = "zip" | "7z" | "rar"`；`file` 须填安全单文件名 `filename`）、64 位小写 `sha256`、可选 `size_bytes`（`1..=1 GiB`）及 `origin`：

- **Tier 1 内置白名单主机**（无需额外外部域名确认）：`github.com`（允许跳转 `release-assets.githubusercontent.com`）、`raw.githubusercontent.com`、Thunderstore CDN、`gitlab.com`、`codeberg.org`。
- **Tier 2 公开外部 HTTPS 主机**：允许通过 `origin = { type = "https", url = "..." }` 引用，任务中心会高亮列出外部域名并要求玩家本次显式确认；仅允许同域 HTTPS 重定向（最多 3 跳），并在下载前校验 DNS 解析结果不含回环、私网、链路本地或保留地址。
- **硬性拦截主机**：IP 字面量、`localhost` / `*.local` / `*.internal` / 单段主机名，以及 Nexus CDN 直链域名（`*.nexus-cdn.com`、`cf-files.nexusmods.com`、`files.nexusmods.com`）均被拒绝。
- **`manual` 手动来源**：用于 Nexus Mods 等需浏览器下载的站点，填写 `origin = { type = "manual", page_url = "https://...", filename_hint = "...", note = "..." }` 与精确 `sha256`，玩家自行下载后在任务中心选择本地文件，Cuprum 核验哈希后再组装。

## 写给玩家看的介绍

`description` 可选。建议先写玩家能用它做什么，再写使用方法、前置要求和已知限制：

```toml
description = """
在背包顶部输入物品名称，列表会只显示匹配的物品。

- 清空搜索框即可显示全部物品。
- 目前只支持按名称搜索，不能搜索物品说明。
"""
```

可以用 Markdown 写标题、列表、强调、引用、代码和 HTTPS 链接。介绍最多 16 KiB。图片请使用 `raw.githubusercontent.com` 上的 PNG 直链，每张不超过 2 MiB 和 2048 × 2048 像素。玩家点开后才会加载图片，请把必要步骤写在正文里。

## `[publication]` 与格式检查

提交到官方仓库或第三方仓库时，在配方末尾写明 UTC 发布时间：

```toml
[publication]
published_at = "2026-12-26T00:00:00Z"
```

撤销时间 `revoked_at` 不得直接写入配方，必须通过同目录的 `<版本>.revoked.json` 标记文件声明。本机配方（`cur:local/`）不得包含 `[publication]`。

- ID 每段用 1–48 个小写英文字母、数字或连字符，连字符不能在开头或结尾。
- 版本用三段数字，不加前导零。写 `1.4.0`，不要写 `v1.4`、`1.4.0-beta` 或 `1.4.0+build`；打包修订号单独写在 `revision` 字段。
- 所有 HTTPS 地址必须去掉账号、密码、端口、查询参数和页内锚点。
