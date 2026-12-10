# 打包你的插件

如果你平时会让玩家把 DLL 放进 `BepInEx/plugins`，CUR 的 ZIP 结构应该很熟悉。把 ZIP 当成一个插件分发包，而不是整个游戏目录的备份。

```text
inventory-fix.zip
├── LICENSE
├── cuprum.toml
└── BepInEx/
    └── plugins/
        └── InventoryFix/
            └── InventoryFix.dll
```

其中 Manifest 可以省略；如果放进去，必须与项目 Manifest 一致。如果插件需要纹理、语言文件等资源，也可放在插件目录下。

## 不要打包这些东西

- 整个游戏目录、游戏原版 DLL 或无权分发的文件。
- 你的本地配置、密钥、调试用私有数据。
- `BepInEx/config` 下的默认配置和 `BepInEx/patchers` 下的预加载补丁：CUR v1 尚不支持这两种部署方式。

根目录可附带 README.md、LICENSE 或 LICENSE.txt。不允许符号链接、路径穿越和重复文件名（包括大小写冲突）。

通常你不需要关心上限，不过特别大的资源包应注意：ZIP 最大 1 GiB，解包总量 2 GiB，单文件 512 MiB，最多 4096 个成员。

打包后运行 [发布工具](./publishing.md)，它会检查结构，避免让玩家拿到无法安装的 ZIP。CuprumBridge 的旧版特殊布局仅适用于该包。
