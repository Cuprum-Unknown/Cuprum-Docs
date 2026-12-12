# Build the release ZIP

Include the compiled plugin and the resources it needs to run. When you open the ZIP, you should see the `BepInEx` folder at the top level.

## Pick the files for your package

Each row represents a separate ZIP and shows just the plugin file.

| Package | Path inside the ZIP |
| --- | --- |
| Mod · Bag Search | `BepInEx/plugins/BagSearch/BagSearch.dll` |
| Patch · Chinese input fix | `BepInEx/plugins/BagSearchInputFix/BagSearchInputFix.dll` |
| Fork · Bag Search Plus | `BepInEx/plugins/BagSearchPlus/BagSearchPlus.dll` |

A Patch ships its own DLL. A Fork should include everything its edition needs to run. Put textures, translations and other resources next to the plugin, for example at `BepInEx/plugins/BagSearch/lang/zh-CN.json`.

The ZIP root can also contain `README.md`, `LICENSE`, `LICENSE.txt` and `cuprum.toml`. Include the credits and license files required by the license. You’ll need your project’s `cuprum.toml` for submission. Including it in the ZIP is optional. If you do, its contents must match the one you submit.

## Check before uploading

- The archive opens directly to `BepInEx/plugins/` with at least one DLL inside. There’s no outer project folder.
- Leave out game files, personal settings, saves, secrets and anything you lack permission to distribute.
- Leave out `BepInEx/config` and `BepInEx/patchers`. Harmony patches that run as regular plugins are supported. Preloader patchers aren’t.
- Make sure filenames are unique even when ignoring case. Avoid symbolic links, absolute paths and `..`.
- Test the ZIP on a clean copy of the game with only the listed prerequisites. Check that the plugin loads, its resources appear and the installation instructions cover every step.

The ZIP can be up to 1 GiB, with up to 2 GiB extracted, 512 MiB per file and 4096 files and directories combined.

Once the ZIP is ready, [upload it and submit your package](./publishing.md).
