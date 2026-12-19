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

## 静态构建

```sh
npm run build
npm run preview
```

输出目录是 `docs/.vitepress/dist`。默认从域名根路径提供服务。若部署在 GitHub Pages 的仓库子路径，构建时设置 `DOCS_BASE=/Cuprum-Docs/`。
