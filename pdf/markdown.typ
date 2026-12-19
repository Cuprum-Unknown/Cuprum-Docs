#import "@preview/cmarker:0.1.10"
#import "style.typ": chapter-label, chapters, green, keycap, mono, paper, tr

// Resolve relative VitePress links against the same chapter list as the cover.
// A missing page or anchor must fail the build instead of producing a file:// link.
#let cross-link(id, url, body) = {
  if url.starts-with("https://") { return link(url, body) }
  let parts = url.split("#")
  let file = parts.first().trim(".md", at: end)
  if file.ends-with("/") { file += "index" }
  let dir = id.split("/").slice(0, -1).join("/")
  let dest = if file == "" {
    id
  } else {
    chapters.find(c => path("/" + c.id) == path("/" + dir + "/" + file)).id
  }
  let prefix = str(chapter-label(dest))
  let ref = if parts.len() == 1 { chapter-label(dest) } else { label(prefix + "-" + parts.last()) }
  link(ref, body)
}

// Convert only the VitePress extensions used by the guides. Leave Markdown
// parsing, code blocks, tables and heading labels to cmarker.
#let prepare(src) = {
  let warning = regex("(?m)^::: warning ([^\n]+)\n([^\n]+)\n:::$")
  src = src.replace(warning, m => "> **" + m.captures.first() + "**  \n> " + m.captures.last())
  assert(not src.contains(regex("(?m)^:::")), message: "Unsupported VitePress container")
  src = src.replace(regex("(?m)^(##|###) (.+?) \\{#([\\w-]+)\\}$"), m => {
    let (level, body, id) = m.captures
    let tag = "h" + str(level.len())
    "<" + tag + " id=\"" + id + "\">" + body + "</" + tag + ">"
  })
  let controls = regex(
    "\\*\\*(设置|模组|已安装|启动游戏|多人游戏|Multiplayer|Settings|Mods|Installed|Launch Game)( → [^*\n]+)?\\*\\*",
  )
  src.replace(controls, m => m
    .text
    .trim("**")
    .split(" → ")
    .map(name => "<kbd>" + name + "</kbd>")
    .join(" → "))
}

#let steps(md, render) = {
  let sections = md.split("\n## ")
  render(sections.first())
  for section in sections.slice(1) {
    let num = section.match(regex("^(\\d+)\\. "))
    let detail = if num == none { section } else { section.slice(num.text.len()) }
    block(width: 100%, above: 33pt)[
      #grid(
        columns: (13mm, 1fr),
        align: left + top,
        move(dy: -1.8pt, box(fill: green, inset: (x: 5pt, y: 3.5pt), text(
          font: mono,
          fill: paper,
          size: 11pt,
          weight: "bold",
          if num == none { "→" } else { numbering("01", int(num.captures.first())) },
        ))),
        [
          #set par(leading: 10.4pt, spacing: 17pt)
          #set enum(spacing: 15pt)
          #set list(spacing: 15pt)
          #show heading.where(level: 2): set block(below: 17pt)
          #render("## " + detail)
        ],
      )
    ]
  }
}

#let chapter(src, id) = {
  let markdown(md) = cmarker.render(
    md,
    raw-typst: false,
    label-prefix: str(chapter-label(id)) + "-",
    html: (kbd: (_, body) => keycap(text(size: 0.9em, weight: "semibold", body))),
    scope: (link: cross-link.with(id)),
  )
  let render = if id == "guide/index" { md => steps(md, markdown) } else { markdown }

  // Extra page titles for long chapters. If a heading is renamed, let the
  // text flow normally until a new break is chosen.
  let breaks = (
    "guide/index": ("## 3. ", tr("安装与启动", "Install mods and launch")),
    "guide/mods": (tr("## 导入本地文件", "## Import a local file"), tr("本地模组", "Local mods")),
    "developer/forks": ("## Fork ·", none),
    "developer/manifest": (
      tr("## 写给玩家看的介绍", "## Describe the mod for players"),
      tr("选填字段与格式检查", "Optional fields and validation"),
    ),
    "developer/dependencies": (
      tr("## 如何声明冲突", "## Can the mods coexist"),
      tr("冲突与替代", "Conflicts and replacements"),
    ),
    "developer/publishing": ("## 3. ", tr("投稿与更新", "Submit and update")),
    "support/index": (
      tr("## 应用数据", "## Where is application"),
      tr("应用数据与反馈", "App data and support"),
    ),
  )
  let split = breaks.at(id, default: none)
  if id == "developer/index" {
    src = src.replace("Should I publish a Mod, a Patch, or a Fork?", "Mod, Patch, or Fork?")
  }
  if split != none and src.contains("\n" + split.first()) {
    let pos = src.position("\n" + split.first())
    render(prepare(src.slice(0, pos)))
    pagebreak()
    let rest = src.slice(pos + 1)
    if split.last() != none { rest = "# " + split.last() + "\n\n" + rest }
    render(prepare(rest))
  } else {
    render(prepare(src))
  }
}
