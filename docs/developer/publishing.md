# 发布你的第一个包

完成 [Manifest](./manifest.md) 和 [ZIP](./layout.md) 后，就可以登记到社区仓库了。CUR 不替你托管 DLL，因此发布过程分为两处：你自己的项目保存 ZIP，Cuprum-Store 保存索引。

## 1. 上传 ZIP

在自己的 GitHub 仓库创建 Release，例如标签 v1.0.0，将 inventory-fix.zip 作为 Release asset 上传（不要使用 GitHub 自动生成的源码 ZIP）。记下实际资产链接和 UTC 发布时间。

## 2. 生成索引条目

在项目旁边克隆 Store：

```sh
git clone https://github.com/Cuprum-Unknown/Cuprum-Store.git ../Cuprum-Store
```

在你的插件项目根目录运行：

```sh
python ../Cuprum-Store/cur/entry.py cuprum.toml inventory-fix.zip \
  https://github.com/alice/inventory-fix/releases/download/v1.0.0/inventory-fix.zip \
  2026-12-08T00:00:00Z
```

把示例 URL 和时间换成实际值。这个命令检查 Manifest、ZIP 并计算 SHA-256，将 JSON 输出到终端；它不会上传文件或修改索引。

::: warning 发布前确认客户端兼容性
旧客户端会拒绝含范围依赖的整个索引。等支持[新版依赖语法](./dependencies.md)的客户端完成铺开，再将使用新语法的条目提交到公共索引。
:::

## 3. 提交 PR

Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store)，在自己的分支中打开 `cur/index.json`，把生成的 JSON 对象追加到 `releases` 数组（不是替换原有记录）。提交修改，并向原仓库发起 PR。

PR 的自动检查会校验记录及新 ZIP。审核通过后，玩家刷新 CUR 就能找到你的包。

## 遇到错误？

| 提示涉及 | 检查什么 |
| --- | --- |
| package identity | ID 是否为小写、版本是否为三段数字 |
| ZIP member | DLL 是否在 BepInEx/plugins 下 |
| embedded manifest | ZIP 内的 TOML 是否与项目一致 |
| hash | GitHub 上的 ZIP 是否与本地计算哈希的文件相同 |

如果希望把检查集成进项目 CI，可参考 Store 的 `cur/templates/prepare-release.yml`；需要补充自己的构建和打包步骤。该模板只准备产物，不自动创建 Release。
