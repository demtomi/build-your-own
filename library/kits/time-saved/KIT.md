# Time saved kit

Every step that builds something that runs points here. This is the only place the ledger rules live. Do not copy them into other files.

The ledger shows the owner, in numbers, what their system saves. It is also proof they can post. Keep it honest. A small true number beats a big guess.

## Files

| File | What it is |
|---|---|
| `~/business/_system/time-saved-settings.md` | The owner's hourly value and currency. Read it every time you write a money figure. |
| `~/business/_system/time-saved.csv` | The ledger. One row per use. Append only. |
| `~/business/_system/time-saved.html` | The "Time saved" page, rebuilt from the ledger. Never edit it by hand. |
| `~/business/_system/kits/time-saved/template.html` | The page template. Never change it for one member. |

## The settings file

Written in step 00b, Part 1 and Part 5. Three lines:

```text
Hourly value: 40
Currency: USD
How chosen: the owner's own rate
```

If the owner did not know, "How chosen" says how the number was made, for example: `yearly take-home 80,000 divided by 2,000 hours`. If the owner changes the value later, update this file and keep the old rows as they are. Old rows keep the value they were written with.

## The ledger

The first line of `time-saved.csv` is exactly:

```text
date,process,kind,minutes_before,minutes_before_source,minutes_after,minutes_saved,money_saved,note
```

| Column | Rule |
|---|---|
| `date` | YYYY-MM-DD. |
| `process` | The process name from the map, short, with the same spelling every time. For a tool built from one job on the map, use the job name. No commas. |
| `kind` | `real` or `test`. See "Real or test". |
| `minutes_before` | Minutes one use of this work took before the system. See "The baseline". |
| `minutes_before_source` | `timed` if the owner timed it with a clock. `estimated` if it is the owner's guess. Nothing else. |
| `minutes_after` | Minutes one use takes now: the run time plus the owner's own minutes (review, approval). See "The owner's minutes". |
| `minutes_saved` | `minutes_before` minus `minutes_after`. Write a negative number if that is the truth. Never round up or floor it. |
| `money_saved` | `minutes_saved` divided by 60, times the hourly value from the settings file. Two decimals. |
| `note` | Start with `input=<short name or id of what was processed>`. Add anything short after it. If the note has a comma, put the whole note in double quotes. |

## Real or test

- `real`: the owner, or the system on its own, did the owner's actual work with it.
- `test`: you ran it while building it, checking it, or breaking it on purpose. Anything you ran before the owner relied on it is a test.
- When you cannot tell, ask the owner in one question. Do not guess `real`.
- Write test rows too. They are excluded from every total on the page.

## One use counts once

A use is one run of the process on one input. Before you append a real row, look for a real row with the same `date`, the same `process` and the same `input=` in the note. If it exists, do not append. Say "already counted" in one line.

## The baseline

`minutes_before` is the time the work takes today, without the system.

- Step 01 records it for the mapped process in `PROCESS-MAP.md`, on the `Time today` line. The owner's guess is `estimated`. One real run timed by the owner with a clock is `timed`.
- A tool that replaces the whole process uses that number.
- A tool that replaces only part of it, or work that is not on the map (a brief, a paid tool's job, the audit check), needs its own baseline. Ask the owner for their best guess (`estimated`), then ask them to time one real go with a clock (`timed`). Write both in the build step's notes in `DECISIONS.md`.
- Use the timed number once it exists. Until then use the estimate and write `estimated`.
- Public proof uses timed numbers only, because owners' guesses run high. Tell the owner that in one line when you record a baseline.

## The owner's minutes

The owner's time counts. After the first 3 real uses of a process:

1. Ask once: "How many minutes of your own time does each use take, for review and approval?"
2. Use their answer as the average. Add it to `minutes_after` for every real row of that process from now on.
3. Fix the first 3 rows of that process the same way, so early rows are not flattering. Recompute `minutes_saved` and `money_saved` for them and add `owner minutes added after 3 uses` to their notes. Say you did it.
4. Ask again only if the owner says the work changed.

Before the third use, `minutes_after` is the run time alone.

## Writing a row

Do this every time something real or test runs, in this order:

1. Read the settings file. Read the last 5 lines of the ledger.
2. Check the "one use counts once" rule.
3. Append the row. Show the row to the owner in one line.
4. Rebuild the page (below). Show the owner the totals line.

Things that run on their own (the brief, a tool that is online) leave a line in `~/business/_system/logs/` or in their host's logs. At the start of a session and in `/end-of-day`, find real uses since the last ledger row for that process and append the missing rows. If a use is not in any log, ask the owner "how many times did you use <tool> today?" and write that many rows, one per input where you can tell the inputs apart.

## Rebuilding the page

`time-saved.html` is one self-contained file. It shows totals (hours and money saved, per process and overall, real rows only) and a tab with every real use. It reads the ledger from a block inside the file.

First time: copy `~/business/_system/kits/time-saved/template.html` to `~/business/_system/time-saved.html`. Then replace `__CURRENCY__` and `__HOURLY__` with the values from the settings file.

Every rebuild:

1. Read `time-saved.csv`.
2. In `time-saved.html`, replace everything between the lines `<!-- LEDGER START -->` and `<!-- LEDGER END -->` with the full text of the CSV. Replace every `</` inside the CSV with `<\/`.
3. If the edit does not match, copy the template again and fill it as above. Do not hand-edit the page in any other place.
4. Open the page for the owner the first time. After that, tell them where it is.

Check: the totals on the page equal a count you make yourself from the CSV. Count the `real` rows, add their `minutes_saved`, and show both numbers. If they differ, the page is wrong. Fix it before you say it is done.

## What the page must never do

- Count a `test` row in any total.
- Round the numbers up. Show hours to one decimal.
- Show a customer name. Process names and `input=` ids only.
- Hide that a row uses an estimated baseline. The page marks it.

## Posting the page

Posting the Time saved page in the Wins channel of the community is how the owner opens each next step. At the end of a step, open the page for the owner and tell them to take a screenshot of it and post it with one line on what they built. Before the first real use, the page says "No real uses yet". In that case post what the step's README names instead.
