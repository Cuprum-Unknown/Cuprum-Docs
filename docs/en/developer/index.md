# Choose a CUR package type

CUR (Cuprum User Repo) is Cuprum’s community mod directory and declarative packaging system. **CUR performs file-level declarative assembly only: it never compiles binaries and never executes recipe scripts.**

The official repository, local recipes and read-only third-party repositories all use the single unified **CUR v3 declarative recipe** format (`.toml` or `.json`). Start by picking the package kind that matches what you ship:

| What you ship | What the player receives | Package type |
| --- | --- | --- |
| A feature plugin you wrote from scratch | Your plugin (plus optional config or patcher) | [Mod](./forks.md#mod) |
| A separate fix plugin enabled alongside the original | The original mod and your fix | [Patch](./forks.md#patch) |
| A complete edition derived from another project’s source | Your full derived edition | [Fork](./forks.md#fork) |
| Custom sprites, textures or asset packs | Files under `CustomSprites`, `plugins` or `config` | [Assets](./forks.md#v3-kinds) |
| A full-game community JSON translation | Top-level `lang/` translation (no BepInEx required) | [Localization](./forks.md#v3-kinds) |
| A bundle of dependencies with no files of its own | Automatically pulls every listed dependency | [Metapack](./forks.md#v3-kinds) |

**Fixing the same bug can lead to either a Patch or a Fork.** Choose Patch when you ship an extra plugin that fixes the original. Choose Fork when you maintain and distribute your own edition of the original code.

## Common questions

- **I’m fixing my own published mod.** Keep its package ID and [release a new version](./publishing.md#update). If the upstream archive did not change and you are only fixing recipe rules or metadata, bump `revision` (`pkgrel`).
- **My mod requires a shared library.** It can still be a Mod. A library dependency alone doesn’t make it a Patch.
- **My plugin fixes the game itself.** You can publish it as a Patch. Leave the game out of the CUR dependency list.
- **I clicked Fork on GitHub.** What matters is what you ship. If you’re just proposing a change to the original author, you usually don’t need a separate package.
- **My edition can run alongside the original.** It’s still a Fork. Coexistence and compatibility with other mods are separate questions.

## What to prepare

1. [Choose a complete recipe example](./forks.md) and author your `.toml` (or `.json`) recipe.
2. [Configure dependencies and install rules](./layout.md) with each upstream artifact’s `sha256` and target placement (no need to repack upstream archives into a fixed folder layout).
3. Test locally under `cur:local/<namespace>/<name>` in Cuprum, then [submit to Cuprum-Store or host a third-party CUR repository](./publishing.md).
