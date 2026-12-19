# Cuprum Docs

Cuprum 的中英双语 VitePress 用户文档站。正文以主程序当前源码为依据，发布版本可能与开发版本不同。

## 本地预览

使用 Node.js 22+ 和 npm。

```sh
npm install
npm run dev
```

## 双语文档

| 语言 | 站点路径 | 源文件目录 |
| --- | --- | --- |
| 简体中文 | `/` | `docs/` |
| English | `/en/` | `docs/en/` |

中英页面使用相同的相对路径，例如 `docs/guide/mods.md` 和 `docs/en/guide/mods.md`。新增页面时给两种语言使用同一个文件名，顶部语言菜单就能切到对应页面。

导航与侧栏在 `docs/.vitepress/config.mjs`，两种语言共用 `docs/.vitepress/theme/style.css`。

## 像素主题

首页图标位于 [docs/public/icons](docs/public/icons)。标题、侧栏分组和首页按钮使用客户端的[缝合像素字体](https://github.com/TakWolf/fusion-pixel-font)简体中文 12px 比例版，正文和代码沿用 VitePress 字体。

[Cuprum Docs Pixel](docs/public/fonts/cuprum-docs.woff2) 是按现有中英文文档和导航文字裁剪并重命名的本地字体，附有[字体许可](docs/public/fonts/LICENSE.txt)。新增标题出现未收录的字时会回退到系统字体。更新字集时请保留子集名称和许可说明。

## 离线手册

首页和文档侧栏提供 Copper 深色版和 Patina 浅色版。每个版本各有中英文两份 PDF，目录和章节顺序来自对应语言的 VitePress 侧栏。新增章节时请同步更新两种语言的侧栏。

本地构建 PDF 需要 Typst 0.15.1、`woff2_decompress` 和正文字体。安装 [Typst CLI](https://github.com/typst/typst/releases/tag/v0.15.1) 后，在 Ubuntu 上可用以下命令安装其余工具和字体。

```sh
sudo apt-get install woff2 fonts-noto-core fonts-noto-cjk fonts-liberation fonts-dejavu-core
npm run pdf
```

首次编译时 Typst 会联网获取 `@preview/cmarker:0.1.10`。生成的四份手册位于 `docs/public/pdf/`，无需提交。单独运行 `npm run dev` 可以预览网页，若要在本地测试下载或刷新手册，请先运行 `npm run pdf`。

[排版模板](pdf/manual.typ)和[主题样式](pdf/style.typ)控制版式和配色。[Markdown 适配](pdf/markdown.typ)负责站内链接、提示框、按键和长章节分页，正文由 cmarker 解析。调整长章节标题后请检查分页。

## 静态构建

推送到 `main` 后，GitHub Pages 工作流先生成四份手册，再构建并发布整个站点。手册编译失败会中止发布。本地完整构建同样需要上述 PDF 工具和字体。

```sh
npm run build
npm run preview
```

输出目录是 `docs/.vitepress/dist`。默认从域名根路径提供服务。若部署在 GitHub Pages 的仓库子路径，构建时设置 `DOCS_BASE=/Cuprum-Docs/`。
