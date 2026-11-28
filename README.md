# Cuprum Docs

Cuprum 的 VitePress 文档站原型。目前的栏目和页面用于预览导航，正文待补充。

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

## 静态构建

```sh
npm run build
npm run preview
```

输出目录是 `docs/.vitepress/dist`。默认从域名根路径提供服务。若部署在 GitHub Pages 的仓库子路径，构建时设置 `DOCS_BASE=/Cuprum-Docs/`。
