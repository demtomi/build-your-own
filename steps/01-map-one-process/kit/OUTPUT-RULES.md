# Output rules

The map is two files in the owner's process folder: `PROCESS-MAP.md` and `PROCESS-MAP.html`. The `.md` is the master. The `.html` is a picture of it.

## The text map: `PROCESS-MAP.md`

### Shape

- The whole map fits on one screen. About 40 lines at most. If it does not, cut.
- One line per step. Format:

  `N. Verb object | who | tool | minutes | mark`

- Then, in this order and nothing else: name, trigger, result, time today, steps, decisions (one line each: question, rule), exceptions (one line each: what, how often, what happens), data sources (one line each: where it lives, how to reach it, read or write), total minutes per run.
- Time today is one line: `Time today: estimated N min | timed N min (YYYY-MM-DD)`. The estimate is the owner's guess for one whole run. The timed number is one real run the owner timed with a clock. Until that run happens, write `timed: not yet`.
- Plain words. No headings beyond the section names. No paragraphs. No essays.
- Dates as YYYY-MM-DD. The map carries the date it was verified and the line `Verified by the owner: yes` only after the owner says so.

### Do not

- Do not explain the method inside the map.
- Do not add steps that did not happen.
- Do not round every number to a multiple of 5 to look neat. Use what the owner said.

## The picture: `PROCESS-MAP.html`

Written from `PROCESS-MAP.md`. Never from memory, never from anything the map does not say.

### Build it

1. Copy `PROCESS-MAP-TEMPLATE.html` from this kit to `PROCESS-MAP.html` in the same folder as the map.
2. Replace the example content in it with the map's content. Keep the template's styling and structure.
3. One file. No links to other files, no pictures to download, no web fonts. It must work with no internet.

### What it shows

- Top: the name, the date, `Verified by the owner: yes` or `Draft, not verified`, the trigger and the result.
- Time today: the estimated and the timed number, side by side. Show `timed: not yet` when there is none.
- The flow: one card per step, in order, joined by arrows. Each card shows the number, the verb and object, who does it, the tool, the minutes and the mark (`keep`, `automate`, `remove`).
- Hand-offs: when two steps in a row have different people (or "system"), show a hand-off marker on the arrow between them: `owner to system`.
- Problem flags: put a flag on a step when an exception in the map happens at that step, when the step is marked `unsure`, or when it is marked `remove`. Show the reason on the card in a few words.
- Below the flow: decisions (question and rule), exceptions, data sources and the total minutes per run, copied from the map.
- Add up the minutes on the cards. They must equal the map's total.

### Keep it in step

Whenever `PROCESS-MAP.md` changes, rebuild `PROCESS-MAP.html` in the same turn. A correction, a new mark, a verification, a new time number: all of them. Never leave the two out of step. If they ever differ, the `.md` is right and the `.html` is rebuilt from it.

### Open it for the owner

Open the page in the owner's browser (Mac: `open <path>`, Windows: `start <path>`) at the draft, and again when the owner has verified the map. Tell the owner the file name and where it lives.

### Check

The card count equals the number of steps in the map, and the minutes on the cards add up to the map's total. Show both numbers.
