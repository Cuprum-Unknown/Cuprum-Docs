# 发布到 CUR

一份发布需要两个文件。**玩家下载的 ZIP 放在你自己的 GitHub Release，提交到 Cuprum-Store 的是一个 JSON 发布记录。**

开始前准备好 [cuprum.toml](./manifest.md)、[插件 ZIP](./layout.md) 和 Python 3.11 或更高版本，读一下[投稿规则](./policies.md)。下文以 Alice 发布 Bag Search 1.0.0 为例，三种包的流程相同。

## 1. 上传插件

在自己的 GitHub 项目里创建公开 Release，上传 `bag-search.zip` 并发布。请使用自己打包的附件，GitHub 自动生成的源码压缩包通常没有编译好的插件。

复制 ZIP 附件的下载链接，并记下 Release 的实际发布时间。时间换算成 UTC，精确到秒，例如 `2026-12-08T00:00:00Z`。

## 2. 生成发布记录

在 GitHub 上 Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store)。这里 Fork 仓库只是为了投稿，发布任何类型的包都可以这样做。

从你的模组项目根目录执行下面的命令，把 `YOUR-GITHUB-NAME` 改成你的 GitHub 用户名。如果旁边已有自己的 Cuprum-Store 副本，先同步最新内容，跳过克隆。

```sh
git clone https://github.com/YOUR-GITHUB-NAME/Cuprum-Store.git ../Cuprum-Store
```

仍在模组项目根目录，把下面的 ZIP 文件名、附件直链和发布时间换成实际值。请使用刚才上传的同一份 ZIP。

```sh
python ../Cuprum-Store/cur/entry.py cuprum.toml bag-search.zip https://github.com/alice/bag-search/releases/download/v1.0.0/bag-search.zip 2026-12-08T00:00:00Z --output-root ../Cuprum-Store
```

命令会检查包信息和 ZIP，然后在本地 Cuprum-Store 中生成文件并显示路径。Alice 会得到 `cur/packages/alice/bag-search/1.0.0.json`。工具不会替你上传或提交文件。

## 3. 检查并提交

进入 Cuprum-Store，检查发布记录和待提交的文件。

```sh
cd ../Cuprum-Store
python cur/snapshot.py check
git status --short --untracked-files=all
```

确认只有这次发布的 JSON 文件需要提交。将它提交并推送到自己的仓库，然后向 Cuprum-Store 发起 Pull Request（PR）。不要提交 ZIP、改写旧记录或编辑 `cur/index.json`。

在 PR 里简要说明插件功能和测试过的版本。Patch 请注明需要哪个原版，Fork 请说明上游、授权、改动及能否共存。审核合并并发布后，玩家可在支持 CUR v2 的 Cuprum 中刷新目录，搜索包名并安装。

## 后续更新 {#update}

保留原来的包 ID，把版本改为新号码，例如从 `1.0.0` 改到 `1.0.1`。重新打包，创建新 Release，再提交新的 JSON 文件。即使只修改介绍，也要发布新版本。严重问题可以[申请撤销](./policies.md#withdraw)。

## 常见问题

| 遇到的情况 | 先检查 |
| --- | --- |
| 提示文件已存在 | 确认是否已发布过这个版本。工具不会覆盖已有记录 |
| 提示 ZIP 路径不支持 | 打开 ZIP，第一层应该能看到 `BepInEx` |
| 提示包信息不一致 | ZIP 中的 `cuprum.toml` 是否还是旧版 |
| 本地通过，PR 检查下载失败 | 退出 GitHub 账号后，附件直链是否仍能下载同一份 ZIP |
| 玩家看不到新版本 | 确认投稿已合并并发布，再更新 Cuprum 并刷新 CUR。旧版客户端看不到新投稿 |
