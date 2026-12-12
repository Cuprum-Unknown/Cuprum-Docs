# 三种包的完整示例

选下面一份，保存为项目根目录的 `cuprum.toml`。示例中的作者、包名、版本和地址都是虚构的。请换成自己的信息，并填写实际许可证。

## Mod · 发布自己的功能 {#mod}

Alice 写了一个让玩家按名称查找物品的插件。它能独立运行，ZIP 里只需要放她自己的 `BagSearch.dll`。

```toml
[package]
id = "cur:alice/bag-search"
version = "1.0.0"
name = "Bag Search"
category = "mod"
source = "https://github.com/alice/bag-search"
license = "MIT"
description = "在背包顶部输入物品名称，快速筛选物品。"
```

如果你的插件还需要公共库，给它[添加依赖](./dependencies.md)。如果没有其他要求，可以直接[打包](./layout.md)。

## Patch · 给原版加一个修复插件 {#patch}

Bob 发现 Bag Search 1.0.0 无法输入中文。他另写了一个插件，必须和原版一起启用。Bob 只分发 `BagSearchInputFix.dll`，通过 `dependencies` 告诉 Cuprum 玩家还需要原版。

```toml
[package]
id = "cur:bob/bag-search-input-fix"
version = "1.0.0"
name = "Bag Search Input Fix"
category = "patch"
source = "https://github.com/bob/bag-search-input-fix"
license = "MIT"
description = "修复搜索框无法输入中文的问题。请与 Bag Search 1.0.0 一起启用。"
dependencies = ["cur:alice/bag-search@1.0.0"]
```

Bob 只测试过原版 1.0.0，所以写明这个版本。不要把原版 DLL 再装进补丁 ZIP，也不要把原版列为冲突。

如果原版只在其他平台发布，请在介绍中写清原版名称、下载地址和测试过的版本，提醒玩家先安装。下载链接不能写进 `dependencies`，Cuprum 也无法替玩家自动安装这个外部依赖。

## Fork · 维护自己的派生版 {#fork}

Carol 获得了再分发许可，直接在 Alice 的代码里修好中文输入，还加了拼音搜索。玩家安装 Carol 的完整版本即可。她给项目取了独立的包 ID，保留上游署名，并说明改了什么。

```toml
[package]
id = "cur:carol/bag-search-plus"
version = "2.0.0"
name = "Bag Search Plus"
category = "fork"
fork_of = "cur:alice/bag-search"
source = "https://github.com/carol/bag-search-plus"
license = "MIT"
description = "基于 Alice 的 Bag Search，修复中文输入并增加拼音搜索。请先停用原版。"

[package.relations]
conflicts = ["cur:alice/bag-search"]
```

`source` 指向 Carol 的项目，`fork_of` 指向原版。原版没有 CUR 包时，把 `fork_of` 换成上游的 HTTPS 源码地址，例如 `"https://github.com/alice/bag-search"`，并删去引用不存在的包 ID 的关系声明。

### 我的 Fork 能替代原版吗？ {#compatibility}

分两步判断。

1. **能与原版同时启用吗？** 上例中两个搜索框会互相干扰，所以写了 `conflicts`。如果能共存，删去这一行。
2. **依赖原版的其他模组，用你的版本也能正常工作吗？** 如果还没验证，先不写 `provides`。能自己运行并不足以证明兼容。

假设 Carol 又测试了几个需要原版 1.0.0 的模组，确认自己的版本可以满足它们对原版的要求。此时把上例末尾的关系段换成下面这段。

```toml
[package.relations]
conflicts = ["cur:alice/bag-search"]
provides = ["cur:alice/bag-search@1.0.0"]
```

两个版本号各有用途。玩家安装的是 Carol 的 **2.0.0**，它可以满足其他模组对 Alice 的 **1.0.0** 的要求。玩家明确选择原版时，Cuprum 仍会安装原版或提示冲突，不会自行换成 Fork。

下一步可以[核对包信息](./manifest.md)，或直接[制作 ZIP](./layout.md)。
