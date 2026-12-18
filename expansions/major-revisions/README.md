# Major Revisions

An expansion for *The Defence — The Curse of Reviewer 2*. Use the original opening, clues and final Defence. The rules reference is on page 2 and the DM guide on page 5. The Retreat takes one Trial slot. Save the hat until the thesis has been approved.

The main roster closes with Martina and Julia. Future contributions go in Appendix B. The Globen omen belongs to the gameplay deck.

## Building the edition

From the repository root, use the project's Python environment with Typst installed, plus Pandoc and ImageMagick on the path.

```sh
build/venv/bin/python scripts/major_revisions.py --appendix-update
```

Use `--appendix-update` for the integrated book and large keepsake deck, or `--all` for every output. Omit both flags for the integrated book, bestiary and handout only. The builder reads the base rules from `story/rules.md`, the section order and card lists from this directory's `book.yaml`, and the two programmes directly from the Last Bus table. Edit the Markdown sources and Typst templates, then rebuild.

## Printing

| File under build/ | Format | Contents |
| --- | --- | --- |
| major-revisions.pdf | A5, 124 pages including covers | Complete expansion with both appendices |
| major-revisions-cards-large.pdf | A4, 35 duplex sheets | 31 character sets, six monsters, five Retreat cards, the Globen omen and the hat |
| retreat-handout.pdf | A4, one side | Cut apart the programmes and contract before the session |
| thanks-for-the-thanks-cards-large.pdf | A4, 20 duplex sheets | 72 keepsakes including The Candidate, with intentional empty positions |

Print the decks at actual size, flipping on the long edge. Check alignment on one sheet before running the rest. The card fronts measure 90 × 135 mm. The A5 book is in reading order. For an A4 folded copy, use booklet imposition once.

The standalone proofs are `major-revisions-characters.pdf`, `major-revisions-bestiary.pdf`, `major-revisions-trials.pdf`, `thanks-for-the-thanks.pdf` and `appendix-b.pdf`. The trials proof includes its own contents page. The sheet register is `major-revisions-cards-large.csv`.

## Artwork and private material

The expansion cover uses the later portraits from `cover-source.png` with revised ribbons. The original game uses the first edition of `/cover.png`. Both books use the same back cover. Jim's five keepsakes share their source files with the personal slide in `retreat/jim/cards/`.

Local handwriting photographs in `references/expansion/` are optional and ignored by Git. When present, the appendix includes the cropped inscriptions alongside the transcriptions. Without the photographs, the transcriptions and cards still print. Check which edition you intend to share. Generated PDFs and image caches stay local.

## Review notes

The character stats and monster thresholds have been checked against the cards. Ľuboš and Ruben both have a move called *Read the Room*. Their effects differ. The broad NPC moves and the timing of the Retreat still warrant a table test.
