# Author a CUR v3 recipe

Every CUR package uses the unified **CUR v3 declarative recipe** format (`.toml` or `.json`, at most 2 MiB; unknown fields are rejected). Set `schema_version = 3` (default in TOML if omitted) with `[package]`, `[relations]`, `[[sources]]`, `[[install]]` and `[publication]` for repository submissions (local recipes must omit `[publication]`). See the full specification in [recipe-v3.md](https://github.com/Cuprum-Unknown/Cuprum-Store/blob/main/cur/recipe-v3.md).

## `[package]` fields {#v3-recipe}

| Field | Required | Rules |
| --- | --- | --- |
| `id` | Yes | Official: `cur:<ns>/<name>`; local: `cur:local/<ns>/<name>`; third-party repo: `cur:<repo>/<ns>/<name>` (`<repo>` cannot be `official` or `local`) |
| `version` | Yes | Upstream three-part numeric version without leading zeros, e.g. `1.4.0` |
| `revision` | No | Packaging revision (`pkgrel`, default `1`, must be `>= 1`). When `> 1`, the canonical version key is `1.4.0-2` and sorts newer than `1.4.0` |
| `kind` | Yes | `mod`, `patch`, `fork`, `assets`, `localization` or `metapack` |
| `name` | Yes | Display name shown in the list; nonempty, no leading/trailing spaces, at most 128 UTF-8 bytes |
| `upstream` | Yes | Clean public `https://` project or repository URL |
| `license` | Yes | License permitting redistribution; nonempty, no leading/trailing spaces, at most 128 UTF-8 bytes |
| `summary` | No | One-line summary, at most 200 UTF-8 bytes |
| `description` | No | Markdown description, at most 16 KiB |
| `tags` | No | Up to 16 unique lowercase tags (`1–32` `[a-z0-9-]`) |
| `fork_of` | `fork` only | Upstream CUR ID (not self) or clean public `https://` URL |

Keep the same `id` when renaming a package or handing over maintenance. Choose a new ID when independently maintaining a fork.

## `[[sources]]` and tiered host trust

`metapack` must omit `sources`; other kinds declare 1–16 sources. Each source specifies a unique `id` (`1–32` `[a-z0-9_-]`, starting with `[a-z0-9]`), `kind` (`archive` requires `format = "zip" | "7z" | "rar"`; `file` requires a safe single `filename`), 64-character lowercase `sha256`, optional `size_bytes` (`1..=1 GiB`) and `origin`:

- **Tier 1 built-in allowlist** (no extra external-host prompt): `github.com` (redirect to `release-assets.githubusercontent.com` allowed), `raw.githubusercontent.com`, Thunderstore CDN, `gitlab.com`, `codeberg.org`.
- **Tier 2 public external HTTPS hosts**: allowed in `origin = { type = "https", url = "..." }`, highlighted in Cuprum’s Task Center for explicit per-transaction confirmation. Restricted to clean HTTPS, same-host redirects only (max 3 hops), and runtime DNS verification blocking private, loopback, link-local and reserved IPs.
- **Hard-blocked hosts**: IP literals, `localhost` / `*.local` / `*.internal` / single-label hosts, and Nexus CDN direct-file hosts (`*.nexus-cdn.com`, `cf-files.nexusmods.com`, `files.nexusmods.com`) are rejected.
- **`manual` sources**: for Nexus Mods and other browser-gated sites, set `origin = { type = "manual", page_url = "https://...", filename_hint = "...", note = "..." }` plus exact `sha256`. Players download the file in their browser and pick it in the Task Center for SHA-256 verification.

## Describe the mod for players

The optional `description` should tell players what the package does, how to use it and any requirements or limitations:

```toml
description = """
Type an item name at the top of your inventory to show matching items.

- Clear the search box to show all items again.
- Search currently covers item names only. It skips item descriptions.
"""
```

You can use Markdown headings, lists, emphasis, quotes, code and HTTPS links. Keep the description within 16 KiB. For images, use direct PNG links on `raw.githubusercontent.com` with a maximum of 2 MiB and 2048 × 2048 pixels per image. Players click to load images, so include essential instructions in the text.

## `[publication]` and format checks

Repository submissions include the UTC publication timestamp at the end of the recipe:

```toml
[publication]
published_at = "2026-12-26T00:00:00Z"
```

Never put `revoked_at` inside a recipe file; use a sibling `<version>.revoked.json` marker instead. Local recipes (`cur:local/`) must omit `[publication]`.

- Each ID segment takes 1–48 lowercase English letters, digits or hyphens, and cannot start or end with a hyphen.
- Use three numbers without leading zeros (`1.4.0`), not `v1.4`, `1.4.0-beta` or `1.4.0+build`. Put packaging revisions in `revision`.
- Every HTTPS URL must omit credentials, ports, query strings and fragments.
