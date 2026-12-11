# Route A: you already use ChatGPT or Claude (or both)

For: chats and projects in the browser or app, maybe one project per client, used for real work.

1. Ask: "Do you want to bring what is in there, or start fresh?" If fresh, say once that bringing it saves questions. Accept a no and go to route B.
2. In ONE question, ask which AIs they use and the names of any projects in each. Never ask about projects again later. Rank the projects by how active they are. More than 5: take the 3 most active today, the rest later this week.
3. For each AI: the owner pastes `handoff-prompt.md` into a NEW chat first (its memory of them), then into each chosen project. One answer per run.
4. Save each answer in `~/business/data/import/` as `about-me-from-<ai>.md` or `project-<name>.md`. Check it ends with `END OF HANDOFF`. If not, it was cut off: ask them to say "continue" in that chat.
5. If the owner uses two AIs and they disagree on a fact, ask which is right. One fact lives in one place.
6. Read every handoff. Propose one folder per client or project under `clients/`, each with `STATUS.md`, `DECISIONS.md` and `OPEN-ITEMS.md`, filled from the handoff. Show the folder list. Create nothing until the owner says "go".

Then back to the step README, Part 3. The interview asks only what the handoffs left open.
