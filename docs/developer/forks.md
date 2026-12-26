# 各类包的完整配方示例

所有 CUR 包（官方仓库、本机测试、第三方仓库）统一使用 **CUR v3 声明式配方**（`.toml` 或 `.json`）。示例中的作者、包名、版本、哈希和地址均为虚构，请替换为实际信息与真实许可证。

## Mod · 发布自己的功能 {#mod}

Alice 写了一个带默认配置与可选拼音插件的背包搜索模组。上游 GitHub Release 压缩包里带有一层 `BagSearch-v1.4.0/` 目录，配方通过 `strip_prefix` 与 `directory` 直接声明落盘位置，无需重新打包。

```toml
schema_version = 3

[package]
id = "cur:alice/bag-search"
version = "1.4.0"
revision = 1
kind = "mod"
name = "Bag Search"
upstream = "https://github.com/alice/bag-search"
license = "MIT"
summary = "支持快捷键与自定义配置的背包搜索插件。"
tags = ["ui", "qol"]

[relations]
depends = ["bepinex>=5.4.21,<6.0.0"]

[[relations.optdepends]]
requirement = "cur:alice/pinyin-helper>=1.0.0,<2.0.0"
reason = "提供中文拼音检索支持。"

[[sources]]
id = "release"
kind = "archive"
format = "zip"
sha256 = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"

[sources.origin]
type = "https"
url = "https://github.com/alice/bag-search/releases/download/v1.4.0/bag-search-1.4.0.zip"

[[sources]]
id = "cfg"
kind = "file"
filename = "alice.bagsearch.cfg"
sha256 = "fedcba9876543210fedcba9876543210fedcba9876543210fedcba9876543210"

[sources.origin]
type = "https"
url = "https://raw.githubusercontent.com/alice/bag-search/v1.4.0/alice.bagsearch.cfg"

[[install]]
from = "release"
strip_prefix = "BagSearch-v1.4.0"
include = ["BagSearch.dll", "Assets/**"]
exclude = ["**/*.pdb"]
target = "plugins"
directory = "BagSearch"

[[install]]
from = "cfg"
target = "config"
policy = "preserve"

[publication]
published_at = "2026-12-26T00:00:00Z"
```

## Patch · 给原版加一个修复插件 {#patch}

Bob 发现 Bag Search 1.4.0 无法输入中文，另写了一个修复插件，必须和原版一起启用。Bob 只分发 `BagSearchInputFix.dll`，在 `[relations].depends` 中声明对原版的依赖。

```toml
schema_version = 3

[package]
id = "cur:bob/bag-search-input-fix"
version = "1.0.0"
kind = "patch"
name = "Bag Search Input Fix"
upstream = "https://github.com/bob/bag-search-input-fix"
license = "MIT"
description = "修复搜索框无法输入中文的问题。请与 Bag Search 1.4.0 一起启用。"

[relations]
depends = ["cur:alice/bag-search@1.4.0"]

[[sources]]
id = "dll"
kind = "file"
filename = "BagSearchInputFix.dll"
sha256 = "1111111111111111111111111111111111111111111111111111111111111111"

[sources.origin]
type = "https"
url = "https://github.com/bob/bag-search-input-fix/releases/download/v1.0.0/BagSearchInputFix.dll"

[[install]]
from = "dll"
target = "plugins"
directory = "BagSearchInputFix"

[publication]
published_at = "2026-12-26T00:00:00Z"
```

不要把原版 DLL 打包进补丁，也不要把原版列为冲突。如果原版在 Thunderstore 发布，可直接依赖 `thunderstore:<Owner>-<Name>`。

## Fork · 维护自己的派生版 {#fork}

Carol 获得了再分发许可，直接在 Alice 的代码里修好中文输入并增加拼音搜索。她选择独立包 ID，通过 `fork_of` 指明上游，并在 `[relations]` 声明冲突与替代关系。

```toml
schema_version = 3

[package]
id = "cur:carol/bag-search-plus"
version = "2.0.0"
kind = "fork"
fork_of = "cur:alice/bag-search"
name = "Bag Search Plus"
upstream = "https://github.com/carol/bag-search-plus"
license = "MIT"
description = "基于 Alice 的 Bag Search，修复中文输入并增加拼音搜索。"

[relations]
conflicts = ["cur:alice/bag-search"]
replaces = ["cur:alice/bag-search"]

[[sources]]
id = "release"
kind = "archive"
format = "zip"
sha256 = "2222222222222222222222222222222222222222222222222222222222222222"

[sources.origin]
type = "https"
url = "https://github.com/carol/bag-search-plus/releases/download/v2.0.0/bag-search-plus.zip"

[[install]]
from = "release"
target = "plugins"
directory = "BagSearchPlus"

[publication]
published_at = "2026-12-26T00:00:00Z"
```

### 我的 Fork 能替代原版吗？ {#compatibility}

分两步判断：

1. **能与原版同时启用吗？** 如果两者冲突，写 `conflicts`；希望玩家安装你的 Fork 时在任务中心显式确认替换原版，可加上 `replaces`。
2. **依赖原版的其他模组，用你的版本也能正常工作吗？** 验证通过后再在 `[relations]` 中填写精确版本的 `provides = ["cur:alice/bag-search@1.4.0"]`。未验证前不要填写。

玩家明确选择原版时，Cuprum 仍会安装原版或提示冲突，绝不会静默换成 Fork。

## Assets、Localization 与 Metapack 示例 {#v3-kinds}

### Assets（素材包）与 `manual` 手动来源

当上游资源托管在 Nexus Mods 等需浏览器下载的站点时，使用 `manual` 来源，Cuprum 会引导玩家打开公开页面并校验本地文件的 SHA-256：

```toml
schema_version = 3

[package]
id = "cur:local/dana/pixel-hud"
version = "1.0.0"
kind = "assets"
name = "Pixel HUD Sprites"
upstream = "https://www.nexusmods.com/scavprototype/mods/1234"
license = "CC-BY-4.0"

[[sources]]
id = "pack"
kind = "archive"
format = "7z"
sha256 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"

[sources.origin]
type = "manual"
page_url = "https://www.nexusmods.com/scavprototype/mods/1234"
filename_hint = "pixel-hud-1.0.0.7z"
note = "请从页面下载 v1.0.0 主文件后在此选择。"

[[install]]
from = "pack"
include = ["**/*.png"]
target = "sprites"
into = "PixelHud"
```

### Localization（译本）与 Metapack（纯依赖元包）

- **`localization`**：仅允许 `target = "lang"` 且不设 `into`，安装顶层正式版游戏翻译 JSON，无需 BepInEx。
- **`metapack`**：省略 `sources` 和 `install`，只在 `[relations]` 中列出 `depends`（可混合 CUR 与 `thunderstore:<Owner>-<Name>`）与可选的 `optdepends`，一键安装整组模组。

下一步可以[查阅完整配方字段](./manifest.md)，或了解[组装规则与安全限制](./layout.md)。
