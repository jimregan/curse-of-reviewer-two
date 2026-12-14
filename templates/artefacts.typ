#import "cards.typ": card
#import "/build/artefacts.typ": items
#set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm),
  header: [
    #set text(size: 8pt, tracking: 1pt)
    THE DEFENCE #h(1fr) ARTEFACTS
    #v(-2pt)
    #line(length: 100%, stroke: 0.45pt)
  ],
  footer: align(right, context counter(page).display("1")),
)
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 10.5pt)
#set par(leading: 0.4em, spacing: 0.8em)
#show heading: set text(size: 20pt, font: "Libertinus Serif")
#show quote.where(block: true): q => block(inset: (left: 3mm), emph(q.body))
#let order = yaml("/book.yaml").artefacts
#assert(items.keys().sorted() == order.sorted())
#for slug in order {
  pagebreak(weak: true)
  let item = items.at(slug)
  heading(level: 1, item.title)
  if slug != "post-it" {
    v(3mm)
    align(center, card("/artefacts/" + slug + "/card.png", width: 78mm))
    v(4mm)
  }
  item.body
}
