#import "/templates/story.typ": guide
#guide((
"bestiary-and-locations": [
= Bestiary and locations
These are shared building blocks, so the Trials feel like one world. Each monster has a difficulty and a number of successes needed. Read-aloud text and complications are on its own page.

#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Monster], [Difficulty], [Successes], [Where it fits the story],),
    table.hline(),
    [Passive-Aggressive Kitchen Note], [15], [2], [Act 1 warm-up],
    [Formatting Gremlins], [15], [3], [Any Trial],
    [The Printer Mimic], [15], [2], [Guarding the Final PDF],
    [Ethics Board Hydra], [18], [3], [Any Trial],
    [The eISP], [18], [3], [Graduate Office; clue 3],
    [The Conference Vampire], [15], [2], [Any Trial],
    [The Meeting That Could Have Been an Email], [15], [2], [Any Trial],
    [The Missing Supervisor], [15], [2], [Clue 2],
    [Creepy Furhat], [15], [2], [The Lab],
    [The Lurking Deadline], [15], [2], [Ambush if the party dawdles],
    [Reviewer 2], [15], [3], [The Defence],
    [The Deadline], [Can\'t be beaten], [None], [The clock between Trials],
  )

#strong[Locations] for Trials to use or invent alongside:

- #strong[The Library Labyrinth.] Shelves rearrange themselves; the silence is enforced by a Librarian Lich.
- #strong[The Server Room.] Freezing cold, deafening fans, and a sysadmin who must be appeased with offerings.
- #strong[The Graduate Office.] Open only between 10:00 and 10:15 on alternate Tuesdays.
- #strong[The Conference Hotel.] Endless poster sessions; the free buffet is a trap.
- #strong[The Lab.] Equipment that only works for one person, who is on holiday.
],
"clues": [
= Between Trials: the clues
After each Trial, run a short interlude of about 5 minutes. Give the clues in this order, whichever Trial just finished; the clue simply turns up in that Trial\'s location. With only two Trials, give clues 2 and 3 together.

+ #strong[The pen.] The red pen from the kitchen is engraved \"B.T., 1995\" and \"MAJOR REVISIONS\". Whoever holds it hears whispered review comments about their own work.
+ #strong[The draft.] A yellowed, unfinished thesis, every page covered in red ink in the same handwriting. The acknowledgements page is blank. If a Trial features the Missing Supervisor, the draft is in their empty office: they were Barnaby\'s supervisor too, and vanished the week before his defence.
+ #strong[The eISP.] In the Graduate Office, or wherever the eISP is fought, the party finds Barnaby Thorne\'s Individual Study Plan, returned for revision every year since 1995. The newest comment is in fresh red ink: \"Neither will she.\"

== The Deadline (a clock)
The Deadline is a dragon that can\'t be fought, only outrun. Each interlude, describe it getting closer: first a distant roar, then the lights flickering as it circles the building, then its shadow passing over the windows. It sets the pace and gives the DM a reason to hurry any scene that drags. If the party dawdles, one of its offspring, a Lurking Deadline (difficulty 15, 2 successes), ambushes them.
],
"epilogue": [
= Artefacts and questions
#strong[Artefact powers.] Each Artefact can be spent once. Use the power given in the Trial that awarded it. If the party brought any of the original three, use these powers.

- #strong[The Signed Form] ends a round of bureaucratic questioning instantly.
- #strong[The Final PDF] lets a player cite a page and auto-succeed.
- #strong[The Coffee of Clarity] clears all Stress from one character.

#strong[Spare Opponent questions:]

- \"Could you justify your choice of method over the obvious alternative?\"
- \"How does this generalise beyond your dataset?\"
- \"I notice you don\'t cite my 1997 paper.\"
- \"If you started over today, what would you do differently?\"
- \"Please explain Figure 4.3. Slowly.\"

== Epilogue (read aloud, after Doubt reaches 0)
#quote(block: true)[
The red pen cracks in two. Warmth floods back into Ambika\'s throat, and the whole hall turns to her for the last word.
]

