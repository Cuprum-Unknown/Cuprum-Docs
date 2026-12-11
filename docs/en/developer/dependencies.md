# When your plugin needs another plugin

Suppose Inventory Fix requires a CUR package named Inventory API, and you've tested it with version 1.0.0. Add this inside `[package]`:

```toml
dependencies = ["cur:alice/inventory-api@1.0.0"]
```

When a player installs Inventory Fix, Cuprum can resolve and install the required package too, rather than asking the player to hunt down DLLs.

## Dependency version requirements

A target in `dependencies` must be a valid `cur:namespace/name` or one of the two reserved names: `cuprum` or `cuprum-bridge-protocol`.

- `cur:alice/inventory-api`: any version.
- `cur:alice/inventory-api@1.0.0`: only `1.0.0`.
- `cur:alice/inventory-api>=1.0.0,<2.0.0`: at least `1.0.0` and below `2.0.0`.

The comparison operators are `=`, `<`, `<=`, `>` and `>=`. Commas mean AND, and the entire dependency string must be free of whitespace. Wildcards, `^`, `~` and `||` are unsupported. Versions are three numeric components (`x.y.z`), each at most 4294967295, with no leading zeros, prerelease or build suffixes. Keep an exact `@` requirement if you have only tested one version.

Cuprum uses Resolvo to choose only one version of each actual package and blocks the operation if no combination satisfies all dependencies. Install and profile records keep the actual selected package versions, not range expressions.

## Cuprum and Bridge compatibility

`cuprum` is the numeric release triplet of the running Cuprum app. `cuprum-bridge-protocol` is the Bridge protocol version compiled into that client, expressed as `major.minor.0`. Neither virtual dependency installs a package or takes its version from a profile, the Store index or actions configuration.

A Bridge package can express its compatibility like this. Adjust the bounds to the app and protocol versions you have actually verified:

```toml
dependencies = [
  "cuprum>=0.1.0,<0.2.0",
  "cuprum-bridge-protocol>=1.0.0,<2.0.0",
]
```

Check the range against the protocol the target client actually supports, not the Bridge DLL package version. CUR resolution does not replace ZIP layout and DLL checks or runtime protocol compatibility checks.

::: warning Publishing compatibility
The strict parser in older clients rejects the entire index if an entry contains a range, not just the affected package. Do not publish entries using the new syntax to the public index before clients that support it have rolled out. For old clients, keep using `@` with an actual CUR package ID.
:::

## What if two plugins can't coexist?

If two mods change the same mechanism and enabling both causes problems, declare a conflict:

```toml
[package.relations]
conflicts = ["cur:bob/another-inventory-fix"]
```

Use the actual package ID without a version. Don't mark merely similar but compatible plugins as conflicting.

## Compatible replacements

`provides` still takes only exact `cur:namespace/name@version` strings, declaring a concrete upstream version for each alias. See [Forks and Patches](./forks.md). It never silently replaces the original when a player explicitly requests it. Only enabled, explicitly installed providers or providers explicitly requested in the current operation can satisfy aliases.

Each dependency, provides and conflicts list allows up to 64 distinct entries; a package cannot provide or conflict with itself.
