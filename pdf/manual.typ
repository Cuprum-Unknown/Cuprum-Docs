#import "markdown.typ": chapter
#import "style.typ": *

#let title = tr("Cuprum 使用与开发指南", "Cuprum User and Developer Guide")
#let bar(c) = box(width: 6pt, height: 6pt, fill: c)
#let ore(w) = image("/docs/public/cuprum-mark.png", width: w, scaling: "pixelated", alt: "Cuprum")
#set document(title: title + " · " + theme, author: "Cuprum")
#set text(
  font: (tr("Noto Sans", "Liberation Sans"), "Noto Sans CJK SC"),
  size: tr(11.8pt, 10.6pt),
  lang: tr("zh", "en"),
  fill: ink,
)
#set page(paper: "a4", margin: (x: 20mm, y: 26mm), fill: paper)
#let groups = chapters.map(c => c.group).dedup()
#assert(groups.len() == 3, message: "Update the cover layout for the new sidebar groups")
#place(top + left, dx: -20mm, dy: -26mm, rect(
  width: 210mm,
  height: 119mm,
  fill: tone("192522", "e4eee6"),
  stroke: none,
))
#place(top + right, dy: 22mm, ore(47mm))
#place(top + left, block(width: 100%)[
  #text(
    font: (mono, "Noto Sans CJK SC"),
    size: 10pt,
    fill: green,
  )[#bar(green) #h(4pt) CUPRUM  /  #upper(theme)  /  #tr("ZH-CN", "EN") #h(1fr) #tr("离线手册", "OFFLINE GUIDE")]
  #v(4mm)
  #line(length: 100%, stroke: 0.6pt + tone("3c5547", "b3c8b8"))
])
#place(top + left, dy: 23mm, text(font: pixel, size: 78pt, fill: tone("eee8de", "254f3f"))[Cuprum])
#place(top + left, dy: 57mm, text(font: pixel, size: tr(29pt, 24pt), fill: copper)[#tr(
  "使用与开发指南",
  "User and Developer Guide",
)])
#place(top + left, dy: 74mm, text(size: 12pt, fill: green)[Casualties: Unknown])
#let contents(group, icon) = [
  #grid(
    columns: (10mm, 1fr),
    align: horizon,
    image("/docs/public/icons/" + icon + ".svg", width: 6mm, alt: ""),
    text(font: pixel, size: 16pt, fill: green, group),
  )
  #v(2mm)
  #for ch in chapters.filter(ch => ch.group == group) {
    let target = chapter-label(ch.id)
    block(inset: (y: 2.3mm), width: 100%, stroke: (top: 0.6pt + edge))[
      #link(target)[#grid(
        columns: (1fr, auto),
        column-gutter: 4pt,
        align: horizon,
        text(size: 11pt, ch.title),
        text(font: mono, size: 10pt, fill: copper, context {
          str(counter(page).at(target).first())
        }),
      )]
    ]
  }
]
#place(top + left, dy: 108mm, block(height: 136mm, width: 100%)[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 11mm,
    [
      #contents(groups.at(0), "package")
      #v(6mm)
      #contents(groups.at(2), "help")
    ],
    contents(groups.at(1), "folder"),
  )
  #v(1fr)
  #line(length: 100%, stroke: 0.6pt + edge)
  #v(3mm)
  #text(size: 10pt, fill: green)[#link(base)[#tr("在线文档", "Online documentation") ↗] #h(1fr) #tr(
      "简体中文",
      "English",
    ) #h(6pt) #bar(copper)]
])
#let muted = tone("b7bcb4", "58665e")
#let chapter-header(ch) = [
  #grid(
    columns: (9mm, auto, 1fr),
    align: horizon,
    ore(6mm),
    text(font: pixel, size: 15pt, fill: ink)[Cuprum],
    align(right, text(size: 9pt, fill: muted)[#ch.group #h(6pt) #text(fill: copper)[\/] #h(
        6pt,
      ) #ch.title]),
  )
  #v(0pt)
  #line(length: 100%, stroke: 0.65pt + edge)
]
#set page(fill: paper, header-ascent: 27%, footer-descent: 25%, footer: [
  #line(length: 100%, stroke: 0.6pt + edge)
  #v(1pt)
  #text(size: 9pt, fill: muted)[#link(base)[#tr("在线文档", "Online docs") ↗] #h(1fr) #theme #h(
      14pt,
    ) #text(font: mono, fill: ink)[#context counter(page).display("1 / 1", both: true)]]
])
#set par(leading: tr(9.2pt, 7.35pt), spacing: tr(16pt, 13.5pt))
#set list(
  marker: box(width: 4.5pt, height: 4.5pt, fill: green, baseline: -1.6pt),
  indent: 1pt,
  body-indent: 8pt,
  spacing: tr(13.5pt, 10.5pt),
)
#set enum(
  numbering: n => text(fill: copper, weight: "bold", str(n) + "."),
  body-indent: 6pt,
  spacing: tr(13.5pt, 10.5pt),
)
#show list: set block(above: 14pt, below: 14pt)
#show enum: set block(above: 14pt, below: 14pt)
#set strong(delta: 300)
#show heading.where(level: 1): set text(
  font: (pixel, "Noto Sans CJK SC"),
  weight: "regular",
  size: 26pt,
  fill: ink,
)
#show heading.where(level: 1): set block(below: 22pt)
#show heading.where(level: 2): set text(size: 15.5pt, weight: "bold", fill: green)
#show heading.where(level: 2): set block(above: 29pt, below: 15pt)
#show heading.where(level: 3): set text(size: 15.5pt, weight: "bold", fill: green)
#show heading.where(level: 3): set block(above: 29pt, below: 15pt)
#set raw(theme: none)
#show raw: set text(font: (mono, "Noto Sans CJK SC"), size: 9.5pt, fill: green)
#let keys = (
  "id",
  "version",
  "name",
  "category",
  "source",
  "license",
  "fork_of",
  "description",
  "dependencies",
  "conflicts",
  "provides",
  "[package]",
  "[package.relations]",
)
#show raw.where(block: false): it => if it.text in keys { keycap(it) } else { it }
#show raw.where(block: true): it => block(
  width: 100%,
  fill: tone("1e2925", "f0f5f1"),
  inset: (x: 13pt, y: 11pt),
  above: 15pt,
  below: 15pt,
  stroke: (left: 2pt + green),
)[
  #set par(leading: 5.2pt)
  #show regex("https://[^ ]+"): fragment => box(fragment)
  #it
]
#show quote.where(block: true): it => block(
  fill: tone("33271f", "fff2e6"),
  stroke: (left: 3pt + copper),
  inset: (x: 14pt, y: 12pt),
  width: 100%,
  above: 17pt,
  below: 17pt,
)[
  #set par(leading: 8.5pt)
  #set text(size: tr(11pt, 10.4pt), fill: tone("ffdbbd", "6c361e"))
  #show strong: set text(fill: copper)
  #it.body
]
#set table(
  stroke: none,
  fill: (_, y) => if y == 0 {
    tone("294b3c", "235e48")
  } else if calc.odd(y) {
    panel
  } else {
    tone("202223", "f6f6ef")
  },
  inset: (x: 8pt, y: tr(10pt, 8pt)),
  align: left + horizon,
)
#show table: set text(size: tr(10.5pt, 10pt))
#show table: set block(above: 18pt, below: 18pt)
#show table: set par(leading: 6.4pt)
#show table: it => {
  show raw: set text(size: 8.5pt)
  it
}

#show table.cell.where(y: 0): set text(fill: white, weight: "bold")
#show link: set text(fill: green)
#show link: underline
#for ch in chapters {
  set page(header: chapter-header(ch))
  set table(inset: if ch.id == "developer/manifest" {
    (x: 10pt, y: 16pt)
  } else {
    (x: tr(12.2pt, 8pt), y: tr(10pt, 7pt))
  })
  let src = read("/docs/" + tr("", "en/") + ch.id + ".md")
  [#metadata(ch.id)#chapter-label(ch.id)]
  chapter(src, ch.id)
}
