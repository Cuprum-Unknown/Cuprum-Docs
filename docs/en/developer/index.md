# Bring your mod to CUR

Already written a working BepInEx plugin for Casualties: Unknown? You're only a few steps away from making it available through CUR. You don't need to rewrite your plugin or create a custom installer.

CUR (Cuprum User Repo) is a community package repository. You keep your code and release ZIPs in your own GitHub repository; Cuprum-Store records package metadata, while Cuprum downloads and installs the package into the player's chosen mod profile.

## Your first release

Let's imagine you're Alice, and you've written a little plugin called Inventory Fix. The names, URLs and timestamps throughout this guide are examples; replace them with your own.

You'll need a working BepInEx plugin, a public GitHub repository, permission to redistribute the plugin, and Python 3.11 or newer.

### 1. Give your plugin an identity

Create `cuprum.toml` in your project's root:

```toml
[package]
id = "cur:alice/inventory-fix"
version = "1.0.0"
name = "Inventory Fix"
category = "patch"
source = "https://github.com/alice/inventory-fix"
license = "MIT"
```

This file tells Cuprum what the plugin is, where it comes from and which version it represents. It does not change how your plugin runs. Choose your ID carefully: keep it even if the display name or maintainer changes.

### 2. Package it

Build your DLL as usual, then create a ZIP with this layout:

```text
inventory-fix.zip
├── LICENSE
├── cuprum.toml
└── BepInEx/
    └── plugins/
        └── InventoryFix/
            └── InventoryFix.dll
```

Don't wrap everything in an extra project directory. See [Package Layout](./layout.md).

### 3. Upload and register

Create a Release in your own GitHub repository and upload the ZIP. Use the Store's Python tool to generate an index entry. It checks the archive layout and calculates the SHA-256 digest.

Follow the commands and PR walkthrough in [Publishing](./publishing.md).

### 4. Wait for review

Once the PR is reviewed and merged into the community index, players can find the package by refreshing CUR. For updates, publish a new version and add another entry.

## Where to go next

- [Manifest Reference](./manifest.md): what does each field mean?
- [Package Layout](./layout.md): where do DLLs, resources and licenses go?
- [Dependencies and Conflicts](./dependencies.md): what if my plugin needs another plugin?
- [Forks and Patches](./forks.md): how do I distribute a fixed version of another mod?
- [Repository Policies](./policies.md): how do updates and withdrawals work?
- [Agent Skill](./skill.md): can an AI assistant help with the process?

::: info Current scope
CUR v1 distributes prebuilt plugins. Version ranges, Lua CLI, Developer Mode, development package storage, preloaded patchers, default configuration merging (including .pacnew), and local manifest-based installation are not supported yet.
:::
