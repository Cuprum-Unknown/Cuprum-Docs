# 发布到 CUR 与搭建第三方仓库

官方 CUR 仓库与第三方仓库使用同一套 CUR v3 配方与快照工具。开始前请准备 Python 3.11 或更高版本，并阅读[投稿规则](./policies.md)。

## 1. 准备上游产物与配方

将编译好的插件压缩包（`.zip`/`.7z`/`.rar`）或单文件发布到上游的公开 GitHub Release（或 GitLab / Codeberg / 其他公开 HTTPS 下载地址；如托管于 Nexus Mods 则改用 `manual` 来源）。

计算每个来源文件的 64 位小写 SHA-256，编写 `.toml`（或 `.json`）配方文件，并记下 UTC 发布时间（例如 `2026-12-26T00:00:00Z`）。

## 2. 本机预览测试 {#local-recipe}

投稿前建议先用本机配方完整实测一次：将 `package.id` 临时改为 `cur:local/<命名空间>/<包名>` 并暂时省略 `[publication]`，运行校验脚本：

```sh
python ../Cuprum-Store/cur/recipe.py check my-mod.toml --local
```

打开 Cuprum 的 **模组 → 浏览 → CUR → 加载本地配方**，选择该文件即可在任务中心预览依赖求解、外部主机确认、手动来源匹配与目标域落盘计划，并完成实机验证。

## 3. 提交到官方 Cuprum-Store

1. 在 GitHub 上 Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store) 并克隆到本地（如已有副本请先同步最新内容）：

   ```sh
   git clone https://github.com/YOUR-GITHUB-NAME/Cuprum-Store.git ../Cuprum-Store
   ```

2. 将 `package.id` 设为官方 ID `cur:<命名空间>/<包名>`，补上 `[publication]` 的 `published_at`，保存为：

   ```text
   cur/packages/<namespace>/<name>/<version>.toml
   ```

   （若 `revision > 1`，文件名为 `<version>-<revision>.toml`。）

3. 在 Cuprum-Store 根目录运行检查并确认变更范围：

   ```sh
   cd ../Cuprum-Store
   python cur/snapshot.py check
   python -m unittest discover -s cur
   git status --short --untracked-files=all
   ```

4. 确认只新增了本次发布的配方文件（切勿提交压缩包或改动历史记录），提交推送后向 Cuprum-Store 发起 Pull Request（PR）。审核合并并发布到 `cur-v3` 分支后，玩家刷新 CUR 即可搜索安装。

## 搭建只读第三方 CUR 仓库 {#third-party-repo}

任何社区或好友群组都可以用任意静态 HTTPS 托管服务（GitHub Pages、Cloudflare Pages、Codeberg Pages 等）发布自己的只读 CUR v3 仓库：

1. 选择唯一仓库 ID（`<repo>`，不能为 `official` 或 `local`），按如下结构存放配方与可选撤销标记：

   ```text
   recipes/<namespace>/<name>/<version>.toml
   recipes/<namespace>/<name>/<version>-2.toml
   recipes/<namespace>/<name>/<version>.revoked.json
   ```

   每个配方的 `package.id` 必须严格匹配 `cur:<repo>/<namespace>/<name>`，防止冒充官方或其他仓库的包。

2. 使用 `cur/snapshot.py` 校验并生成静态目录与分包索引（`catalog.json` 与 `packages/<namespace>/<name>.json`，每文件不超过 2 MiB）：

   ```sh
   python cur/snapshot.py check --source recipes --repo friends
   python cur/snapshot.py build recipes dist --repo friends --revision "$(git rev-parse HEAD)"
   ```

3. 将 `dist/` 部署到干净的公开 HTTPS 路径，把 `https://<你的域名>/<路径>/catalog.json` 与仓库 ID 分享给玩家，由玩家在 **设置 → 服务** 中添加。

## 后续更新 {#update}

保留原来的包 ID，绝不覆盖已发布文件或改写历史记录：

- **上游版本更新**：递增 `version`（例如 `1.4.0` → `1.4.1`），新增 `1.4.1.toml`。
- **仅修正配方规则或元数据**：保持 `version` 不变，递增 `revision`（例如 `revision = 2`，新增 `1.4.0-2.toml`）。

严重问题请[申请撤销](./policies.md#withdraw)。

## 常见问题

| 遇到的情况 | 先检查 |
| --- | --- |
| `snapshot.py check` 报路径与 ID 不匹配 | 确认目录 `<namespace>/<name>/<version>[-<rev>].toml` 与配方内的 `id`/`version`/`revision` 完全一致 |
| 下载主机被拒绝 | 检查是否使用了 Nexus CDN、IP、非 HTTPS 或带查询参数的链接 |
| 本地组装提示未匹配到文件 | 核对 `strip_prefix` 与 `include` 是否与压缩包内部真实路径一致 |
| 第三方仓库加载失败 | 确认 URL 以 `/catalog.json` 结尾，且所有包 ID 均属于 `cur:<repo>/` |
| 玩家看不到新版本 | 确认 PR 已合并并已触发 `Publish CUR v3 snapshot` 发布，再刷新 CUR |
