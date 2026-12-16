"""Compile the complete A5 booklet. Requires Typst for Python, Pandoc and ImageMagick."""
import json
import subprocess
from pathlib import Path

import typst

from print_cards import cover_path
import characters
import story
import trials

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build'


def illustrations(base=ROOT):
    """Cache print-sized copies without touching the source artwork."""
    paths = {}
    for section in ('characters', 'monsters', 'artefacts', '509-as-was'):
        for original in (base / section).rglob('*'):
            if original.suffix.lower() not in ('.png', '.jpeg', '.jpg'):
                continue
            relative = original.relative_to(ROOT)
            output = OUT / 'book-images' / (relative.as_posix() + '.jpg')
            output.parent.mkdir(exist_ok=True, parents=True)
            if not output.exists() or output.stat().st_mtime < original.stat().st_mtime:
                size = '1500x1500>' if section == '509-as-was' else '750x1125>'
                subprocess.run(['magick', original, '-auto-orient', '-resize', size, '-background',
                                'white', '-alpha', 'remove', '-strip', '-quality', '87',
                                output], check=True)
            paths['/' + relative.as_posix()] = '/' + output.relative_to(ROOT).as_posix()
    return paths


def artefacts():
    files = sorted((ROOT / 'artefacts').glob('*/index.md'))
    chunks = []
    code = ['#let items = (']
    for path in files:
        title, body = path.read_text().strip().split('\n', 1)
        chunks.append(body.strip())
        code.append(f'"{path.parent.name}": (title: {json.dumps(title.strip("# *"), ensure_ascii=False)},')
    lines = [code[0]]
    for start, content in zip(code[1:], trials.convert(chunks), strict=True):
        lines.append(start + ' body: [\n' + content + '\n]),')
    (OUT / 'artefacts.typ').write_text('\n'.join(lines + [')']))


def main():
    OUT.mkdir(exist_ok=True)
    story.prepare()
    trials.prepare()
    artefacts()
    profiles = {p.parent.name: characters.profile(p.parent)
                for p in (ROOT / 'characters').glob('*/index.md')}
    inputs = {'full': 'true', 'cover': cover_path(), 'profiles': json.dumps(profiles),
              'images': json.dumps(illustrations())}
    target = OUT / 'the-defence.pdf'
    document = typst.compile(str(ROOT / 'templates/book.typ'), root=str(ROOT),
                             sys_inputs=inputs, pdf_tags=False)
    target.write_bytes(document)
    print(target)


if __name__ == '__main__':
    main()
