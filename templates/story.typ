#import "cards.typ": card, placeholder
#let guide(pages) = {
  let order = yaml("/book.yaml").story
  assert(order.sorted() == pages.keys().sorted(), message: "Check story order")
  set document(title: "The Defence — Story and rules") if "full" not in sys.inputs
  set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm),
    header: [
      #set text(size: 8pt, tracking: 1pt)
      THE DEFENCE #h(1fr) STORY AND RULES
      #v(-2pt)
      #line(length: 100%, stroke: 0.45pt)
    ],
    footer: align(right, context counter(page).display("1")),
  )
  set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 11pt)
  set par(leading: 0.42em, spacing: 0.85em)
  show heading: set text(font: "Libertinus Serif")
  show heading.where(level: 1): set text(size: 21pt)
  show heading.where(level: 2): set text(size: 14pt)
  show quote.where(block: true): q => block(inset: (left: 4mm), emph(q.body))
  set table(stroke: (x, y) => (bottom: 0.3pt), inset: 3pt)
  show table: set text(size: 0.92em)
  show table.cell.where(y: 0): strong
  for slug in order {
    pagebreak(weak: true)
    set text(size: 10pt) if slug in ("final-defence", "bestiary-and-locations")
    pages.at(slug)
    if slug == "premise" {
      v(4mm)
      grid(columns: (1fr, 1fr, 1fr), gutter: 3mm,
        ..("signed-form", "final-pdf", "coffee-of-clarity").map(name =>
          card("/artefacts/" + name + "/card.png", width: 100%)))
    }
  }
}
