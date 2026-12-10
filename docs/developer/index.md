# 把你的 Mod 带到 CUR

如果你已经做了一个能在 Casualties: Unknown 里运行的 BepInEx 插件，那么你离发布到 CUR 其实只差几步。不需要重写插件，也不需要为 Cuprum 专门写一套安装程序。

CUR（Cuprum User Repo）是一个社区软件包仓库：你仍然在自己的 GitHub 仓库维护代码和发布 ZIP，Cuprum-Store 只收藏包的信息，Cuprum 则负责把它下载、安装到玩家选择的模组档案中。

## 第一次发布

我们假设你叫 Alice，写了一个修复背包问题的小插件 Inventory Fix。以下所有名字、地址和时间都是示例，请替换成自己的实际信息。

你需要：

- 一个已经能正常运行的 BepInEx 插件。
- 一个公开 GitHub 仓库，以及允许分发插件的许可证。
- Python 3.11 或更新版本。

### 1. 给插件一张身份证

在项目根目录建立 `cuprum.toml`：

```toml
[package]
id = "cur:alice/inventory-fix"
version = "1.0.0"
name = "Inventory Fix"
category = "patch"
source = "https://github.com/alice/inventory-fix"
license = "MIT"
```

这个文件告诉 Cuprum 你的插件叫什么、来自哪里、是哪个版本。它不会改变插件运行方式。尤其要选好 `id`：以后即使插件改名或换维护者，也应尽量保留这个 ID。

### 2. 打包

用原来的方式编译 DLL，然后按以下结构制作 ZIP：

```text
inventory-fix.zip
├── LICENSE
├── cuprum.toml
└── BepInEx/
    └── plugins/
        └── InventoryFix/
            └── InventoryFix.dll
```

不要在 ZIP 外面再套一层项目文件夹。具体要求见 [包布局](./layout.md)。

### 3. 上传 ZIP 并登记

在你自己的 GitHub 仓库创建 Release，上传刚才的 ZIP。然后使用 Store 的 Python 工具生成索引条目。它会检查文件结构并计算 SHA-256。

完整命令和提交 PR 的步骤见 [发布指南](./publishing.md)。

### 4. 等待审核

PR 通过审核并合入社区索引后，用户刷新 CUR 即可找到你的包。以后更新插件时，发布新版本并添加新的索引条目即可。

## 我想进一步了解……

- [Manifest 参考](./manifest.md)：每个字段究竟是什么意思？
- [包布局](./layout.md)：资源、DLL 和许可证放哪里？
- [依赖与冲突](./dependencies.md)：我的插件需要另一个插件怎么办？
- [Fork 与补丁](./forks.md)：如何发布其他 Mod 的修复版？
- [仓库规则](./policies.md)：如何更新、撤销和维护已发布的包？
- [Agent Skill](./skill.md)：如何让 AI 助手帮我完成这些工作？

::: info 目前的范围
CUR v1 面向已经编译好的插件包。版本范围、Lua CLI、Developer Mode、开发包存储、预加载 patchers、默认配置合并（含 .pacnew）和通过本地 Manifest 安装都尚未支持。
:::
