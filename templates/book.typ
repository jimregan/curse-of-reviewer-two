#set document(title: "The Defence — An academic one-shot")
#set page(paper: "a5", margin: (x: 13mm, top: 18mm, bottom: 14mm))
#set text(font: "Libertinus Serif", lang: "en", region: "GB", size: 11pt)
#let book = yaml("/book.yaml")
#let titles = (story: "Story and rules", characters: "Characters",
  trials: "Trials", monsters: "Bestiary", artefacts: "Artefacts", mementos: "Appendix")
#assert(book.sections.sorted() == titles.keys().sorted())

#let cover = sys.inputs.at("cover", default: "")
#let dedication = "For Annika... uh... Ambika"
#if cover != "" {
  page(margin: 0mm, image(cover, width: 100%, height: 100%, fit: "contain"))
} else {
  align(center + horizon)[
    #text(size: 33pt, weight: "bold")[The Defence]
    #v(2mm)
    #text(size: 16pt, style: "italic")[An academic one-shot]
    #v(14mm)
    #text(size: 13pt, dedication)
  ]
}

#let contents(groups) = {
  set page(footer: align(right, context counter(page).display("1")))
  if cover != "" and book.sections.first() in groups {
    align(center, text(size: 13pt, style: "italic", dedication))
    v(6mm)
  }
  text(size: 23pt, weight: "bold", "Contents")
  context {
    let entries = query(heading.where(level: 1))
    let start = 0
    for key in book.sections {
      let end = start + book.at(key).len()
      if key in groups {
        block(above: 4mm, below: 2mm, text(size: 14pt, weight: "bold", titles.at(key)))
        for h in entries.slice(start, end) {
          let dest = h.location()
          block(width: 100%, spacing: if groups.len() > 2 { 1.3mm } else { 2mm }, link(dest, [
            #(if key == "mementos" { book.mementos.first() } else { h.body }) #box(width: 1fr, repeat[. ]) #dest.page()
          ]))
        }
      }
      start = end
    }
    assert(entries.len() == start, message: "Check contents against book.yaml")
  }
}
#contents(book.sections.slice(0, 2))
#contents(book.sections.slice(2))
#for key in book.sections {
  if key == "story" { include "/build/story.typ" }
  if key == "characters" { include "characters.typ" }
  if key == "trials" { include "/build/trials.typ" }
  if key == "monsters" { include "bestiary.typ" }
  if key == "mementos" { include "mementos.typ" }
  if key == "artefacts" { include "artefacts.typ" }
}
#pagebreak()
#align(center + horizon)[
  #image("/back-cover.png", alt: "509 skull")
  #v(5mm)
  #text(size: 16pt, style: "italic", "Thank you! :)")
]
