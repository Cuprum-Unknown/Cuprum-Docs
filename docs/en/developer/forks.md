# Complete recipe examples

All CUR packages (official, local and third-party repositories) use the unified **CUR v3 declarative recipe** format (`.toml` or `.json`). All authors, packages, versions, hashes and URLs below are fictional; replace them with your own details and license.

## Mod · Publish a feature you wrote {#mod}

Alice built an inventory search mod with a preserved default config and an optional pinyin add-on. Her upstream GitHub Release ZIP wraps files inside `BagSearch-v1.4.0/`; the recipe maps files cleanly using `strip_prefix` and `directory` without repacking.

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
summary = "Inventory search plugin with customizable keybinds."
tags = ["ui", "qol"]

[relations]
depends = ["bepinex>=5.4.21,<6.0.0"]

[[relations.optdepends]]
requirement = "cur:alice/pinyin-helper>=1.0.0,<2.0.0"
reason = "Adds Chinese pinyin search support."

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

## Patch · Ship a separate fix {#patch}

Bob found that Bag Search 1.4.0 doesn’t accept Chinese input and wrote a separate fix plugin that runs alongside it. He ships only `BagSearchInputFix.dll` and declares the original under `[relations].depends`.

```toml
schema_version = 3

[package]
id = "cur:bob/bag-search-input-fix"
version = "1.0.0"
kind = "patch"
name = "Bag Search Input Fix"
upstream = "https://github.com/bob/bag-search-input-fix"
license = "MIT"
description = "Fixes Chinese input in the search box. Enable alongside Bag Search 1.4.0."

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

Leave the original DLL out of the patch and keep the original off `conflicts`. If the original is hosted on Thunderstore, depend on `thunderstore:<Owner>-<Name>` directly.

## Fork · Maintain your own edition {#fork}

Carol has permission to redistribute Alice’s code. She fixes Chinese input, adds pinyin search, picks her own package ID, identifies upstream in `fork_of`, and declares `conflicts` / `replaces` in `[relations]`.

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
description = "Based on Bag Search by Alice. Fixes Chinese input and adds pinyin search."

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

### Can my Fork replace the original? {#compatibility}

Answer two separate questions:

1. **Can both editions run together?** Declare `conflicts` if they cannot; add `replaces` if players installing your fork should be prompted in the Task Center to replace the original.
2. **Do other mods requiring the original work with your edition?** Only add exact `provides = ["cur:alice/bag-search@1.4.0"]` after verifying compatibility.

When a player explicitly chooses the original, Cuprum installs it or reports a conflict and never silently substitutes a fork.

## Assets, Localization and Metapack {#v3-kinds}

### Assets pack with a `manual` browser source

When an upstream archive is hosted on Nexus Mods or another browser-downloaded site, use `type = "manual"`. Cuprum opens the public page and verifies the user-supplied file against `sha256`:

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
note = "Download Main File v1.0.0 from the page, then select the file here."

[[install]]
from = "pack"
include = ["**/*.png"]
target = "sprites"
into = "PixelHud"
```

### Localization and Metapack

- **`localization`**: allows only `target = "lang"` with no `into` subdirectory, installing top-level full-game translation JSON files without requiring BepInEx.
- **`metapack`**: omits `sources` and `install` completely and lists `relations.depends` (mixing CUR and `thunderstore:<Owner>-<Name>` IDs) plus optional `optdepends` to install a curated bundle in one transaction.

Next, [review all recipe fields](./manifest.md) or [check install rules and target domains](./layout.md).
