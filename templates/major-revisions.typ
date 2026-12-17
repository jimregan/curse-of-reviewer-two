#set document(title: "The Defence — Major Revisions")
#set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm))
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 11pt)
#let book = yaml(sys.inputs.base + "/book.yaml")
#assert(book.characters.sorted() == json(bytes(sys.inputs.profiles)).keys().sorted())
#page(margin: 0mm, image(sys.inputs.cover, width: 100%, height: 100%, fit: "contain"))
#page(footer: align(right, context counter(page).display("1")))[
  #set text(size: 10.5pt)
  #set par(leading: 0.4em, spacing: 0.8em)
  #set table(stroke: (x, y) => (bottom: 0.3pt), inset: 3pt)
  #show table.cell.where(y: 0): strong
  #include "/build/major-revisions-rules.typ"
]
#let row(dest, title) = context block(width: 100%, spacing: 2mm, link(dest, [
  #title #box(width: 1fr, repeat[. ]) #counter(page).at(dest).first()
]))
#let section(title) = block(above: 5mm, below: 2mm, text(size: 14pt, weight: "bold", title))
#context {
  let all = query(heading.where(level: 1))
  let entries = all.slice(1)
  let n = book.characters.len()
  let m = book.monsters.len()
  assert(all.len() == n + m + 4 + book.omens.len())
  set page(footer: align(right, context counter(page).display("1")))
  text(size: 26pt, weight: "bold", "Major Revisions")
  parbreak()
  emph[An expansion for The Defence]
  section("At the table")
  row(all.first().location(), all.first().body)
  row(locate(<adventurers>), "Additional adventurers")
  row(entries.first().location(), entries.first().body)
  section("Bestiary")
  for h in entries.slice(n+1, n+m+1) { row(h.location(), h.body) }
  section("Trial, omen and epilogue")
  for h in entries.slice(n+m+1) { row(h.location(), h.body) }
  section("Appendices")
  row(locate(<thanks-a>), "A · Thanks for the Thanks")
  row(locate(<thanks-b>), "B · For Ambika")
}
#pagebreak()
#metadata("Adventurers") <adventurers>
#context {
  set page(footer: align(right, context counter(page).display("1")))
  let entries = query(heading.where(level: 1)).slice(1)
  let n = book.characters.len()
  text(size: 23pt, weight: "bold", "Additional adventurers")
  v(4mm)
  set text(size: 10pt)
  for h in entries.slice(1, n+1) { row(h.location(), h.body) }
}
#for key in book.sections {
  pagebreak(weak: true)
  if key == "guide" {
    set page(footer: align(right, context counter(page).display("1")))
    set par(leading: 0.4em, spacing: 0.75em)
    show heading.where(level: 2): set text(size: 13pt)
    include "/build/major-revisions-guide.typ"
  } else if key == "characters" { include "characters.typ" }
  else if key == "monsters" { include "bestiary.typ" }
  else if key == "trials" { include "/build/major-revisions-trials.typ" }
  else if key == "appendix" { include "thanks.typ" }
  else { panic("Unrecognised section " + key) }
}
#pagebreak()
#context {
  for i in range(calc.rem(4 - calc.rem(counter(page).get().first(), 4), 4)) { page([]) }
}
#page(margin: 0mm, align(center + horizon, image("/back-cover.png", alt: "509 skull")))
