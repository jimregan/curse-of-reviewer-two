"""Run with Python and the typst package to build the character proof."""
import argparse
import json
import re
from pathlib import Path

import typst

root = Path(__file__).resolve().parents[1]


def profile(folder):
    source = folder / 'index.md'
    if not source.exists():
        source = folder / 'card-transcript.md'
    text = source.read_text().split("The booklet version expands")[0].strip()
    text = re.sub(r'\[([^]]+)\]\([^)]+\)', r'\1', text)
    text = text[re.search(r"(?m)^#{1,2} ", text).start():]
    title, rest = text.split('\n', 1)
    title = title.strip('# *')
    stats = []
    for name in ('Rigour', 'Rhetoric', 'Resourcefulness'):
        stats.append(re.search(name + r'[\s:*|]+([0-3])', rest).group(1))
    intro, rules = re.split(r'(?m)^(?=(?:\*\*|### )Speciality)', rest, maxsplit=1)
    rules, inventory = re.split(r'(?m)^(?:### )?(?:\*\*)?Inventory[:* ]*\n', rules, maxsplit=1)
    rules = re.sub(r'(?m)^\*\*Stress:\*\* [□ ]+$', '', rules)
    inventory = inventory.split('**Stress')[0].strip()
    rules = re.sub(r'(?m)^### (.*)\n\*\*(.*)\*\*$', r'**\1** \2', rules)
    rules = re.sub(r'(?m)^(\*\*[^*]+\*\*)\n\n', r'\1 ', rules)
    intro = intro.replace('**Read aloud:**  \n', '**Read aloud:** ')
    lead, bio = [], []
    for para in intro.strip().split('\n\n'):
        para = para.removeprefix('### Background\n')
        plain = para.strip('# *')
        if plain.startswith(('Class:', 'Read aloud:', 'Kingpin')):
            lead.append(para)
        elif plain.startswith(('Stats', 'Rigour', 'Rhetoric', 'Resourcefulness', 'Stress', 'Three Stress', '|', 'Description')) or plain in ('Character description', 'Character sheet', 'Character mechanics', 'Lord Ali', 'The Cosmopolitan Bureaucratic Anarchist') or plain.isdigit():
            continue
        else:
            bio.append(para)
    if '**Known Alpine achievements:**' in inventory:
        inventory, achievements = inventory.split('**Known Alpine achievements:**')
        inventory = inventory.strip()
        bio.append('**Known Alpine achievements:**' + achievements)
    if folder.name == 'bram':
        lead.append(bio.pop(0))
        rules, extra = rules.split('**Additional Feature:')
        extra, quotes = extra.split('**Catchphrase')
        rules += '**Catchphrase' + quotes
        bio.append('**Additional Feature:' + extra)
    card = next((name for name in ("card.png", "card.jpg", "card.jpeg")
                 if (folder / name).is_file()), None)
    return dict(card=card, title=title, lead=lead, stats=stats, rules=rules.strip(),
                bio=bio, inventory=inventory)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--expansion', choices=[p.parent.name for p in (root / 'expansions').glob('*/book.yaml')])
    expansion = parser.parse_args().expansion
    base = f'/expansions/{expansion}' if expansion else ''
    name = f'{expansion}-characters.pdf' if expansion else 'characters.pdf'
    data = {folder.name: profile(folder) for folder in (root / base.lstrip('/') / 'characters').iterdir()
            if (folder / 'index.md').exists() or (folder / 'card-transcript.md').exists()}
    (root / 'build').mkdir(exist_ok=True)
    images = {}
    if expansion:
        from print_cards import print_copy
        folder = root / base.lstrip('/') / 'characters'
        images = {'/' + p.relative_to(root).as_posix(): print_copy(p)
                  for p in folder.rglob('*.png')}
    typst.compile(str(root / 'templates/characters.typ'), root=str(root),
                  output=str(root / 'build' / name), pdf_tags=False,
                  sys_inputs={'base': base, 'profiles': json.dumps(data), 'images': json.dumps(images)})
