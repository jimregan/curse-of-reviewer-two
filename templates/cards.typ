#let images = json(bytes(sys.inputs.at("images", default: "{}")))
#let card(path, ..opts) = image(images.at(path, default: path), ..opts)
#let placeholder(name, w) = block(
  width: w, height: w * 1.5, inset: 2mm, stroke: 0.45pt,
  align(center + horizon, text(size: 9pt, style: "italic", name)),
)
