#set page(paper: "a4", margin: 0mm)
#set text(size: 11pt)
#for back in (false, true) {
  if back { pagebreak() }
  for x in (13.5mm, 106.5mm) {
    for y in (12mm, 150mm) {
      place(top + left, dx: x, dy: y, rect(width: 90mm, height: 135mm,
        stroke: if back { (paint: black, dash: "dashed", thickness: 0.6pt) } else { 0.35pt }))
      let cx = x + 45mm
      let cy = y + 67.5mm
      if back {
        place(top + left, dx: cx - 0.6mm, dy: cy - 0.6mm, circle(radius: 0.6mm, fill: black))
      } else {
        for i in range(-10, 11) {
          let r = if calc.rem(i, 5) == 0 { 10mm } else { 9.5mm }
          place(top + left, dx: cx + i*1mm, dy: cy - r, line(end: (0mm, 2*r), stroke: if i == 0 { 0.7pt } else { 0.2pt }))
          place(top + left, dx: cx - r, dy: cy + i*1mm, line(length: 2*r, stroke: if i == 0 { 0.7pt } else { 0.2pt }))
        }
      }
      place(top + left, dx: x, dy: y + if back { 107mm } else { 18mm },
        block(width: 90mm, align(center, if back { [BACK ↑] } else { [*FRONT ↑* \
          Hold to light. Each square is 1 mm. \
          The dot should sit at the centre.] })))
    }
  }
  place(bottom + center, dy: -5mm, text(size: 7pt, [A4   /   100%   /   Long edge   /   Each rectangle measures 90 × 135 mm]))
}
