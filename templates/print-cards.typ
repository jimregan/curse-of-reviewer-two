#set document(title: "The Defence — Duplex cards")
#set page(paper: "a4", margin: 0mm)
#set text(font: "Libertinus Serif")
#let n = int(sys.inputs.side)
#let cards = json(bytes(sys.inputs.fronts))
#let cover = sys.inputs.cover
#let w = 180mm / n
#let h = w * 1.5
#let gap = 3mm
#let x0 = (210mm - n*w - (n - 1)*gap)/2
#let y0 = (297mm - n*h - (n - 1)*gap)/2
#let marks() = {
  for i in range(n) {
    for d in (0mm, w) {
      for y in (y0 - 4mm, 297mm - y0 + 1mm) {
        place(top + left, dx: x0 + i*(w + gap) + d, dy: y,
          line(end: (0mm, 3mm), stroke: 0.3pt))
      }
    }
    for d in (0mm, h) {
      for x in (x0 - 4mm, 210mm - x0 + 1mm) {
        place(top + left, dx: x, dy: y0 + i*(h + gap) + d,
          line(length: 3mm, stroke: 0.3pt))
      }
    }
  }
}
#let back = if cover == "" {
  block(width: w, height: h, inset: 3mm,
    align(center + horizon, text(size: w/12, weight: "bold", "The Defence")))
} else if n == 2 {
  image(cover, width: w, height: h, fit: "stretch")
} else {
  block(width: w, height: h, inset: 2mm,
    image(cover, width: 100%, height: 100%, fit: "contain"))
}
#for (sheet, group) in cards.chunks(n*n).enumerate() {
  for reverse in (false, true) {
    if sheet > 0 or reverse { pagebreak() }
    if not reverse { marks() }
    for (i, path) in group.enumerate() {
      if path == "" { continue }
      let col = calc.rem(i, n)
      let x = if reverse { n - 1 - col } else { col }
      let y = calc.floor(i/n)
      place(top + left, dx: x0 + x*(w + gap), dy: y0 + y*(h + gap),
        if reverse { back } else if type(path) == dictionary {
          image(path.photo, width: w, height: h, fit: "cover")
        } else { image(path, width: w, height: h, fit: if n == 2 { "stretch" } else { "contain" }) })
    }
    place(bottom + center, dy: -5mm, text(size: 7pt,
      "The Defence   /   " + str(sheet + 1) + if reverse { "   /   Back" } else { "   /   Front" }))
  }
}
