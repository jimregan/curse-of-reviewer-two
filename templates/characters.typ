#import "cards.typ": card, placeholder
#set document(title: "The Defence — Characters") if "full" not in sys.inputs
#set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm),
  header: [
    #set text(size: 8pt, tracking: 1pt)
    THE DEFENCE #h(1fr) CHARACTERS
    #v(-2pt)
    #line(length: 100%, stroke: 0.45pt)
  ],
  footer: align(right, context counter(page).display("1")),
)
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 10.5pt)
#set par(leading: 0.48em, spacing: 1em)

// Render the Markdown subset used in the character entries.
#let inline(s) = {
  for (i, part) in s.split("**").enumerate() {
    if calc.odd(i) { strong(part) } else {
      for (j, run) in part.split("*").enumerate() {
        if calc.odd(j) { emph(run) } else { run }
      }
    }
  }
}
#let base = sys.inputs.at("base", default: "")
#let book = yaml(base + "/book.yaml")
#let profiles = json(bytes(sys.inputs.profiles))
#let title-line(title) = block(height: 17pt, context layout(size => {
  let width = measure(text(size: 23pt, weight: "bold", title)).width
  text(size: 23pt * calc.min(1, size.width / width * 0.99), weight: "bold", title)
}))
#let paragraphs(s) = {
  for p in s.split("\n\n") { inline(p); parbreak() }
}
#let inventory(p) = {
  strong("Inventory")
  for item in p.inventory.split("\n") {
    list.item(inline(item.trim().replace(regex("^(- |[0-9]+[.] )"), "")))
  }
}
#for slug in book.characters {
  let p = profiles.at(slug)
  let dir = base + "/characters/" + slug + "/"
  pagebreak(weak: true)
  set par(leading: 0.41em, spacing: 0.85em)
  let name = p.title.split(",").first()
  let long = p.title.len() > 45
  show heading.where(level: 1): it => title-line(if long { name } else { p.title })
  heading(level: 1, p.title)
  v(3mm)
  let overview = {
    if long { emph(p.title.slice(name.len()+2)); parbreak() }
    for line in p.lead { inline(line); parbreak() }
    grid(columns: (auto, auto), column-gutter: 3mm, row-gutter: 2pt,
      ..("Rigour", "Rhetoric", "Resourcefulness").zip(p.stats).map(pair => (pair.first(), strong(pair.last()))).flatten())
    v(2mm)
    strong("Stress")
    for i in range(3) { h(2mm); box(width: 3mm, height: 3mm, stroke: 0.6pt) }
    if slug == "alireza" { parbreak(); [Three Stress marks: On Sabbatical.] }
  }
  if p.card != none {
    grid(columns: (1fr, 47mm), gutter: 5mm, overview, card(dir + p.card, width: 47mm, alt: p.title))
  } else {
    grid(columns: (1fr, 47mm), gutter: 5mm, overview, placeholder(name, 47mm))
  }
  v(2mm)
  paragraphs(p.rules)
  let packed = slug in ("alireza", "bram", "ronald")
  set text(size: if packed { 9.6pt } else { 10.5pt })
  set par(leading: 0.4em, spacing: if packed { 0.69em } else { 0.95em })
  let missing = book.at("inventory_placeholders", default: (:)).at(slug, default: 0)
  if p.bio.len() > 0 or slug in book.inventory_cards or missing > 0 {
    pagebreak()
    title-line(name)
    v(3mm)
    for para in p.bio { paragraphs(para) }
  }
  inventory(p)
  let cards = book.inventory_cards.at(slug, default: ())
  if cards.len() > 0 {
    v(3mm)
    grid(columns: cards.len(), gutter: 2mm, ..cards.map(file => {
      let path = if file.starts-with("/") { file } else { dir + "inventory/" + file }
      card(path, width: 100%)
    }))
  } else if missing > 0 {
    let names = p.inventory.split("\n").map(line => line.split("**").at(1))
    assert(names.len() == missing)
    let w = (122mm - (missing - 1) * 2mm) / missing
    v(4mm)
    grid(columns: missing, gutter: 2mm, ..names.map(item => placeholder(item, w)))
  }
}
