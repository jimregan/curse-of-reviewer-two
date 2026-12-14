# The Defence

Build the complete A5 booklet from the repository root with Pandoc, ImageMagick 7 and Python 3.10 or later. For a fresh checkout, create the local environment once.

```sh
python3 -m venv build/venv
build/venv/bin/python -m pip install typst==0.15.2
```

Rebuild after editing the manuscript or illustrations.

```sh
build/venv/bin/python scripts/build.py
```

The result is `build/the-defence.pdf` in reading order. Print using the printer's booklet setting for folded sheets. The PDF itself has one A5 page per side.

Edit the Markdown and original artwork in their section directories. The build generates intermediate Typst files and smaller copies of the artwork under `build/`. The section and entry order comes from `book.yaml`. Trial page breaks and card placement use the Markdown prefixes in `templates/trials.json`. Update the corresponding prefix when changing a paragraph that starts a page.

Register inventory artwork under `inventory_cards` in `book.yaml`. List the filenames in inventory order relative to the character's inventory directory. Paths starting with a slash refer to the project root.

## Duplex cards

Save one portrait cover as `cover.png`, `cover.jpg` or `cover.jpeg` at the repository root. Both the booklet and the card sheets use it when rebuilt. Without it, the backs show a temporary title. The large deck fits both faces to the full 90 × 135 mm trim area, stretching artwork where needed. The standard deck retains a 2 mm inset on the backs.

```sh
build/venv/bin/python scripts/print_cards.py
build/venv/bin/python scripts/print_cards.py --large
```

Choose one deck. `build/cards.pdf` gives nine 60 × 90 mm cards per sheet. `build/cards-large.pdf` gives four 90 × 135 mm cards. Each matching CSV lists sheet numbers, PDF page pairs and front positions. Print both pages of a pair to reproduce a particular sheet.

Use A4 portrait, actual size (100%), one PDF page per side, duplex on the long edge. Disable booklet mode and automatic scaling. Test pages 1–2 and check alignment against a light before printing the full run. Use the front trim marks. Each 3 mm gutter takes two cuts. Front artwork is fitted without cropping. Only existing cards are printed.
