# 常见问题

## 找不到游戏怎么办？

在 Steam 中浏览游戏本地文件，再到设置中手动选择该游戏根目录。确认选择的是实际安装目录，而不是快捷方式或 Steam 客户端目录。

## 安装按钮为什么不可用？

先检查游戏目录和 BepInEx 状态，关闭游戏并查看任务中心是否有待处理计划、依赖问题或失败任务。不要通过手动覆盖文件绕过冲突检查。

## 安装后模组没有加载？

确认模组已启用、依赖已安装且 BepInEx 版本兼容。通过 Steam 启动游戏，查看 BepInEx 日志（如 `BepInEx/LogOutput.log`）判断加载器和插件的实际状态。Linux 玩家还需确认 Proton 环境已正确加载 BepInEx。

## 联机找不到房主？

确认双方使用同一个房间码、房主没有关闭房间、EasyTier 正常运行，且游戏实际端口正确。Windows 检查管理员权限，Linux 检查 TUN 权限。若地址改变，重新加入并使用最新显示地址。

## 应用数据存在哪里？

| 平台 | 默认路径 |
| --- | --- |
| Windows | `%LOCALAPPDATA%\\Cuprum` |
| Linux | `$XDG_DATA_HOME/Cuprum`（通常为 `~/.local/share/Cuprum`） |

这里保存设置、内容库、档案、缓存和日志。不要在 Cuprum 运行时直接修改部署账本，也不要把删除整个数据目录作为常规排错方式。

## 如何反馈问题？

在设置中复制诊断报告或打开日志目录；任务中心的失败卡也可复制错误摘要。提交到 [GitHub Issues](https://github.com/Cuprum-Unknown/Cuprum/issues) 时，请附上 Cuprum 版本、系统、复现步骤、相关错误和必要日志。发送前检查并移除 API key、token、私人路径和房间码等敏感内容。

Cuprum 不采集遥测。
