# 发布修复版或 Fork

假设 Alice 发布了 Inventory Fix 1.0.0，它能修复背包显示问题，但还有一个 bug。你是 Bob，想修好这个问题并将成果分享给其他玩家。

你可以编写一个额外的补丁插件，也可以修改原项目源码后发布自己的版本。这两种做法在 CUR 中有不同的含义。

## 我应该选择 patch 还是 fork？

| 你的做法 | 包类型 | 与原版的关系 |
| --- | --- | --- |
| 编写独立 DLL，修正原版的行为 | patch | 通常需要原版 |
| 修改原版源码，编译自己的替代版 | fork | 通常不需要原版 |
| 基于原版继续开发，但不承诺兼容旧接口 | fork | 不一定能够替代原版 |

包类型只是对包性质的说明。CUR 不会因为你填写了 patch 或 fork 就自动推断依赖、冲突、兼容性或修改任何 DLL。

## 1. 编写独立的修复插件

假如你使用 Harmony 给 Inventory Fix 打补丁。你的 DLL 仍然需要原版才能运行，因此只打包自己的 DLL，并声明对原版的依赖：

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

安装结果类似这样：

```text
Inventory Fix Hotfix
    └── 需要 Inventory Fix 1.0.0
```

当玩家安装你的补丁时，Cuprum 会尝试一起解决原版依赖。不要把原版 DLL 再放进自己的 ZIP，也不要把原版列为冲突，因为这个补丁需要与原版共存。

CUR 只负责分发和部署插件；真正的补丁逻辑仍由你的 DLL 实现。当前支持普通插件形式的 Harmony 补丁，不支持 BepInEx 的预加载 patchers。

## 2. 发布可以替代原版的 Fork

另一种办法是修改 Alice 的源码，编译出修复后的 Inventory Fix。你希望玩家可以二选一，而且依赖原版 1.0.0 的其他插件也能在你的版本上运行。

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

这里有三个容易混淆的字段：

- `fork_of` 说明你的项目从哪里派生。它不是运行时依赖，也不自动建立替代关系。
- `provides` 声明你的 2.0.0 版本能够满足对原版 1.0.0 的精确包依赖。
- `conflicts` 声明两个实际包不能同时启用，不限于某一个版本。

注意这不是把自己的版本伪装成 1.0.0：你的包依然是 Bob 的 2.0.0，两个项目可以独立演进。

## 3. 玩家安装时会发生什么？

再假设 Charlie 开发了一个插件 Inventory Overlay，需要原版 Inventory Fix 1.0.0。

```text
Inventory Overlay
    └── 依赖 cur:alice/inventory-fix@1.0.0

可用提供者：
    Alice / Inventory Fix 1.0.0（真实包）
    Bob   / Inventory Fix 2.0.0（声明兼容提供）
```

| 玩家当前的操作或档案状态 | Cuprum 的处理 |
| --- | --- |
| 明确请求安装 Alice 的原版 | 只匹配原版，不自动选择 Bob 的 Fork |
| 安装 Overlay，档案中没有选定 Fork，原版可用 | 可以正常选择原版满足依赖 |
| 档案中已启用 Bob 的兼容 Fork | Fork 可以满足 Overlay 的依赖 |
| 原版不可用，Fork 未启用且未被明确请求 | 不会偷偷安装 Fork 来代替原版；依赖求解会失败 |
| 已启用声明冲突的 Fork，又请求安装原版 | 产生冲突，需要调整档案选择 |

这样设计，是为了让玩家拥有选择权。即使仓库中出现多个声称兼容的 Fork，Cuprum 也不会仅凭提供声明擅自选一个替换原版。

## 4. 如果 Fork 已经不兼容原版呢？

假如 Bob 重写了 Inventory Fix 的接口，旧插件无法继续运行。此时仍然可以用 fork 类型，但应移除 provides 声明。如果两者也不能共存，则保留 conflicts。

```toml
[package.relations]
conflicts = ["cur:alice/inventory-fix"]
```

如果经过测试可以共存，冲突也可以不声明。不要为了增加安装量而声明未经验证的兼容性。

::: tip
如果某一版本确实兼容原版的多个精确版本，可以分别填写这些版本。`provides` 不接受版本范围或通配符；[依赖的版本约束](./dependencies.md)只用于 `dependencies`。
:::

## 5. 原版没有发布到 CUR 怎么办？

使用上游公开源码地址作为 fork_of：

```toml
fork_of = "https://github.com/alice/inventory-fix"
```

这能够保留项目来源，但不会自动创建上游的 CUR 包 ID。不要编造一个不存在的上游包身份，也不要认为该 URL 本身能够成为 CUR 的运行时依赖。

## 发布前检查

- 选择自己的稳定包 ID，不冒用上游身份。
- 确认许可证允许再分发，保留署名，并如实说明修改内容。
- 测试实际依赖的版本和运行接口；需要兼容声明时，使用精确版本。
- 如果无法共存，明确声明真实包 ID 的 conflicts。
- 仅打包自己有权分发的插件和资源，按 [包布局](./layout.md) 检查 ZIP。
- 按 [发布指南](./publishing.md) 生成条目并提交 PR。

CUR 的依赖检查不等于 BepInEx 的运行时兼容性验证。包名和 provides 不会自动修改插件 GUID、程序集名称或 API；这些仍然需要开发者自行处理和测试。
