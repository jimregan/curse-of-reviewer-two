"""Generate A4 duplex sheets and a sheet-by-sheet card inventory."""
import argparse
import csv
import json
import subprocess
from pathlib import Path

import typst

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build'
FORMATS = ('.png', '.jpg', '.jpeg')


def cover_path(expansion=None):
    if expansion:
        path = ROOT / "expansions" / expansion / "cover.png"
        if path.is_file():
            return "/" + path.relative_to(ROOT).as_posix()
    files = [ROOT / ('cover' + ext) for ext in FORMATS if (ROOT / ('cover' + ext)).is_file()]
    if len(files) > 1:
        raise ValueError('Keep only one cover.png, cover.jpg or cover.jpeg')
    return '/' + files[0].name if files else ''


def deck():
    config = typst.query(b'#metadata(yaml("/book.yaml")) <config>', '<config>', root=str(ROOT))
    book = json.loads(config)[0]['value']
    plan = json.loads((ROOT / 'templates/trials.json').read_text())
    cards = []
    for key in book['sections']:
        for slug in book[key]:
            folder = ROOT / key / slug
            if key == 'characters':
                portraits = [folder / ('card' + ext) for ext in FORMATS
                             if (folder / ('card' + ext)).exists()]
                if len(portraits) != 1:
                    raise ValueError(f'Check character card for {slug}')
                cards.extend(portraits)
                for name in book['inventory_cards'].get(slug, []):
                    base = ROOT if name.startswith('/') else folder / 'inventory'
                    cards.append(base / name.lstrip('/'))
            elif key == 'trials':
                for _, *names in plan[slug]:
                    cards.extend(folder / name for name in names)
            elif key == 'monsters':
                cards.append(folder / 'card.png')
            elif key == 'artefacts':
                path = folder / 'card.png'
                if path not in cards:
                    cards.append(path)
    sources = {p for section in ('characters', 'trials', 'monsters', 'artefacts')
               for p in (ROOT / section).rglob('*') if p.suffix.lower() in FORMATS}
    sources.discard(ROOT / 'monsters/creepy-furhat/scary-furhat.png')
    if len(cards) != len(set(cards)) or sources != set(cards):
        raise ValueError(f'Check duplicate, missing or unregistered cards: {sources ^ set(cards)}')
    return cards


def print_copy(source):
    relative = source.relative_to(ROOT)
    target = OUT / 'print-images' / (relative.as_posix() + '.jpg')
    target.parent.mkdir(exist_ok=True, parents=True)
    if not target.exists() or target.stat().st_mtime < source.stat().st_mtime:
        subprocess.run(['magick', source, '-auto-orient', '-background', 'white',
                        '-alpha', 'remove', '-strip', '-sampling-factor', '4:4:4',
                        '-quality', '90', target], check=True)
    return '/' + target.relative_to(ROOT).as_posix()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--large', action='store_true', help='Four 90 × 135 mm cards per sheet')
    source = parser.add_mutually_exclusive_group()
    source.add_argument('--selection', type=Path, help='Ordered list of project-relative card paths')
    source.add_argument('--expansion', choices=[p.parent.name for p in (ROOT / 'expansions').glob('*/book.yaml')],
                        help='Print only the cards of this expansion')
    args = parser.parse_args()
    side = 2 if args.large else 3
    name = 'cards-large' if args.large else 'cards'
    if args.selection:
        cards = [ROOT / line.strip() for line in args.selection.read_text().splitlines() if line.strip()]
        if not cards or len(cards) != len(set(cards)):
            parser.error('Selection must contain distinct cards')
        for card in cards:
            if not card.resolve().is_relative_to(ROOT) or not card.is_file() or card.suffix.lower() not in FORMATS:
                parser.error(f'Invalid card: {card}')
        name = args.selection.stem + ('-large' if args.large else '')
    elif args.expansion:
        folder = ROOT / 'expansions' / args.expansion
        config = typst.query(b'#metadata(yaml(sys.inputs.path)) <config>', '<config>',
                             root=str(ROOT), sys_inputs={'path': f'/expansions/{args.expansion}/book.yaml'})
        book = json.loads(config)[0]['value']
        cards = []
        for section in ('characters', 'monsters'):
            for slug in book.get(section, []):
                directory = folder / section / slug
                matches = [directory / ('card' + ext) for ext in FORMATS
                           if (directory / ('card' + ext)).is_file()]
                if len(matches) != 1:
                    raise ValueError(f'Expected one card in {directory}')
                cards.append(matches[0])
                if section == 'characters':
                    inventory = directory / 'inventory'
                    items = book.get('inventory_cards', {}).get(slug, [])
                    files = {p.name for p in inventory.glob('*') if p.suffix.lower() in FORMATS}
                    if sorted(files) != sorted(items):
                        raise ValueError(f'Check inventory_cards for {slug} against {inventory}')
                    cards.extend(inventory / item for item in items)
        for slug in book.get('trials', []):
            directory = folder / 'trials' / slug
            items = [item for _, *names in book['trial_pages'][slug] for item in names]
            files = [p.name for p in directory.iterdir() if p.suffix.lower() in FORMATS]
            if sorted(files) != sorted(items):
                raise ValueError(f'Check trial_pages for {slug} against {directory}')
            cards.extend(directory / item for item in items)
        for slug in book.get('omens', []) + book.get('epilogue', []):
            cards.append(folder / 'story' / slug / 'card.png')
        if len(set(cards)) != len(cards):
            raise ValueError(f"Duplicate card path in {args.expansion}")
        name = args.expansion + '-' + name
    else:
        cards = deck()
    cover = cover_path(args.expansion)
    inputs = {'side': str(side), 'cover': cover,
              'fronts': json.dumps([print_copy(p) for p in cards])}
    pdf = typst.compile(str(ROOT / 'templates/print-cards.typ'), root=str(ROOT),
                        sys_inputs=inputs, pdf_tags=False)
    (OUT / (name + '.pdf')).write_bytes(pdf)
    with (OUT / (name + '.csv')).open('w', newline='') as stream:
        writer = csv.writer(stream)
        writer.writerow(['Sheet', 'Front page', 'Back page', 'Row', 'Column', 'Source'])
        for i, card in enumerate(cards):
            sheet, slot = divmod(i, side * side)
            row, col = divmod(slot, side)
            writer.writerow([sheet+1, 2*sheet+1, 2*sheet+2, row+1, col+1, card.relative_to(ROOT)])
    print(f'{len(cards)} cards in {name}.pdf. Back: {cover or "temporary title"}')


if __name__ == '__main__':
    main()
