# Should I publish a Mod, a Patch, or a Fork?

CUR (Cuprum User Repo) is Cuprum’s community mod directory. Choose a category based on what you ship. A **Mod** adds a feature, a **Patch** delivers a separate fix, and a **Fork** is a complete edition derived from another project.

Take Bag Search as an example. Pick the row closest to your project and follow the link for a complete example.

| What you built | What the player installs | Choose |
| --- | --- | --- |
| A search feature you wrote from scratch | Your search plugin | [Mod](./forks.md#mod) |
| A separate plugin that fixes Chinese text input in Bag Search | Bag Search and your fix | [Patch](./forks.md#patch) |
| A complete edition you built by changing the original source | Your edition. In this example, the player disables the original | [Fork](./forks.md#fork) |

**Fixing the same bug can lead to either a Patch or a Fork.** Choose Patch when you ship an extra plugin that fixes the original. Choose Fork when you maintain and distribute your own edition of the original code.

## Common questions

- **I’m fixing my own published mod.** Keep its package ID and [release a new version](./publishing.md#update).
- **My mod requires a shared library.** It can still be a Mod. A library dependency alone doesn’t make it a Patch.
- **My plugin fixes the game itself.** You can publish it as a Patch. Leave the game out of the CUR dependency list.
- **I clicked Fork on GitHub.** What matters is what you ship. If you’re just proposing a change to the original author, you usually don’t need a separate package.
- **My edition can run alongside the original.** It’s still a Fork. Coexistence and compatibility with other mods are separate questions.

## What to prepare

Players find your work in Cuprum and download the ZIP you publish.

1. [Choose a complete example](./forks.md) and create `cuprum.toml` in your project. Give your work a name and version, and list what else players need.
2. [Build the ZIP](./layout.md) with your compiled BepInEx plugin and its required resources.
3. [Publish to CUR](./publishing.md) by uploading the ZIP to your GitHub Release and submitting the generated release record to Cuprum-Store.

If you only have source code, compile the plugin and test it in the game first. CUR currently accepts plugins that run from `BepInEx/plugins`. Resource-only packs and preloader patchers aren’t supported.
