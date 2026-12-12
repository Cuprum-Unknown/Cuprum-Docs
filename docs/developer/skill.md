# 用 AI 助手准备投稿

如果你已经[选好包类型](./index.md)，可以让编程助手帮你写 `cuprum.toml`、检查 ZIP 和准备投稿。也可以直接按[手动发布指南](./publishing.md)完成。

## 准备工具

使用支持 Agent Skills 的编程助手，并安装 Node.js、npx 和 Python 3.11 或更高版本。在模组项目目录运行下面的命令，按提示选择助手。

```sh
npx skills add Cuprum-Unknown/Cuprum-Skills --skill cur-developer
```

## 告诉助手你要发布什么

以[中文输入补丁](./forks.md#patch)为例，可以这样交代。

> 我要发布一个 Patch，修复 Bag Search 的中文输入问题。玩家需要同时启用原版，我只测试过 cur:alice/bag-search@1.0.0。请检查项目，准备 cuprum.toml，打包并检查 ZIP。不要把原版 DLL 放进 ZIP。缺少的信息先问我，暂时不要上传或提交。

如果是 Fork，请补充原项目地址、授权情况、修改内容和共存测试结果。没有验证过替代兼容性时，要求助手留空 `provides`。

## 上传后再准备投稿

把真实的 Release 附件链接和 UTC 发布时间交给助手，请它按最新的 Cuprum-Store 说明生成记录并运行投稿检查。提交前核对包 ID、版本、许可证、依赖和 ZIP 内容，确认 PR 只新增这次发布的记录。
