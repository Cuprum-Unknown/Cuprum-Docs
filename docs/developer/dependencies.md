# 依赖与兼容性

选好包类型后，在 `[relations]` 表中向 Cuprum 声明依赖、冲突、替代与兼容关系。**填了 `patch` 不会自动安装原版，填了 `fork` 也不会自动替换原版。**

| 你希望表达的意思 | `[relations]` 字段 | 格式 |
| --- | --- | --- |
| 必需的前置包或宿主版本 | `depends` | 依赖要求字符串列表（`metapack` 必填非空） |
| 可选增强包（任务中心由玩家勾选） | `optdepends` | `{ requirement, reason }` 列表 |
| 两者同时启用会出问题 | `conflicts` | CUR 或 Thunderstore ID（支持版本范围） |
| 能满足其他插件对原版的要求 | `provides` | 精确 `cur:...@<版本>` 列表 |
| 安装本包时经确认替换旧包或跨源包 | `replaces` | 无版本号的 CUR ID 或 `thunderstore:<Owner>-<Name>` |

## 需要哪个版本？

根据实际测试结果，选择对应写法：

| 测试结果 | 依赖写法 |
| --- | --- |
| 只确认过 1.0.0（匹配 1.0.0 及其任意 `revision`） | `cur:alice/bag-search@1.0.0` |
| 精确要求 1.0.0 的第 2 次打包修订（仅 CUR） | `cur:alice/bag-search@1.0.0-2` |
| 支持从 1.2.0 开始的 1.x 版本 | `cur:alice/bag-search>=1.2.0,<2.0.0` |
| 没有版本要求 | `cur:alice/bag-search` |
| 依赖 Thunderstore 上的包（跨源联合求解） | `thunderstore:BepInEx-BepInExPack>=5.4.21` |
| 依赖第三方 CUR 仓库中的包 | `cur:friends/alice/hud>=1.2.0` |

```toml
[relations]
depends = [
  "bepinex>=5.4.21,<6.0.0",
  "cur:alice/bag-search@1.4.0",
  "thunderstore:BepInEx-BepInExPack>=5.4.21",
]

[[relations.optdepends]]
requirement = "cur:alice/pinyin-helper>=1.0.0,<2.0.0"
reason = "提供中文拼音检索支持。"
```

范围可用 `=`、`<`、`<=`、`>`、`>=`，逗号表示同时满足。每个上游版本都要写全三段数字。单条依赖里不要加空格，不要混用 `@` 和比较符，也不能使用 `*`、`^`、`~` 或 `||`。

版本按 `(major, minor, patch, revision)` 排序，因此 `1.4.0-2 > 1.4.0`。上游版本范围和 `@1.4.0` 会匹配 `1.4.0` 的所有打包修订；若确实需要锁定特定修订，才写 `@1.4.0-2`。

## 如何声明冲突和替代关系？

只有确认两个模组同时启用会出问题时才写 `conflicts`，支持带版本范围的 CUR 或 Thunderstore 规则（例如 `cur:bob/legacy-filter<2.0.0`、`thunderstore:Old-Hud`）。功能相似但能共存的模组不用列在这里。

`provides` 必须写原版的**确切版本**（如 `cur:alice/bag-search@1.4.0`），不接受版本范围。只有玩家已明确安装并启用了你的版本，或这次明确选择了它，Cuprum 才会用它满足其他模组的要求。非官方包不能声明提供 `cur:cuprum/cuprumbridge`。参见 [Fork 兼容性示例](./forks.md#compatibility)。

`replaces` 接受无版本号的 CUR ID 或 `thunderstore:<Owner>-<Name>`。当玩家显式安装你的包时，Cuprum 会在任务中心明确展示将被替换的旧包，经用户确认后执行替换，绝不会静默替换。

每个列表最多 64 项，不要重复。不要把自己的 ID 写进 `conflicts`、`provides` 或 `replaces`。

## 需要特定版本的 BepInEx、Cuprum 或 Bridge 协议时

可在 `depends` 中检查玩家当前的 Mono BepInEx 版本、Cuprum 版本或 Bridge 协议版本：

```toml
depends = [
  "bepinex>=5.4.21,<6.0.0",
  "cuprum>=0.2.0,<0.3.0",
  "cuprum-bridge-protocol>=1.0.0,<2.0.0",
]
```

这些虚拟能力只检查当前环境是否兼容，不会自动安装 BepInEx 或 Bridge。协议 1.0 写成 `1.0.0`，不要把 Bridge 插件版本号填到协议要求里，也不要把它们写进 `conflicts`。