Ambika says the last line herself. Then the Chair announces that the thesis is approved, the Deadline lands outside and is revealed to be quite small and quite tired, and, if they won him over, Barnaby Thorne is invited to the party. A small note appears on the Hall doors: \"Thank you! :)\" This is the moment for real cards, toasts or a mock certificate.
],
"final-defence": [
= The Final Defence
The party wins when the Committee\'s #strong[Doubt] drops to 0. It starts at 10, minus 2 for every Artefact the party brought. With three Artefacts, start at #strong[4 Doubt]. The DM plays the Opponent and is encouraged to ask real questions about her own thesis.

== The twist at the Defence (read aloud)
#quote(block: true)[
The doors of the Great Hall swing open. The Opponent is at the lectern. The Committee sits in a row. But there is one chair too many, and in it sits a hooded figure with a red pen, who smiles and says, \"Shall we begin?\"
]

While Reviewer 2 sits on the Committee, every failed answer raises Doubt by 1. Once during the Defence, the party can confront him instead of answering a question:

- #strong[Expose him] (Rigour, difficulty 15, or 10 if they found all three clues): they prove he was never on the Committee, and the Chair has him removed. His Doubt penalty ends.
- #strong[Win him over] (Rhetoric, difficulty 15, or 10 if someone shows him the blank acknowledgements page): they tell him that nobody should go into the Hall alone, and offer him a seat with them. He puts down the pen, his penalty ends, and he lowers Doubt by 2 by asking a kind question.

If they never confront him, he simply leaves in a huff when Doubt reaches 0.

== Each round
+ The Opponent asks a question. Real ones from her thesis work best; there are spares on the next page.
+ One player answers in character, as confidently as they can bluff, then rolls (usually Rigour or Rhetoric).
+ On 10 to 14, Doubt drops by 1. On 15+, it drops by 2. On a natural 20, by 3.
+ On 1 to 9, the answerer ticks a Stress box. Doubt rises by 1 if Reviewer 2 still sits on the Committee. Otherwise it stays put. Another player may jump in with a follow-up, rolling at -2.
],
"opening": [
= The story
The curse was cast by Reviewer 2, who is really Barnaby Thorne, a doctoral student who never finished. The party pieces this together between Trials, then confronts him at the Defence, where he has secretly taken a seat on the Committee. The Trials can run in any order; the story lives in the gaps between them.

== The secret (for the DM only)
In 1995 Barnaby Thorne was due to defend. The night before, his supervisor left, his data corrupted, and none of his friends came. He never walked into the Great Hall. He has haunted the department ever since, all but dissertation, turning into Reviewer 2: hooded, red pen in hand, demanding revisions from everyone who gets further than he did.

He cursed Ambika because she has what he never had: a hall full of friends willing to fight for her. He isn\'t evil, just bitter, and he can be beaten or won over.

== Opening (read aloud)
#quote(block: true)[
It is midnight in the department kitchen. The dishwasher hums. A note on the fridge reads: \"WHOEVER KEEPS TAKING MY MUG: I KNOW.\" Tomorrow at dawn, Ambika defends her thesis. Tonight, she opens her mouth to rehearse her opening slide, and nothing comes out. On the table, where no one put it, lies a single red pen.
]

After introductions, the Passive-Aggressive Kitchen Note on the fridge comes to life (difficulty 15, 2 successes). It is a warm-up fight that teaches everyone the rules before anything is at stake. Once it sighs \"Thank you! :)\", the Dean sweeps in, robes askew, and explains the curse and the proxy rule.

