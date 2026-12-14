#import "cards.typ": card, placeholder
#let booklet(body) = {
  set document(title: "The Defence — Trials") if "full" not in sys.inputs
  set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm),
    header: context {
      set text(size: 8pt, tracking: 1pt)
      [THE DEFENCE #h(1fr) TRIALS]
      v(-2pt)
      line(length: 100%, stroke: 0.45pt)
    },
    footer: context {
      let chapters = query(selector(heading.where(level: 1)).before(here()))
      if chapters.len() > 0 {
        text(size: 8.5pt, style: "italic", chapters.last().body)
      }
      h(1fr)
      counter(page).display("1")
    },
  )
  set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 11pt)
  set heading(outlined: true)
  show heading: set text(font: "Libertinus Serif")
  show heading.where(level: 1): set text(size: 21pt)
  show heading.where(level: 2): set text(size: 15pt)
  show heading.where(level: 3): set text(size: 12pt)
  show quote.where(block: true): q => block(inset: (left: 3mm), emph(q.body))
  set table(stroke: (x, y) => (bottom: 0.3pt), inset: 3pt)
  show table: set text(size: 0.9em)
  show table.cell.where(y: 0): strong
  if "full" not in sys.inputs {
    text(size: 24pt, weight: "bold", "Trials")
    v(6mm)
    set par(spacing: 1.35em)
    show outline.entry: it => block(above: 5mm, it)
    outline(title: none, depth: 1, indent: 0pt)
  }
  body
}

#let spread(cards, title, lead, body) = {
  pagebreak(weak: true)
  context layout(size => {
    let count = cards.len()
    let compose(ptsize) = {
      set text(size: ptsize)
      set par(leading: 0.4em, spacing: 0.67em)
      set list(spacing: 0.35em, indent: 0.3em)
      title
      parbreak()
      if count == 1 {
        grid(columns: (1fr, 47mm), gutter: 4mm, lead, image(cards.first(), width: 47mm))
        v(3mm)
      } else { lead }
      body
      if count > 1 {
        v(3mm)
        let w = if count == 2 { 46mm } else { 38mm }
        align(center, grid(columns: (w,) * count, gutter: 3mm,
          ..cards.map(path => image(path, width: w))))
      }
    }
    for i in range(10) {
      let page = compose(11pt - i * 0.25pt)
      if measure(page, width: size.width).height <= size.height { return page }
    }
    panic("Trial page too long: " + repr(title))
  })
}
