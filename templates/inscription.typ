// Embed only the selected message, excluding the neighbouring inscriptions.
#let (w, h, x, y, angle) = json(bytes(sys.inputs.viewport))
#set page(width: w * 1pt, height: h * 1pt, margin: 0pt)
#let photo = image(sys.inputs.photo, width: 1280pt)
#place(top + left, dx: x * 1pt, dy: y * 1pt,
  if angle == 0 { box(width: 964pt, height: 1280pt, image(sys.inputs.photo, width: 964pt)) }
  else { rotate(angle * 1deg, origin: top + left, box(width: 1280pt, height: 964pt, photo)) })
