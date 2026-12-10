# 当你的插件需要其他插件

假设 Inventory Fix 需要一个名叫 Inventory API 的 CUR 包，且你只验证过它的 1.0.0 版本。在 Manifest 的 `[package]` 中添加：

```toml
dependencies = ["cur:alice/inventory-api@1.0.0"]
```

玩家选择安装 Inventory Fix 时，Cuprum 就可以一并求解并安装所需的包，不必让玩家逐个寻找 DLL。

目前只能写精确版本，不能写 >=1.0.0、通配符或版本范围。升级依赖时，请测试新组合并发布自己的新版本。

## 两个插件不能一起使用？

如果两个 Mod 修改同一个机制，且同时启用会出问题，可以声明冲突：

```toml
[package.relations]
conflicts = ["cur:bob/another-inventory-fix"]
```

这里写实际包 ID，不写版本。不要把只是功能相似但能共存的插件列为冲突。

## 我维护的是兼容替代版

`provides` 用于声明你的包能满足另一包的某个精确版本依赖，详见 [Fork 与补丁](./forks.md)。它不会让 Cuprum 在用户明确安装原版时偷偷换成你的包。只有已启用或明确请求的提供者才可满足别名。

每种依赖、提供和冲突列表最多 64 个不重复条目；不能提供或冲突自己的 ID。
