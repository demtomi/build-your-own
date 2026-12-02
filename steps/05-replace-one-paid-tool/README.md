# Step 05: Replace one paid tool

**What you get:** the easiest win. One paid tool you can replace fastest, found by an interview, rebuilt small on what you built in step 03. Not a full copy of a big product. One small tool at a time.

**Done when:** your version ran for 2 weeks next to the old one, and you cancelled the subscription.

The AI follows the parts below in order. The owner checks each one.

## Part 1. Interview on your tools

1. Ask the owner to list every tool they pay for.
2. For each one, ask one question at a time: what it costs a month, what they actually do in it each week, who else uses it, what data is inside.
3. Write the answers to `~/business/00-business/paid-tools.md` (or the folder the map uses for operations).

Check: every paid tool has a cost, a weekly use and a data note.

## Part 2. Find the lowest-hanging fruit

1. Score each tool from 1 to 5 on four things: monthly cost (higher cost scores higher), how few features the owner uses (fewer scores higher), how low the risk of its data is (lower risk scores higher), and how close it is to the tool from step 03 (closer scores higher).
2. Show a table of the scores and the total.
3. Show the top 3 and recommend the one with the shortest route to a win. Say why.
4. The owner picks one. Do not pick for them.

Check: a table of the scores, and one tool picked by the owner.

## Part 3. Cut it to the smallest version

1. Ask: what are the 3 to 5 things you do in this tool every week?
2. Write them as the scope in `PLAN.md`. Everything else is out.
3. Do not rebuild features the owner does not use.
4. Record a baseline for each job: how many minutes one go takes in the old tool today. Best guess first (`estimated`), then ask the owner to time one real go with a clock (`timed`). Follow `~/business/_system/kits/time-saved/KIT.md`, "The baseline". Use the job's name as the process name.

Check: the plan lists 3 to 5 jobs and an explicit "out of scope" list. The owner approved it. Each job has baseline minutes in `PLAN.md`, marked `timed` or `estimated`.

## Part 4. Export your data first

1. Before building, get the owner's data out of the old tool: an export or a read-only connection (step 02 shows how to get a key).
2. Save it to `~/business/_system/data/<tool>/export-<YYYY-MM-DD>.*`.

Check: record counts of the export, compared with the count shown in the old tool.

Do not go on until the counts match.

## Part 5. Build it on step 03

1. Extend the tool from step 03 where you can. Use a new tool only if the jobs do not fit.
2. Plan first, owner says "go", then build.
3. Logs from day one, in the format from step 03.
4. Keys through the loader from step 02. Never in code.

Runs while you build and test are tests (`kind=test` in the ledger).

Check: each of the 3 to 5 jobs works on the owner's real data. The owner did each one.

## Part 6. Run both for 2 weeks

1. The owner does real work in the new tool.
2. Every time they have to open the old one, they tell you, and you add one line to `OPEN-ITEMS.md` with the reason.
3. Fix what is missing, one at a time.
4. Every real use of a job in the new tool is one ledger row and a rebuilt Time saved page, as `~/business/_system/kits/time-saved/KIT.md` says. A use in the old tool is not a row.

Check: the ledger has `real` rows for the new tool's jobs. After 2 weeks, the list of "had to open the old one" is empty or the owner says it is fine to leave out.

## Part 7. Cancel

1. The owner cancels the subscription themselves. You never cancel, pay or change an account.
2. Before cancelling, confirm the export from Part 4 is still safe in the data folder.
3. Write the saving into `DECISIONS.md`: the tool, the monthly cost, the date, and the yearly saving.

Check: the owner confirms the cancellation, and `DECISIONS.md` has the line.

## Post your win

Open the Time saved page for the owner. They take a screenshot of it and post it in the Wins channel with one line on the tool they cancelled and what it cost a month.

## Common mistakes

- Starting with the biggest tool. Rebuilding a whole project management product is not a first win.
- Picking a tool that holds your money or legal records.
- Cancelling before the export is checked.
