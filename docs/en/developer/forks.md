# Three complete package examples

Choose one example and save it as `cuprum.toml` in your project root. The authors, packages, versions and URLs are fictional. Replace them with your details and the license that applies to your work.

## Mod · Publish a feature you wrote {#mod}

Alice wrote a plugin that lets players search for items by name. It runs on its own, so the only plugin she needs to ship is `BagSearch.dll`.

```toml
[package]
id = "cur:alice/bag-search"
version = "1.0.0"
name = "Bag Search"
category = "mod"
source = "https://github.com/alice/bag-search"
license = "MIT"
description = "Type an item name at the top of your inventory to filter the list."
```

If your plugin needs a shared library, [add a dependency](./dependencies.md). Otherwise, you can go straight to [building the ZIP](./layout.md).

## Patch · Ship a separate fix {#patch}

Bob found that Bag Search 1.0.0 doesn’t accept Chinese input. His fix is a separate plugin that runs alongside the original. He ships only `BagSearchInputFix.dll` and lists the original in `dependencies`.

```toml
[package]
id = "cur:bob/bag-search-input-fix"
version = "1.0.0"
name = "Bag Search Input Fix"
category = "patch"
source = "https://github.com/bob/bag-search-input-fix"
license = "MIT"
description = "Fixes Chinese input in the search box. Enable alongside Bag Search 1.0.0."
dependencies = ["cur:alice/bag-search@1.0.0"]
```

Bob has tested only version 1.0.0, so he names that exact version. Leave the original DLL out of the ZIP and keep the original off the conflict list.

If the original is available only on another platform, give its name, download link and tested version in the description. Tell players to install it first. CUR dependencies can’t be download URLs, so Cuprum can’t install this external dependency for them.

## Fork · Maintain your own edition {#fork}

Carol has permission to redistribute Alice’s code. She fixes Chinese input in the original project and adds a search by pinyin. Players only need Carol’s full edition. She chooses a separate package ID, credits Alice and explains her changes.

```toml
[package]
id = "cur:carol/bag-search-plus"
version = "2.0.0"
name = "Bag Search Plus"
category = "fork"
fork_of = "cur:alice/bag-search"
source = "https://github.com/carol/bag-search-plus"
license = "MIT"
description = "Based on Bag Search by Alice. Fixes Chinese input and adds pinyin search. Disable the original first."

[package.relations]
conflicts = ["cur:alice/bag-search"]
```

`source` points to Carol’s project and `fork_of` identifies the original. If the original has no CUR package, set `fork_of` to its HTTPS source URL, such as `"https://github.com/alice/bag-search"`. Remove any relations that refer to a nonexistent package ID.

### Can my Fork replace the original? {#compatibility}

Answer two separate questions.

1. **Can both editions run together?** In this example, the search boxes interfere with each other, so Carol declares a conflict. If yours can coexist, omit `conflicts`.
2. **Do other mods that require the original work with your edition?** Leave out `provides` until you’ve tested this. Your edition starting successfully is only the first check.

Suppose Carol tests mods that require the original 1.0.0 and confirms her edition meets their requirements. She can now replace the relations section above with the following.

```toml
[package.relations]
conflicts = ["cur:alice/bag-search"]
provides = ["cur:alice/bag-search@1.0.0"]
```

The two version numbers serve different purposes. Players install Carol’s **2.0.0**, which can satisfy a dependency on Alice’s **1.0.0**. When players explicitly choose the original, Cuprum will install it or report a conflict. It won’t silently substitute the Fork.

Next, [check the package details](./manifest.md) or [build your ZIP](./layout.md).
