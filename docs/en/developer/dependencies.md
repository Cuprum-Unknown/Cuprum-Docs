# When your plugin needs another plugin

Suppose Inventory Fix requires a CUR package named Inventory API, and you've tested it with version 1.0.0. Add this inside `[package]`:

```toml
dependencies = ["cur:alice/inventory-api@1.0.0"]
```

When a player installs Inventory Fix, Cuprum can resolve and install the required package too, rather than asking the player to hunt down DLLs.

Only exact versions are supported today, not >=1.0.0, wildcards or version ranges. Test new combinations before releasing an updated dependency declaration.

## What if two plugins can't coexist?

If two mods change the same mechanism and enabling both causes problems, declare a conflict:

```toml
[package.relations]
conflicts = ["cur:bob/another-inventory-fix"]
```

Use the actual package ID without a version. Don't mark merely similar but compatible plugins as conflicting.

## Compatible replacements

`provides` declares that your package can satisfy an exact dependency on another package. See [Forks and Patches](./forks.md). It never silently replaces the original when a player explicitly requests it. Only enabled or explicitly requested providers can satisfy aliases.

Each dependency, provides and conflicts list allows up to 64 distinct entries; a package cannot provide or conflict with itself.
