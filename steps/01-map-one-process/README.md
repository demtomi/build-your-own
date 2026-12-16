# Step 01: Map one process

**What you get:** a process-mapping kit in your folder (`_system/kits/process-mapping/`) that your AI uses every time you map a process, and `PROCESS-MAP.md` for your first one: trigger, steps, who, tool, time, decisions, exceptions and data sources. Beside it, `PROCESS-MAP.html`: the same map as a picture you open in your browser.

**Done when:** you read the map, it fits on one screen, and you say "this is how it really happens".

**Works right after step 00.** If a folder or file this step names does not exist yet (`_system/`, a working folder, its `STATUS.md` or `DECISIONS.md`), create only what this step needs. If the time-saved kit is not installed yet, skip that line. Step 00b adds it later.

The AI follows the parts below in order. The owner checks each one.

## Part 1. Install the kit

1. Copy the folder `kit/` from this step into `~/business/_system/kits/process-mapping/`. Copy, do not move. The folder holds five files: `METHOD.md`, `INTERVIEW.md`, `OUTPUT-RULES.md`, `EXAMPLE.md` and `PROCESS-MAP-TEMPLATE.html`.
2. Read all five.
3. Say the method back to the owner in 3 lines.

Check: `~/business/_system/kits/process-mapping/` lists the five files, and the 3-line summary matches `METHOD.md`.

## Part 2. Pick the process

1. Find the owner's work week. Look in this order and use the first one that exists: the work-week section of `~/business/BUSINESS-MAP.md`, then `~/business-intake/BUSINESS-MAP.md`, then any hours audit or notes in `~/business/` that list repeat tasks. If none exists, ask the owner: "Which tasks do you repeat every week, and roughly how long does each take?" Do not stop or skip this part because a file is missing.
2. Suggest 3 processes. Each one must repeat every week, follow rules, and cost the owner hours.
3. For each, say in one line why you picked it.
4. The owner picks the one they are most sick of. Do not pick for them.

## Part 3. The owner describes it

Ask the owner to describe the process in plain English, out loud or typed, the way they would explain it to a new hire. No format. Do not interrupt. Do not fix their words.

Then ask one question: "From the moment it starts to the moment it is done, how long does one run take today? Your best guess." Write the number down as the estimate. Tell the owner in one line: your guess is a start, and later you time one real run with a clock. Only timed numbers are ever used as public proof, because guesses run high.

## Part 4. The interview

Follow `INTERVIEW.md` in the kit. Ask only about gaps in what the owner just said. One question at a time. At most 10.

Check: you asked 10 questions or fewer, and none repeated something the owner had already said.

## Part 5. Short draft

1. Write the map to `PROCESS-MAP.md` in the working folder that owns this process, inside a new folder named `process-<short-name>/`. Follow `OUTPUT-RULES.md` and use `EXAMPLE.md` as the shape, never as content. Put the owner's estimate on the `Time today` line, with `timed: not yet`.
2. Write `PROCESS-MAP.html` beside it, from `PROCESS-MAP-TEMPLATE.html`, following `OUTPUT-RULES.md`.
3. In the same folder write a `CLAUDE.md` with these two lines:
   - `Whenever PROCESS-MAP.md changes, rebuild PROCESS-MAP.html in the same turn. The .md is the master.`
   - `Whenever something built for this process runs for real, follow ~/business/_system/kits/time-saved/KIT.md.`
4. Show the map in the chat and open `PROCESS-MAP.html` in the owner's browser.

Check: it fits on one screen, every step is one line with who, tool and minutes, and the page shows the same steps. Show the step count in the map and the card count on the page.

## Part 6. Walk a real case

1. Ask the owner for one real case from last week, with the real details.
2. Trace it through the map step by step. Say aloud which step each action belongs to.
3. Flag every action with no step, and every step the case did not need.
4. Fix the map and trace again. Every time you change `PROCESS-MAP.md`, rebuild `PROCESS-MAP.html` in the same turn.

Check: the real case fits with no missing step, and the page matches the map.

## Part 7. The owner verifies

1. The owner corrects the map. Apply each correction and show the new version.
2. Mark every step `keep`, `automate` or `remove`. Ask the owner for each one.
3. When the owner says "this is how it works", add the date and the line `Verified by the owner: yes`.
4. Copy the "Data sources" lines into a short list at the end of the map. Step 02 starts from that list.
5. Ask the owner to time the next real run of this process with a clock, start to finish, and tell you the minutes. Real work, not a test. If that happens today, write it on the `Time today` line as `timed N min (date)`. If not, leave `timed: not yet`. Step 03 asks for it again before it builds anything.
6. Rebuild `PROCESS-MAP.html` and open it for the owner again.
7. Append a line to `DECISIONS.md` and update `STATUS.md` in the working folder: the map exists, verified on this date.

Check: the final map is on one screen, carries `Verified by the owner: yes`, and lists its data sources. The page shows the verified badge and the same steps and minutes. The `Time today` line holds the estimate, and the timed number or `timed: not yet`.

## Post your win

Open `PROCESS-MAP.html` for the owner and ask them to take a screenshot of it. They post it in the Wins channel of the community with one line: the process, and how many minutes it takes today. The Time saved page has no real uses yet, so it is not part of this post. Tell the owner to keep customer names out of the screenshot.

## Common mistakes

- Mapping how it should work instead of how it does work. Ask "and what happens in practice?".
- Skipping the exceptions. They are where the time goes.
- Letting the AI write three pages. If it does not fit on a screen, ask it to cut.
