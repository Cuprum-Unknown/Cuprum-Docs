# 当你的插件需要其他插件

假设 Inventory Fix 需要一个名叫 Inventory API 的 CUR 包，且你只验证过它的 1.0.0 版本。在 Manifest 的 `[package]` 中添加：

```toml
dependencies = ["cur:alice/inventory-api@1.0.0"]
```

玩家选择安装 Inventory Fix 时，Cuprum 就可以一并求解并安装所需的包，不必让玩家逐个寻找 DLL。

## 依赖的版本约束

`dependencies` 中的目标必须是合法的 `cur:namespace/name`，或两个保留名称之一：`cuprum`、`cuprum-bridge-protocol`。

- `cur:alice/inventory-api`：接受任意版本。
- `cur:alice/inventory-api@1.0.0`：只接受 `1.0.0`。
- `cur:alice/inventory-api>=1.0.0,<2.0.0`：接受不低于 `1.0.0` 且低于 `2.0.0` 的版本。

比较符为 `=`、`<`、`<=`、`>`、`>=`；逗号连接的条件必须同时满足，整条依赖不能含空白。不支持通配符、`^`、`~` 或 `||`。版本必须是三段数字 `x.y.z`，每段不超过 4294967295，不加前导零或预发布／构建后缀。只测试过单一版本时，保留 `@` 精确约束。

Cuprum 使用 Resolvo 求解：同一个实际包只能选中一个版本，必须满足对它的所有约束；找不到满足全部依赖的组合时阻止操作。安装和档案记录保留实际选中的包版本，不保存范围作为已安装版本。

## 声明 Cuprum 与 Bridge 兼容范围

`cuprum` 取正在运行的 Cuprum 应用发布版本的数字三段；`cuprum-bridge-protocol` 取该客户端编译时支持的 Bridge 协议版本，并表示为 `major.minor.0`。两者是虚拟依赖，不安装包，也不从档案、Store 索引或动作配置读取版本。

Bridge 包可以用以下范围表达兼容性（请按实际验证的应用和协议版本调整）：

```toml
dependencies = [
  "cuprum>=0.1.0,<0.2.0",
  "cuprum-bridge-protocol>=1.0.0,<2.0.0",
]
```

请根据目标客户端实际支持的协议核对范围；协议版本不同于 Bridge DLL 的包版本。通过 CUR 求解不替代 ZIP 布局、DLL 检查或运行时协议兼容性验证。

::: warning 发布兼容性
旧客户端的严格解析器会拒绝含范围依赖的整个索引，不只是该包。在支持新版语法的客户端完成铺开前，不要把新语法条目发布到公共索引；若仍需兼容旧客户端，继续用实际 CUR ID 的 `@` 精确形式。
:::

## 两个插件不能一起使用？

如果两个 Mod 修改同一个机制，且同时启用会出问题，可以声明冲突：

```toml
[package.relations]
conflicts = ["cur:bob/another-inventory-fix"]
```

这里写实际包 ID，不写版本。不要把只是功能相似但能共存的插件列为冲突。

## 我维护的是兼容替代版

`provides` 仍只接受精确的 `cur:namespace/name@版本`，为别名声明一个确定的上游版本，详见 [Fork 与补丁](./forks.md)。它不会让 Cuprum 在用户明确安装原版时偷偷换成你的包。只有已启用且由玩家明确安装，或在本次操作中被明确请求的提供者才可满足别名。

每种依赖、提供和冲突列表最多 64 个不重复条目；不能提供或冲突自己的 ID。
