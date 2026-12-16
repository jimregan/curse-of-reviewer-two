#set document(title: "The Retreat — Programmes and Collaboration Contract")
#set page(paper: "a4", margin: 15mm)
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 13pt)
#let programmes = json(bytes(sys.inputs.programmes))
#let frame(body) = block(width: 100%, stroke: 0.7pt, inset: 2mm,
  block(width: 100%, stroke: 0.3pt, inset: 6mm, body))
#grid(columns: (1fr, 1fr), gutter: 8mm,
  ..programmes.map(items => frame(block(height: 65mm)[
    #smallcaps[TMH · Retreat]
    #v(2mm)
    #strong(items.first())
    #v(2mm)
    #line(length: 100%, stroke: 0.5pt)
    #for item in items.slice(1) { par(item) }
  ])))
#v(6mm)
#frame(block(height: 148mm)[
  #align(center, text(size: 22pt, weight: "bold", "The Collaboration Contract"))
  #v(6mm)
  #emph[We undertake to…]
  #for i in range(3) { v(8mm); line(length: 100%, stroke: 0.4pt) }
  #v(6mm)
  #strong[Signatures]
  #v(30mm)
  #strong[Witness]
  #v(10mm)
  #line(length: 100%, stroke: 0.4pt)
])
