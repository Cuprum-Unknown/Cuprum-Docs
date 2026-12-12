# Fill in cuprum.toml

Start with a [Mod, Patch or Fork example](./forks.md). Use this page to replace the sample values with your own. The basic fields go under `[package]`.

## Required details

| Field | What to enter | Example |
| --- | --- | --- |
| `id` | A stable, unique ID in the form `cur:author-or-team/package-name` | `cur:alice/bag-search` |
| `name` | The name players see in the list | `Bag Search` |
| `version` | The version you’re releasing | `1.0.0` |
| `category` | The package type in lowercase | `mod`, `patch` or `fork` |
| `source` | The source repository for your project | `https://github.com/alice/bag-search` |
| `license` | The license under which you distribute the files | `MIT` |
| `fork_of` | **Required only for Forks.** The original project’s CUR ID or HTTPS source URL | `cur:alice/bag-search` |

Keep the same `id` when changing the display name or handing over maintenance. Choose a new ID if you’re independently publishing your own edition of someone else’s project.

## Describe the mod for players

The optional `description` should tell players what they can do, how to use the mod and what requirements or limitations to expect. Replace the example’s existing `description` under `[package]` with your own.

```toml
description = """
Type an item name at the top of your inventory to show matching items.

- Clear the search box to show all items again.
- Search currently covers item names only. It skips item descriptions.
"""
```

You can use Markdown headings, lists, emphasis, quotes, code and HTTPS links. Keep the description within 16 KiB. For images, use direct PNG links on `raw.githubusercontent.com` with a maximum of 2 MiB and 2048 × 2048 pixels per image. Players click to load images, so include essential instructions in the text.

## What can I leave out?

Skip any dependencies, conflicts or compatibility claims that don’t apply. Put `dependencies` under `[package]` and use a separate `[package.relations]` section for `provides` and `conflicts`. See [Dependencies and compatibility](./dependencies.md).

Supply the download URL and publication time [when you publish](./publishing.md). Leave these and any custom fields out of `cuprum.toml`.

## Format checks

- Each half of the ID takes 1–48 lowercase English letters, digits or hyphens. Don’t start or end either half with a hyphen.
- Use three numbers without leading zeros. Write `1.0.0`. Avoid `v1.0`, `1.0.0-beta` and `1.0.0+build`.
- The name and license must each be nonempty, with no surrounding spaces and at most 128 UTF-8 bytes.
- Use HTTPS source URLs without credentials, ports, query strings or fragments.
