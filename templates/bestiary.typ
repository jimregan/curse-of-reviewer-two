#import "cards.typ": card, placeholder
#set document(title: "The Defence — Bestiary") if "full" not in sys.inputs
#set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm),
  header: [
    #set text(size: 8pt, tracking: 1pt)
    THE DEFENCE #h(1fr) BESTIARY
    #v(-2pt)
    #line(length: 100%, stroke: 0.45pt)
  ],
  footer: align(right, context counter(page).display("1")),
)
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 10.5pt)
#set par(leading: 0.48em, spacing: 1em)

// Render the Markdown subset used in the monster entries.
#let inline(s) = {
  for (i, part) in s.split("**").enumerate() {
    if calc.odd(i) { strong(part) } else {
      for (j, run) in part.split("*").enumerate() {
        if calc.odd(j) { emph(run) } else { run }
      }
    }
  }
}
#let body(lines) = {
  for s in lines {
    if s.starts-with("### ") {
      parbreak()
      strong(s.slice(4))
      linebreak()
    } else if s.starts-with("- ") {
      list.item(inline(s.slice(2)))
    } else if s.starts-with(">") {
      if s != ">" { emph(inline(s.slice(2))); linebreak() }
    } else if s != "" {
      inline(s.trim())
      if s.ends-with("  ") { linebreak() } else { parbreak() }
    }
  }
}

#let base = sys.inputs.at("base", default: "")
#let entry(slug) = {
  let dir = base + "/monsters/" + slug + "/"
  let lines = read(dir + "index.md").replace("\\\n", "  \n").trim().split("\n")
  let title = lines.remove(0).slice(2)
  show heading.where(level: 1): it => block(height: 17pt, context layout(size => {
    let heading = text(size: 23pt, weight: "bold", title)
    let factor = calc.min(1, size.width / measure(heading).width * 0.99)
    text(size: 23pt * factor, weight: "bold", title)
  }))
  heading(level: 1, title)
  v(3mm)
  let split = (deadline: "An ancient", ethics-board: "### Defeat", formatting-gremlins: "### Defeat", printer-mimic: "### Defeat", reviewer-2: "### Defeat").at(slug, default: "Behaviour")
  let cut = lines.position(s => s.starts-with(split) or s.starts-with("**" + split) or s.starts-with("### " + split))
  if slug == "fika-leviathan" { cut = lines.position(s => s.starts-with("If they move")) }
  let dense = slug in ("eisp", "vertical-compactor", "capricious-gatekeeper")
  set text(size: if dense { 9.5pt } else { 10.5pt })
  set par(leading: 0.41em, spacing: if dense { 0.65em } else { 0.95em })
  grid(columns: (1fr, 47mm), gutter: 5mm,
    body(lines.slice(0, cut)),
    card(dir + "card.png", width: 47mm, alt: title),
  )
  v(2mm)
  if slug == "fika-leviathan" {
    let second = lines.position(s => s == "### Behaviour")
    body(lines.slice(cut, second))
    pagebreak()
    text(size: 18pt, weight: "bold", title)
    v(3mm)
    body(lines.slice(second))
  } else { body(lines.slice(cut)) }
}

#for slug in yaml(base + "/book.yaml").monsters {
  pagebreak(weak: true)
  entry(slug)
}
