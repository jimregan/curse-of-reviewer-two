#import "cards.typ": card
#let book = yaml("/book.yaml")
#let rows = book.photo_rows
#let row(i, ratios) = {
  let files = rows.at(i)
  assert(files.len() == ratios.len())
  let height = (126mm - (files.len() - 1) * 2mm) / ratios.sum()
  grid(columns: ratios.map(r => height * r), gutter: 2mm,
    ..files.map(file => card("/509-as-was/" + file, width: 100%)))
}
#set page(paper: "a5", margin: (x: 11mm, top: 18mm, bottom: 13mm),
  footer: align(right, context counter(page).display("1")))
#show heading: set text(size: 20pt, font: "Libertinus Serif")
#block(height: 12mm, below: 0pt, heading(level: 1, "Appendix — " + book.mementos.first()))
#stack(dir: ttb, spacing: 2mm,
  row(0, (0.75, 0.5625, 0.75, 0.75)),
  row(1, (4/3, 4/3)),
  row(2, (0.75, 2172/2593, 0.75)),
)
#pagebreak()
#block(height: 12mm, below: 0pt)[]
#stack(dir: ttb, spacing: 2mm,
  row(3, (4/3, 4/3)),
  row(4, (0.75, 0.75, 0.75)),
  row(5, (4/3, 1079/490)),
)
