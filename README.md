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

For Katya's portrait, add `characters/katya/card.png` or `card.jpg`. For inventory artwork, replace the character's entry in `inventory_placeholders` with an entry in `inventory_cards` in `book.yaml`. List the filenames in inventory order relative to the character's inventory directory. Paths starting with a slash refer to the project root.
