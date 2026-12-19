#let zh = sys.inputs.lang == "zh-CN"
#let tr(a, b) = if zh { a } else { b }
#let base = "https://cuprum-unknown.github.io/Cuprum-Docs/" + tr("", "en/")
#let pixel = "Cuprum Docs Pixel"
#let mono = "DejaVu Sans Mono"
#let night = sys.inputs.theme == "Copper"
#let theme = if night { "Copper" } else { "Patina" }
#let tone(c, p) = rgb(if night { c } else { p })
#let green = tone("a0e4bc", "235e48")
#let copper = tone("ffb980", "984421")
#let edge = tone("454642", "c4d0c9")
#let paper = tone("131415", "fffefa")
#let panel = tone("1b1c1d", "edf1eb")
#let ink = tone("eee8de", "242b28")
#let key-bg = tone("283d34", "e1f0e7")
#let key-border = tone("527a65", "93b8a2")
#let key-text = tone("b9f3ce", "154a33")
#let keycap(body) = box(
  fill: key-bg,
  stroke: 0.55pt + key-border,
  radius: 3pt,
  inset: (x: 4pt, y: 1.8pt),
  text(fill: key-text, body),
)
#let chapters = json(bytes(sys.inputs.chapters))
#let chapter-label(id) = label(id.replace("/", "-"))
