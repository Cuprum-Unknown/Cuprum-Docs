# Package your plugin

If you normally tell players to copy a DLL into `BepInEx/plugins`, the CUR ZIP layout should look familiar. Think of it as a plugin distribution, not a backup of the entire game.

```text
inventory-fix.zip
├── LICENSE
├── cuprum.toml
└── BepInEx/
    └── plugins/
        └── InventoryFix/
            └── InventoryFix.dll
```

The embedded manifest is optional; if included, it must match the project manifest. Textures, translations and other plugin resources can live alongside the DLL.

## Leave these out

- The entire game, original game DLLs, or files you aren't allowed to redistribute.
- Local settings, secrets and private debug data.
- Default files under `BepInEx/config` and preloaded patchers under `BepInEx/patchers`: CUR v1 does not deploy these yet.

The archive root may contain README.md, LICENSE or LICENSE.txt. Symlinks, traversal paths and duplicate names (including case collisions) are not allowed.

Most plugins won't need to worry about the limits: 1 GiB compressed, 2 GiB expanded, 512 MiB per file and 4096 archive members.

Run the [publishing tool](./publishing.md) to check the archive before distributing it. CuprumBridge's legacy layout is reserved for that package.
