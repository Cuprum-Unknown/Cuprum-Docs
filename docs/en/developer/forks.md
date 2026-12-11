# Publishing fixes and forks

Suppose Alice released Inventory Fix 1.0.0. It fixes an inventory display problem, but still has a bug. You're Bob, and you want to share your fix with other players.

You could write an additional patch plugin, or modify the original source and release your own build. These approaches mean different things in CUR.

## Should I choose patch or fork?

| Your approach | Category | Relationship to the original |
| --- | --- | --- |
| Write a separate DLL that fixes the original | patch | Usually requires the original |
| Modify the original source and build a replacement | fork | Usually does not need the original |
| Continue development without promising old API compatibility | fork | May not be a compatible replacement |

The category describes the package. CUR does not automatically infer dependencies, conflicts or compatibility from it, nor does it modify DLLs.

## 1. Write a separate patch plugin

Suppose you use Harmony to patch Inventory Fix. Your DLL still requires the original at runtime, so package only your DLL and declare a dependency:

```toml
[package]
id = "cur:bob/inventory-hotfix"
version = "1.0.0"
name = "Inventory Fix Hotfix"
category = "patch"
source = "https://github.com/bob/inventory-hotfix"
license = "MIT"
dependencies = ["cur:alice/inventory-fix@1.0.0"]
```

The installation looks like this:

```text
Inventory Fix Hotfix
    └── requires Inventory Fix 1.0.0
```

When a player installs your patch, Cuprum tries to resolve its dependency too. Do not bundle the original DLL again or declare the original as a conflict: your patch needs to coexist with it.

CUR distributes and deploys plugins; the actual patch logic belongs in your DLL. Ordinary Harmony plugin patches are supported, but BepInEx preloaded patchers are not.

## 2. Release a compatible replacement fork

Alternatively, modify Alice's source and build a fixed Inventory Fix. You want players to choose between the original and your build, while allowing plugins that require original 1.0.0 to work with yours.

```toml
[package]
id = "cur:bob/inventory-fix"
version = "2.0.0"
name = "Inventory Fix Fork"
category = "fork"
fork_of = "cur:alice/inventory-fix"
source = "https://github.com/bob/inventory-fix"
license = "MIT"

[package.relations]
provides = ["cur:alice/inventory-fix@1.0.0"]
conflicts = ["cur:alice/inventory-fix"]
```

Three fields are worth distinguishing:

- `fork_of` records where your project came from. It is not a runtime dependency and does not automatically establish a replacement.
- `provides` declares that your 2.0.0 release can satisfy an exact package dependency on original 1.0.0.
- `conflicts` declares that the actual package IDs cannot be enabled together, regardless of version.

Your package is still Bob's 2.0.0, not an impersonation of Alice's 1.0.0. Both projects can evolve independently.

## 3. What happens when players install packages?

Suppose Charlie makes Inventory Overlay, which requires original Inventory Fix 1.0.0.

```text
Inventory Overlay
    └── depends on cur:alice/inventory-fix@1.0.0

Potential providers:
    Alice / Inventory Fix 1.0.0 (actual package)
    Bob   / Inventory Fix 2.0.0 (declared compatible provider)
```

| Player action or profile state | Cuprum's behaviour |
| --- | --- |
| Explicitly requests Alice's original | Matches only the original |
| Installs Overlay with no selected fork and original available | Can select the original |
| Bob's compatible fork is already enabled | The fork can satisfy Overlay's dependency |
| Original unavailable, fork neither enabled nor explicitly requested | Resolution fails rather than silently installing the fork |
| Requests the original with a conflicting fork enabled | A conflict requires changing the profile selection |

This preserves player choice. Even if several forks claim compatibility, Cuprum will not silently substitute one for the original based solely on its provides declaration.

## 4. What if my fork is no longer compatible?

Suppose Bob rewrites Inventory Fix's API and older plugins no longer work. Keep the fork category, but remove the provides declaration. If the packages cannot coexist, keep conflicts:

```toml
[package.relations]
conflicts = ["cur:alice/inventory-fix"]
```

If testing shows that both can coexist, omit conflicts as well. Never claim untested compatibility just to attract more installations.

::: tip
If a release genuinely supports several exact upstream versions, list each one separately. `provides` does not accept version ranges or wildcards; [dependency version requirements](./dependencies.md) apply only to `dependencies`.
:::

## 5. What if the original isn't on CUR?

Use the upstream public source URL as fork_of:

```toml
fork_of = "https://github.com/alice/inventory-fix"
```

This preserves attribution without creating an upstream CUR identity. Don't invent an upstream package ID or treat the URL itself as a CUR runtime dependency.

## Before publishing

- Choose your own stable package ID; never impersonate upstream.
- Confirm redistribution permission, preserve attribution and describe your changes accurately.
- Test exact dependency versions and runtime APIs before declaring compatibility.
- Declare conflicts using actual package IDs when packages cannot coexist.
- Include only plugins and resources you may redistribute; check the [package layout](./layout.md).
- Follow the [publishing guide](./publishing.md) to generate your entry and submit a PR.

CUR's dependency checks are not BepInEx runtime compatibility checks. Package names and provides do not automatically change plugin GUIDs, assembly names or APIs; developers must handle and test those themselves.
