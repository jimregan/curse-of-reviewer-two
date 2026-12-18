"""Build the A5 expansion from the same sources as the standalone sections."""
import argparse
import json
import subprocess
import sys

import typst

import characters
import thanks
import trials
from build import ROOT, OUT, illustrations
from print_cards import cover_path

NAME = "major-revisions"
BASE = ROOT / "expansions" / NAME


def handouts():
    source = (BASE / "trials/retreat/index.md").read_text()
    table = source.split("## Scene III", 1)[1].split("\n\n")
    rows = next(block for block in table if block.startswith("|"))
    cells = [[s.strip() for s in row.strip("|").split("|")] for row in rows.splitlines()]
    programmes = [[s for s in column if s] for column in zip(cells[0], *cells[2:], strict=True)]
    if len(programmes) != 2:
        raise ValueError("The Last Bus needs two programmes")
    typst.compile(str(ROOT / "templates/retreat-handout.typ"), root=str(ROOT),
                  sys_inputs={"programmes": json.dumps(programmes)},
                  output=str(OUT / "retreat-handout.pdf"), pdf_tags=False)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--appendix-update", action="store_true", help="Build just the book and keepsake deck")
    mode.add_argument("--all", action="store_true", help="Also rebuild standalone sections and decks")
    args = parser.parse_args()
    OUT.mkdir(exist_ok=True)
    inputs, sheets = thanks.prepare()
    trials.prepare(NAME)
    guide = (BASE / "story/guide.md").read_text()
    rules = (ROOT / "story/rules.md").read_text()
    for part, body in zip(("guide", "rules"), trials.convert([guide, rules]), strict=True):
        (OUT / f"{NAME}-{part}.typ").write_text(body)
    if not args.appendix_update:
        handouts()
    profiles = {p.parent.name: characters.profile(p.parent)
                for p in (BASE / "characters").glob("*/index.md")}
    for slug, profile in profiles.items():
        if sum(map(int, profile["stats"])) != 4 or not profile["card"]:
            raise ValueError(f"Check stats and artwork for {slug}")
    images = illustrations(BASE)
    inputs.update(base=f"/expansions/{NAME}", full="true", cover=cover_path(NAME),
                  profiles=json.dumps(profiles), images=json.dumps(images))
    outputs = [(NAME, NAME, inputs)]
    if args.appendix_update:
        outputs.append(("print-cards", "thanks-for-the-thanks-cards-large", thanks.deck_inputs(sheets)))
    else:
        outputs.append(("bestiary", NAME + "-bestiary", inputs))
    for template, name, data in outputs:
        path = OUT / (name + ".pdf")
        pdf = typst.compile(str(ROOT / f"templates/{template}.typ"), root=str(ROOT),
                            sys_inputs=data, pdf_tags=False)
        path.write_bytes(pdf)
        print(path)
    if args.all:
        for script, extra in [("characters", []), ("trials", []), ("print_cards", ["--large"]), ("thanks", [])]:
            options = [] if script == "thanks" else ["--expansion", NAME]
            subprocess.run([sys.executable, str(ROOT / f"scripts/{script}.py"), *extra, *options], check=True)


if __name__ == "__main__":
    main()
