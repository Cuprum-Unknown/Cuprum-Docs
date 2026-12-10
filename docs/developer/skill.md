# 让 AI 助手帮你打包

不熟悉 TOML 或 JSON？你不必先学会手动编辑社区索引。CUR 提供了一个 Agent Skill，让支持 Agent Skills 的编程助手理解我们的包格式，并调用现有 Python 发布工具。

## 怎么用

在你的模组项目目录中运行（需要 Node.js 和 npx）：

```sh
npx skills add Cuprum-Unknown/Cuprum-Skills --skill cur-developer
```

选择你正在使用的 Agent 即可。Skill 自带 CUR v1 规范、Manifest 示例和 Python 校验工具（需要 Python 3.11+），不必先克隆 Store。准备正式投稿时，助手仍需要访问最新的 Cuprum-Store 索引。

然后在你的插件项目中告诉助手：

> 帮我把这个 BepInEx 插件打包成 CUR v1 包。先检查现有项目，生成 Manifest 并验证 ZIP；不要上传或发布。

如果你已经上传了 ZIP，可以让它使用实际发布链接及时间生成索引条目，准备 PR。

## 它能做什么？

初始化包、填写 Manifest、检查 DLL 和 ZIP 布局、准备发布、生成索引条目，以及准备 Fork 或撤销的修改。它应使用 Python 工具，不应编造不存在的 CUR CLI 命令。

它不能代替你的判断：请确认许可证、包身份、版本、兼容性和实际发布地址后再提交。无需使用 AI 才能发布；[手动发布指南](./publishing.md) 始终适用。
