# Dependencies and compatibility

Once you’ve chosen a category, tell Cuprum which mods players need. **Choosing `patch` doesn’t install the original automatically. Choosing `fork` doesn’t replace it automatically either.**

| What you mean | Field | Section |
| --- | --- | --- |
| My plugin requires this package | `dependencies` | `[package]` |
| Enabling both causes problems | `conflicts` | `[package.relations]` |
| My edition satisfies other plugins’ requirements for the original | `provides` | `[package.relations]` |

## Which versions do you support?

Suppose you’re writing the [Chinese input patch](./forks.md#patch). Choose one of these forms based on what you’ve tested.

| What you know | Dependency |
| --- | --- |
| You’ve only verified 1.0.0 | `cur:alice/bag-search@1.0.0` |
| You support 1.x releases starting with 1.2.0 | `cur:alice/bag-search>=1.2.0,<2.0.0` |
| Any version will work | `cur:alice/bag-search` |

If you also need a library, include both requirements in one list. Players can enable the mods together only when all requirements are met.

```toml
dependencies = [
  "cur:alice/bag-search@1.0.0",
  "cur:alice/text-tools>=1.2.0,<2.0.0",
]
```

Use `=`, `<`, `<=`, `>` or `>=` for comparisons. A comma means both conditions must hold. Write all three numbers in each version. Leave spaces out of each dependency string. Don’t combine `@` with comparisons. Wildcards, `^`, `~` and `||` aren’t supported.

## Can the mods coexist? Can one replace the other?

Only declare `conflicts` if you’ve confirmed that enabling both mods causes problems. Use the other package’s CUR ID without a version. Similar features alone are no reason to declare a conflict.

For `provides`, name an **exact version** of the original. List multiple tested versions separately. Ranges aren’t accepted here. Cuprum considers your edition for other mods’ dependencies only if the player explicitly installed it and has it enabled, or explicitly selects it now. See the [Fork compatibility example](./forks.md#compatibility).

Each list accepts up to 64 distinct entries. Leave your own ID out of `conflicts` and `provides`.

## Requiring a Cuprum or Bridge protocol version

Most authors can skip this section. If needed, you can specify the Cuprum versions or Bridge protocol versions that your plugin supports. The numbers below are examples.

```toml
dependencies = [
  "cuprum>=0.1.0,<0.2.0",
  "cuprum-bridge-protocol>=1.0.0,<2.0.0",
]
```

These requirements only check compatibility with the player’s Cuprum installation. They won’t install Bridge. Write protocol 1.0 as `1.0.0`. Keep the Bridge plugin’s release number separate from the protocol version.
