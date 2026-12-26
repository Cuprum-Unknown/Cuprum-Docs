# Dependencies and compatibility

Once you’ve chosen a package kind, declare dependencies, conflicts, replacements and aliases under `[relations]`. **Choosing `patch` doesn’t install the original automatically. Choosing `fork` doesn’t replace it automatically either.**

| What you mean | `[relations]` field | Format |
| --- | --- | --- |
| Required package or host capability | `depends` | List of requirement strings (required non-empty for `metapack`) |
| Optional add-on (user checkboxes in Task Center) | `optdepends` | List of `{ requirement, reason }` |
| Enabling both causes problems | `conflicts` | CUR or Thunderstore requirement (version ranges supported) |
| Satisfies other mods’ requirements for the original | `provides` | Exact `cur:...@<version>` entries |
| Prompts to replace an older or cross-source package | `replaces` | Bare CUR ID or `thunderstore:<Owner>-<Name>` |

## Which versions do you support?

Choose the form that matches what you tested:

| What you know | Dependency |
| --- | --- |
| Verified 1.0.0 (matches 1.0.0 and any packaging `revision`) | `cur:alice/bag-search@1.0.0` |
| Require packaging revision 2 specifically (CUR only) | `cur:alice/bag-search@1.0.0-2` |
| Support 1.x releases starting with 1.2.0 | `cur:alice/bag-search>=1.2.0,<2.0.0` |
| Any version will work | `cur:alice/bag-search` |
| Depend on a Thunderstore package (cross-source solving) | `thunderstore:BepInEx-BepInExPack>=5.4.21` |
| Depend on a package in a third-party CUR repository | `cur:friends/alice/hud>=1.2.0` |

```toml
[relations]
depends = [
  "bepinex>=5.4.21,<6.0.0",
  "cur:alice/bag-search@1.4.0",
  "thunderstore:BepInEx-BepInExPack>=5.4.21",
]

[[relations.optdepends]]
requirement = "cur:alice/pinyin-helper>=1.0.0,<2.0.0"
reason = "Adds Chinese pinyin search support."
```

Use `=`, `<`, `<=`, `>` or `>=` for comparisons. A comma means all clauses must hold. Write all three numbers in each upstream version, leave spaces out, and don’t mix `@` with comparisons. Wildcards, `^`, `~` and `||` aren’t supported.

Versions compare by `(major, minor, patch, revision)`, so `1.4.0-2 > 1.4.0`. Upstream ranges and `@1.4.0` match all packaging revisions of `1.4.0`; pin `@1.4.0-2` only if a specific packaging revision is required.

## Can the mods coexist? Can one replace the other?

Only declare `conflicts` if enabling both mods causes problems. Both bare IDs and version-ranged CUR / Thunderstore rules are supported (for example `cur:bob/legacy-filter<2.0.0` or `thunderstore:Old-Hud`). Similar features alone are not a reason to declare a conflict.

For `provides`, name an **exact version** of the original (`cur:alice/bag-search@1.4.0`); ranges aren’t accepted. Cuprum uses your edition to satisfy another mod’s dependency only if the player explicitly installed and enabled it, or explicitly selects it now. Non-official packages cannot provide `cur:cuprum/cuprumbridge`. See the [Fork compatibility example](./forks.md#compatibility).

`replaces` accepts bare CUR IDs or `thunderstore:<Owner>-<Name>`. When the player explicitly installs your package, Cuprum highlights the packages to be replaced in the Task Center and performs the replacement only after user confirmation.

Each list accepts up to 64 distinct entries. Leave your own ID out of `conflicts`, `provides` and `replaces`.

## Requiring a BepInEx, Cuprum or Bridge protocol version

Declare compatibility with the player’s Mono BepInEx version, Cuprum version or Bridge protocol version in `depends`:

```toml
depends = [
  "bepinex>=5.4.21,<6.0.0",
  "cuprum>=0.2.0,<0.3.0",
  "cuprum-bridge-protocol>=1.0.0,<2.0.0",
]
```

These virtual capabilities only check compatibility with the player’s environment; they don’t install BepInEx or Bridge. Write protocol 1.0 as `1.0.0`, keep the Bridge plugin’s release version separate, and don’t put virtual capabilities in `conflicts`.
