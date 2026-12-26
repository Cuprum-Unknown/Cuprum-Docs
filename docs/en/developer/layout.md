# Declarative install rules and target domains

CUR v3 consumes upstream `.zip`, `.7z`, `.rar` archives or standalone files directly — upstream releases never need to be repacked into a special folder hierarchy. `[[install]]` rules select and place files deterministically with **zero script execution**.

## `[[install]]` rule fields {#v3-install}

`metapack` must omit `install`; other package kinds declare 1–64 rules executed in declaration order:

| Field | Purpose |
| --- | --- |
| `from` | References a declared `sources[].id` |
| `target` | Destination domain: `plugins`, `patchers`, `config`, `sprites` or `lang` |
| `strip_prefix` | Relative POSIX prefix stripped before matching (files outside the prefix are skipped) |
| `include` / `exclude` | Up to 32 safe glob patterns (supports whole-segment `**` and intra-segment `*` only; rejects `?`, `[...]`, `{a,b}`, `..` and `\`) |
| `directory` | `plugins` only: deploys under `BepInEx/plugins/<directory>/` (must agree across rules) |
| `into` | Relative destination subdirectory inside the target (`lang` forbids `into`) |
| `rename` | Safe single filename; requires the rule to match **exactly 1 file** |
| `on_conflict` | When a later rule hits an earlier rule’s destination: `error` (default) or `replace` |
| `policy` | `config` only: `preserve` keeps user-edited config files on upgrade and writes updated defaults beside them as `<file>.cur-new` |
| `optional` | Default `false`; when `true`, matching 0 files does not abort assembly |

## Allowed targets per `package.kind`

| `package.kind` | Allowed `target` values | Target location & security checks |
| --- | --- | --- |
| `mod`, `patch`, `fork` | `plugins`, `patchers`, `config` | `BepInEx/plugins/`, `BepInEx/patchers/`, `BepInEx/config/`; every `.dll` must pass PE (`MZ`) header verification |
| `assets` | `plugins`, `sprites`, `config` | `sprites` deploys to `CustomSprites/`; executables/DLLs are blocked in non-code targets |
| `localization` | `lang` | Top-level full-game translation JSON only; no subdirectories or executables |
| `metapack` | *(none)* | Must omit `sources` and `install` |

## Check before publishing

- Compute the 64-character lowercase SHA-256 of each uploaded file (`sha256sum` on Linux/macOS or `Get-FileHash -Algorithm SHA256` on Windows) and place it in `sources[].sha256`.
- Leave out game files, personal settings, saves, secrets and anything you lack permission to distribute; include required license and attribution files.
- Assembled destination paths must be unique even when ignoring case. Symbolic links, absolute paths and `..` are rejected.
- Archives are limited to 1 GiB compressed, 2 GiB extracted, 512 MiB per file and 4096 files and directories combined.
- Test on a clean copy of the game as a [local recipe](./publishing.md#local-recipe) before submitting.

Once ready, [publish to CUR or host a third-party repository](./publishing.md).
