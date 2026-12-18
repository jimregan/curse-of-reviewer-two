#let individual = "individual" in sys.inputs
#set document(title: sys.inputs.title) if "full" not in sys.inputs
#set page(paper: "a5", margin: (x: 10mm, top: 16mm, bottom: 13mm),
  header: text(size: 8pt, tracking: 1pt)[MAJOR REVISIONS #h(1fr) APPENDIX A],
  footer: if individual { none } else { align(center, text(size: 9pt, context counter(page).display("1"))) })
#set text(font: "Libertinus Serif", size: 12.5pt, lang: "en", region: "GB")
#set par(leading: 0.43em)
#let keepsakes(cards) = {
  let first = if cards.len() == 5 { 3 } else { 2 }
  for row in (cards.slice(0, first), cards.slice(first)) {
    let w = if row.len() == 3 { 41mm } else if cards.len() == 5 { 59mm } else { 50mm }
    align(center, grid(columns: (w,) * row.len(), gutter: 2mm,
      ..row.map(path => image(path, width: w))))
    v(1mm)
  }
}
#if sys.inputs.only_b == "false" {
  [#metadata("Thanks for the Thanks") <thanks-a>]
  align(center + horizon, block(width: 115mm)[
    #align(center, text(size: 24pt, weight: "bold", sys.inputs.title))
    #v(5mm)
    #align(left, sys.inputs.quote)
    #v(4mm)
    #align(right, text(style: "italic", size: 11pt, sys.inputs.credit))
  ])
  for person in json(bytes(sys.inputs.groups)) {
    pagebreak()
    align(center, text(size: 22pt, weight: "bold", person.name))
    v(2mm)
    keepsakes(person.cards)
  }
}
#set page(header: text(size: 8pt, tracking: 1pt)[MAJOR REVISIONS #h(1fr) APPENDIX B])
#for (i, reply) in json(bytes(sys.inputs.replies)).enumerate() {
  pagebreak(weak: true)
  if i == 0 and not individual {
    [#metadata("For Ambika") <thanks-b>]
    align(center + horizon, text(size: 26pt, weight: "bold", "For Ambika"))
    pagebreak()
  }
  if "closing_photo" in reply {
    align(center + horizon, stack(dir: ttb, spacing: 4mm,
      image(reply.companion, width: 120mm, alt: reply.companion_alt),
      grid(columns: (58mm, 58mm), gutter: 4mm,
        image(reply.cards.first(), width: 58mm, alt: reply.alt),
        image(reply.closing_photo, width: 58mm, alt: reply.closing_alt)),
    ))
    continue
  }
  if "companion" in reply {
    align(center + horizon, stack(dir: ttb, spacing: 4mm,
      image(reply.cards.first(), width: 96mm, height: 96mm, fit: "cover", alt: reply.alt),
      image(reply.companion, width: 96mm, alt: reply.companion_alt),
    ))
    continue
  }
  if reply.at("standalone", default: false) {
    align(center + horizon, image(reply.cards.first(), width: if reply.photograph { 128mm } else { 110mm },
      height: if reply.photograph { 178mm } else { 165mm },
      fit: "contain", alt: reply.alt))
    continue
  }
  if reply.cards.len() == 1 and reply.inscription != "" {
    align(center + horizon, stack(dir: ttb, spacing: 5mm,
      image(reply.inscription, width: 110mm, height: if individual { 73mm } else { auto }, fit: "contain", alt: reply.greeting + " " + reply.message + " " + reply.signature),
      align(center, image(reply.cards.first(), width: 68mm)),
    ))
    continue
  }
  if reply.cards.len() == 1 {
    align(center + horizon, block(width: 105mm)[
      #align(center, text(size: 23pt, weight: "bold", reply.greeting))
      #v(3mm)
      #align(left, reply.message)
      #align(right, emph(reply.signature.replace("\n", " ")))
      #v(3mm)
      #image(reply.cards.first(), width: 75mm)
    ])
    continue
  }
  if reply.letter {
    align(center + horizon, image(reply.inscription, width: 128mm, height: 178mm, fit: "contain"))
    pagebreak()
    align(center + horizon, block(width: 122mm, {
      set align(left)
      set text(size: 12pt)
      set par(leading: 0.38em, spacing: 0.82em)
      text(size: 17pt, weight: "bold", reply.greeting)
      for paragraph in reply.message.split("\n\n") {
        parbreak()
        text(paragraph)
      }
      align(right, emph(reply.signature))
    }))
  } else {
    align(center + horizon, block(width: 113mm)[
      #align(center, text(size: 23pt, weight: "bold", reply.greeting.replace("Dr. ", "Dr. ")))
      #v(5mm)
      #if reply.inscription != "" {
        if individual { align(center, image(reply.inscription, height: 96mm)) } else { image(reply.inscription, width: 101mm) }
        v(4mm)
        set text(size: 11pt)
        align(left, reply.message)
      } else {
        if reply.message.contains("\n\n") {
          set text(size: 12pt)
          for paragraph in reply.message.split("\n\n") { align(left, paragraph) }
        } else {
          align(left, reply.message)
        }
      }
      #align(right, emph(reply.signature))
      #for note in reply.notes { align(right, text(size: 10pt, style: "italic", note)) }
    ])
  }
  pagebreak()
  align(center, text(size: 22pt, weight: "bold", "Ambika"))
  v(2mm)
  keepsakes(reply.cards)
}
