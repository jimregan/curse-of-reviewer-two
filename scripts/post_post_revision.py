import json
from pathlib import Path

import typst

root = Path(__file__).resolve().parents[1]
directory = 'expansions/major-revisions/post-post-revision/anna'
source = root / directory
name, description, signature = (source / 'index.md').read_text().strip().split('\n\n')
_, _, x, y, w, h = json.loads((source / 'layout.yaml').read_text().split(':', 1)[1])
typst.compile(str(root / 'templates/inscription.typ'), root=str(root),
              sys_inputs=dict(photo=f'/{directory}/message.jpg', viewport=json.dumps([w,h,-x,-y,0])),
              output=str(root / 'build/anna-letter.png'), format='png', ppi=72)
reply = dict(greeting=name[2:], message=description, signature=signature, notes=[], letter=False, inscription='/build/anna-letter.png',
             cards=[f'/{directory}/{card}.png' for card in ('card', 'no-doubt', 'the-last-spot', 'inspiring')])
typst.compile(str(root / 'templates/post-post-revision.typ'), root=str(root),
              sys_inputs=dict(title='Post-post revision — Anna', individual='true', only_b='true',
                              replies=json.dumps([reply])),
              output=str(root / 'build/post-post-revision-anna.pdf'))
