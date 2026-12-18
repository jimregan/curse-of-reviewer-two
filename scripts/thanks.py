"""Build the Major Revisions acknowledgements appendix and its separate duplex sheets."""
import json
from pathlib import Path

import typst

from print_cards import ROOT, OUT, print_copy, cover_path


def prepare():
    OUT.mkdir(exist_ok=True)
    base = ROOT / 'expansions/major-revisions'
    folder = base / 'appendix/thanks-for-the-thanks'
    config = typst.query(b'#metadata(yaml("/expansions/major-revisions/book.yaml").appendix) <order>',
                         '<order>', root=str(ROOT))
    appendix = json.loads(config)[0]['value']
    names = appendix[folder.name]
    title, quote, credit = (folder / 'index.md').read_text().strip().split('\n\n')
    groups = []
    fronts = []
    for name in names:
        directory = ROOT / 'retreat/jim/cards' if name == 'Jim' else folder / name.lower()
        cards = sorted(directory.glob('*.png'))
        if not 3 <= len(cards) <= 5:
            raise ValueError(f'Check the cards in {directory}')
        paths = [print_copy(card) for card in cards]
        groups.append(dict(name=name, cards=paths))
        fronts.extend(paths)
    reply = base / 'appendix/for-ambika'
    replies = []
    sheets = fronts + [""] * (-len(fronts) % 4)
    for entry in appendix[reply.name]:
        directory = reply / entry['directory']
        greeting, *parts = (directory / 'index.md').read_text().strip().split('\n\n')
        cards = [print_copy(directory / name) for name in entry['cards']]
        if len(cards) > 1 or entry.get('new_sheet'):
            sheets.extend([""] * (-len(sheets) % 4))
        if entry.get('photograph'):
            sheets.extend(dict(photo=path) for path in cards)
        else:
            sheets.extend(cards)
        if entry.get('standalone'):
            if len(cards) != 1:
                raise ValueError(f'Expected one standalone card in {directory}')
            if entry.get('companion'):
                extra = {}
                if entry.get('closing_photo'):
                    extra = dict(closing_photo=print_copy(directory / entry['closing_photo']),
                                 closing_alt=parts[1])
                replies.append(dict(**extra, cards=cards, alt=greeting.removeprefix('# '),
                                    companion=print_copy(directory / entry['companion']),
                                    companion_alt=parts[0]))
                continue
            replies.append(dict(standalone=True, cards=cards, photograph=entry.get('photograph', False),
                                alt=' '.join([greeting.removeprefix('# '), *parts])))
            continue
        letter = entry.get('letter')
        count = len(parts) - 1 if letter else entry.get('paragraphs', 1)
        message = '\n\n'.join(parts[:count])
        signature, *notes = parts[count:]
        photo = directory / letter if letter else ROOT / 'references/expansion' / entry.get('photo', '')
        if letter and not photo.is_file():
            raise FileNotFoundError(photo)
        inscription = ''
        if photo.is_file():
            viewport = OUT / (directory.name + '-letter.png' if letter else photo.stem + '.png')
            typst.compile(str(ROOT / 'templates/inscription.typ'), root=str(ROOT),
                          sys_inputs=dict(photo='/' + photo.relative_to(ROOT).as_posix(),
                                          viewport=json.dumps(entry['viewport'])),
                          output=str(viewport), format='png', ppi=72)
            inscription = '/build/' + viewport.name
        replies.append(dict(greeting=greeting.removeprefix('# '), message=message,
                            signature=signature, letter=bool(letter), notes=notes, inscription=inscription, cards=cards))
    inputs = dict(replies=json.dumps(replies), only_b='false',
                  title=title.removeprefix('# '), quote=quote, credit=credit,
                  groups=json.dumps(groups))
    sheets.append(print_copy(base / 'story/the-candidate/card.png'))
    return inputs, sheets


def deck_inputs(sheets):
    return dict(side='2', cover=cover_path('major-revisions'), fronts=json.dumps(sheets))


def main():
    inputs, sheets = prepare()
    for template, suffix, data in [
        ('thanks', '', inputs),
        ('print-cards', '-cards-large', deck_inputs(sheets)),
    ]:
        typst.compile(str(ROOT / f'templates/{template}.typ'), root=str(ROOT),
                      sys_inputs=data, output=str(OUT / f'thanks-for-the-thanks{suffix}.pdf'), pdf_tags=False)
    typst.compile(str(ROOT / 'templates/thanks.typ'), root=str(ROOT),
                  sys_inputs=dict(inputs, only_b='true'), output=str(OUT / 'appendix-b.pdf'),
                  pdf_tags=False)
    print(f"{len(json.loads(inputs['groups']))} acknowledgements, "
          f"{len(json.loads(inputs['replies']))} replies, {sum(map(bool, sheets))} cards")


if __name__ == '__main__':
    main()