#quote(block: true)[
\"A voiceless candidate may be defended by proxy, but only if three Artefacts are laid before the doors of the Great Hall by dawn. The Opponent arrives at first light. And the Deadline is already awake.\"
]
],
"premise": [
= Premise and tone
On the eve of her defence, Ambika has been struck by the Curse of Reviewer 2: she has lost her voice. Her friends must fight their way across the realm of KTH, gather what the Defence requires, and then defend her thesis on her behalf.

Ambika is the DM, so she plays the Opponent, the Committee and every monster, and gets to grill her friends about her own thesis. The players are the friends, played as heroic caricatures of themselves.

#strong[The quest.] The Dean (or Head of Department, as a pompous wizard) tells the party that a defence can proceed with a proxy only if three Artefacts are presented at the door of the Great Hall by dawn. Each Trial yields one Artefact. Use the Artefacts awarded by the chosen Trials. The original three examples are:

- #strong[The Signed Form], guarded by the Graduate Office.
- #strong[The Final PDF], trapped somewhere in the Printer\'s lair.
- #strong[The Coffee of Clarity], from the last working machine in the building.

#strong[Tone.] Affectionate, silly, full of in-jokes. Every caricature should be something the person would laugh at and be secretly proud of. The thesis itself is always treated as heroic and important; the bureaucracy around it is the enemy.
],
"rules": [
= Rules (the whole system)
One d20 per player is all the equipment needed. The rules are deliberately small so non-players can learn them in five minutes.

#strong[Stats.] Every character has three stats, and splits 4 points between them (each 0 to 3):

#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Stat], [Used for],),
    table.hline(),
    [Rigour], [Logic, evidence, spotting flaws, technical work],
    [Rhetoric], [Persuading, bluffing, networking, presenting],
    [Resourcefulness], [Improvising, sneaking, finding things, surviving on no sleep],
  )

#strong[Rolling.] When the outcome is uncertain, roll d20 + the relevant stat. Add +2 if the character\'s Speciality clearly applies.

#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Total], [Result],),
    table.hline(),
    [1 to 9], [It goes wrong, and the DM adds a complication],
    [10 to 14], [Success, at a cost or with a catch],
    [15+], [Clean success, and the player narrates the flourish],
    [Natural 20], [\"Accepted without revisions\": something extra good happens],
  )

#strong[Stress.] Each character has 3 Stress boxes. A failed roll in danger ticks one. With all three ticked, the character goes #strong[On Sabbatical] and sits out the rest of the scene, returning refreshed at the next one.

#strong[Signature Move.] Each character has one special ability, usable once per evening, that automatically succeeds at something in their wheelhouse.

#strong[Flaw.] Each character has one comic weakness. When the DM invokes it and the player plays along, the player earns a #strong[Citation] token. Spend a Citation to reroll any die, or hand it to another player.

#strong[The DM\'s golden rule.] If a player does something funny and in character, let it work.
],
"running-the-evening": [
= Running the evening
Allow three and a half hours. The acts and break take 2 hours 50 minutes, plus 10--15 minutes for clues. That leaves 25--30 minutes for choosing Trials and any delays. The party chooses two or three Trials in any order. The rest become rumours they hear about.

#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Part], [Time], [What happens],),
    table.hline(),
    [Act 1: The Curse], [20 min], [Introductions, the curse, the Dean\'s quest],
    [Act 2: The Trials], [2 x 45 min, or 3 x 30 min], [Contributed missions, each ending in an Artefact],
    [Break], [15 min], [Snacks; the DM checks which Artefacts were won],
    [Act 3: The Defence], [45 min], [The finale],
  )

#strong[Act 1: The Curse.] Open in the department kitchen at midnight, under a passive-aggressive note about mugs. Each player introduces their character in one sentence and reads out their catchphrase if they have one. Ambika appears (the DM can mime, or write on a whiteboard) and shows her voice is gone. The Dean bursts in, explains the proxy rule and the three Artefacts, and warns that the Opponent arrives at dawn.

#strong[Act 2: The Trials.] Each Trial is self-contained. Each one should spotlight at least one character, so share them out so everyone gets a moment.

#strong[Between Trials.] Allow about five minutes after each Trial for a clue and the approach of the Deadline. With two Trials, give the second and third clues together.

#strong[Playing two Trials?] A passing postdoc delivers the missing third Artefact. If time is tight, skip the break chat and go straight to the Defence.
],
))