# 声明式安装规则与目标域

CUR v3 直接消费上游发布的 `.zip`、`.7z`、`.rar` 压缩包或单文件，无需强迫上游改造目录结构。通过按顺序执行的 `[[install]]` 声明式规则挑选并落盘文件，**全程不运行任何脚本**。

## `[[install]]` 规则字段 {#v3-install}

`metapack` 必须省略 `install`；其他包类型可声明 1–64 条规则，按书写顺序执行：

| 字段 | 作用 |
| --- | --- |
| `from` | 引用的 `sources[].id` |
| `target` | 目标域：`plugins`、`patchers`、`config`、`sprites` 或 `lang` |
| `strip_prefix` | 匹配前剥离的相对路径前缀（不在该前缀下的文件被跳过） |
| `include` / `exclude` | 最多 32 条安全路径通配符（仅支持整段 `**` 与段内 `*`，拒绝 `?`、`[...]`、`{a,b}`、`..` 和反斜杠） |
| `directory` | 仅限 `plugins`：指定部署到 `BepInEx/plugins/<directory>/`（同配方中多条规则须一致） |
| `into` | 目标域下的相对子目录（`lang` 禁止嵌套子目录） |
| `rename` | 重命名为安全单文件名，要求该条规则**恰好匹配 1 个文件** |
| `on_conflict` | 后续规则与前面规则落盘路径重名时：`error`（默认，报错）或 `replace`（覆盖前一条规则产出） |
| `policy` | 仅限 `config`：`preserve` 表示升级时保留用户已修改的配置，并将新版默认配置写为 `<文件名>.cur-new` |
| `optional` | 默认 `false`；设为 `true` 时该规则匹配 0 个文件不会中止组装 |

## 不同 `kind` 允许写入的目标域

| `package.kind` | 允许的 `target` | 落盘位置与安全检查 |
| --- | --- | --- |
| `mod`、`patch`、`fork` | `plugins`、`patchers`、`config` | `BepInEx/plugins/`、`BepInEx/patchers/`、`BepInEx/config/`；所有 `.dll` 须通过有效 PE（`MZ`）头检查 |
| `assets` | `plugins`、`sprites`、`config` | `sprites` 落盘到 `CustomSprites/`；非代码目标禁止 `.dll`/`.exe` 等可执行文件 |
| `localization` | `lang` | 仅限顶层正式版游戏翻译 JSON，禁止嵌套目录与可执行文件 |
| `metapack` | 无 | 不得声明 `sources` 或 `install` |

## 打包与发布前自查

- 使用 `sha256sum`（Windows 可用 `Get-FileHash -Algorithm SHA256`）计算真实上传文件的 64 位小写 SHA-256，填入 `sources[].sha256`。
- 不要包含游戏原始文件、个人配置、存档、密钥或无权分发的文件；按许可证要求保留署名与许可文件。
- 最终组装产出的文件路径不能重复（忽略大小写后也不重复），禁止符号链接、绝对路径与 `..`。
- 单个压缩包上限为 1 GiB，解压后总计最多 2 GiB，单文件最多 512 MiB，文件和目录合计最多 4096 项。
- 先在干净的游戏副本上用[本机配方](./publishing.md#local-recipe)完整预览并测试加载，确认插件、配置或素材正常工作。

检查完成后，[发布到 CUR 或搭建第三方仓库](./publishing.md)。
