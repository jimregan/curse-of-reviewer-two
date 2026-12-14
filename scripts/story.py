"""Build the story proof with Pandoc and Python Typst."""
from pathlib import Path
import typst
from trials import convert

root = Path(__file__).resolve().parents[1]


def main():
    pages = sorted((root / 'story').glob('*.md'))
    parts = convert([p.read_text().strip() for p in pages])
    code = ['#import "/templates/story.typ": guide', '#guide((']
    for path, part in zip(pages, parts, strict=True):
        code.append(f'"{path.stem}": [\n{part}\n],')
    code.append('))')
    target = root / 'build'
    target.mkdir(exist_ok=True)
    source = target / 'story.typ'
    source.write_text('\n'.join(code))
    typst.compile(str(source), root=str(root), output=str(target / 'story.pdf'), pdf_tags=False)


if __name__ == '__main__':
    main()
