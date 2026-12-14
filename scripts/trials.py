"""Build the A5 Trial proof with Pandoc, ImageMagick and Python Typst."""
import json
import re
import subprocess
from collections import Counter
from pathlib import Path

import typst

root = Path(__file__).resolve().parents[1]
build = root / 'build'
layout = json.loads((root / 'templates/trials.json').read_text())
marker = 'TRIALPAGEBOUNDARY'


def sections(slug, plan):
    folder = root / 'trials' / slug
    source = (folder / 'index.md').read_text()
    for target in re.findall(r'\]\(([^)]+)\)', source):
        if '://' not in target and not (folder / target.split('#')[0]).exists():
            raise ValueError(f'{slug}: missing {target}')
    expected = Counter(p.name for p in folder.glob('*.png'))
    used = Counter(card for _, *cards in plan for card in cards)
    if expected != used:
        raise ValueError(f'{slug}: missing {expected-used}, unexpected {used-expected}')
    starts = []
    for prefix, *_ in plan:
        hits = list(re.finditer('^' + re.escape(prefix), source, re.M))
        if len(hits) != 1:
            raise ValueError(f'{slug}: ambiguous or missing page start {prefix}')
        starts.append(hits[0].start())
    assert starts == sorted(set(starts)) and starts[0] == 0
    for start, end in zip(starts, starts[1:] + [len(source)]):
        text = source[start:end].strip()
        text = re.sub(r'^\[[^\]]+ card\]\([^)]+\.png\)$', '', text, flags=re.M)
        text = re.sub(r'\[([^\]]+)\]\((?!https?://)[^)]+\)', r'\1', text)
        yield text.strip()


def card_path(slug, name):
    original = root / 'trials' / slug / name
    output = build / 'trial-proof' / slug / (original.stem + '.jpg')
    output.parent.mkdir(parents=True, exist_ok=True)
    if not output.exists() or output.stat().st_mtime < original.stat().st_mtime:
        subprocess.run(['magick', original, '-resize', '660x990>', '-background',
                        'white', '-alpha', 'remove', '-strip', '-quality', '83', output], check=True)
    return '/' + output.relative_to(root).as_posix()


def convert(chunks):
    result = subprocess.run(['pandoc', '-f', 'gfm', '-t', 'typst', '--wrap=none'],
                            input=('\n\n'+marker+'\n\n').join(chunks),
                            capture_output=True, text=True, check=True).stdout
    result = result.replace("#horizontalrule", "")
    result = re.sub(r'^<[^>]+>\n', '', result, flags=re.M)
    result = re.sub(r'#figure\(\s*align\(center\)\[(#table\(.*?\n  \))\]\s*, kind: table\s*\)',
                    r'\1', result, flags=re.S)
    return iter(s.strip() for s in result.split(marker))


def prepare():
    chunks, pages = [], []
    for slug, plan in layout.items():
        for text, (_, *names) in zip(sections(slug, plan), plan, strict=True):
            cards = [card_path(slug, name) for name in names]
            title = re.match(r'^#{1,4} .+\n', text)
            chunks.append(title[0].strip() if title else '')
            body = text[title.end():].strip() if title else text
            # Keep the first paragraphs alongside a single illustration.
            parts = re.split(r'\n\n+', body)
            cut = 0
            if len(cards) == 1:
                for i, part in enumerate(parts):
                    if part.startswith('|'):
                        break
                    if len(' '.join(parts[:i+1]).split()) > 90 and i and not part.startswith('- '):
                        break
                    if not part.startswith('#') and not part.endswith((':**', ':*', ':')):
                        cut = i+1
            chunks.extend(('\n\n'.join(parts[:cut]), '\n\n'.join(parts[cut:])))
            pages.append((slug, cards))
    converted = convert(chunks)
    code = ['#import "/templates/trials.typ": booklet, spread', '#show: booklet']
    for slug, plan in layout.items():
        code.append(f'#let trial-{slug} = [')
        for _ in plan:
            key, cards = pages.pop(0)
            assert slug == key
            title, lead, body = (next(converted) for _ in range(3))
            paths = ''.join(json.dumps(path) + ',' for path in cards)
            code.append(f'#spread(({paths}), [\n{title}\n], [\n{lead}\n], [\n{body}\n])')
        code.append(']')
    assert next(converted, None) is None
    code.append('#let entries = (' + ''.join(f'"{s}": trial-{s},' for s in layout) + ')')
    code.append('#let order = yaml("/book.yaml").trials')
    code.append('#assert(order.sorted() == entries.keys().sorted(), message: "Check trial order")')
    code.append('#for slug in order { entries.at(slug) }')
    source = build / 'trials.typ'
    source.write_text('\n'.join(code))
    return source


def main():
    source = prepare()
    typst.compile(str(source), root=str(root), output=str(build / 'trials.pdf'), pdf_tags=False)


if __name__ == '__main__':
    main()
