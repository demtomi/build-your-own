# Step 03: Your first tool

**What you get:** a page or dashboard on Vercel, built on your clean data, for the process you mapped. For example a job tracker, a quote calculator or a weekly numbers page.

**Done when:** it is live, behind a login if it shows customer data, and you used it 3 times in one week.

The AI follows the parts below in order. The owner checks each one.

## Part 1. Pick the tool

1. Open the verified `PROCESS-MAP.md`. List the steps marked `automate`.
2. Ask the owner which one they would open every day. One only.
3. Ask them to describe the tool in one sentence: who uses it, what they see, what they do.

Check: one sentence, one user, one job. If it names more than one job, cut it to one.

## Part 2. Interview, then plan

1. Ask what the tool needs, one question at a time: which data, which screens, who may see what, what must never happen.
2. Write `PLAN.md` in the process folder: screens, data, who uses it, what it must never do, and what is out of scope for now.
3. Show it. Build nothing until the owner says "go".

Check: the owner approved `PLAN.md` in the chat.

## Part 3. Build and preview on your computer

1. Build the tool in `~/business/<process folder>/tool/`. Keep it small.
2. Read data from the clean source from step 02. Use read-only access unless the plan says the tool must write. Keys come from the key file through the loader from step 02. They never go into the code.
3. Start it on the owner's computer and give them the local address.
4. The owner clicks through every screen.

Check: every screen in the plan opens and shows real data.

## Part 4. Protect it

1. If the tool shows customer data, put it behind a login. Use the simplest login the host offers. Tell the owner which one and why.
2. No keys in the code or in files that get committed. Run the secret scan from step 00 Part 7 on the tool folder.
3. The guard from step 00 still applies.

Check: opening the tool in a private browser window asks for the login. The secret scan finds nothing.

## Part 5. Put it online

1. The owner creates a Vercel account. Give the clicks one at a time and wait for "done" after each.
2. Vercel's free plan is meant for personal, non-commercial use. Read Vercel's current plan terms with the owner and tell them plainly which plan this tool needs. Do not choose a paid plan for them.
3. Deploy. Add the keys in Vercel's settings page, entered by the owner, never in the chat.
4. Give the owner their own link.

Check: the live link loads on the owner's phone.

## Part 6. Logs from day one

Every action and every error writes one line to `~/business/_system/logs/`. A tool that runs online writes its line wherever the host keeps logs, and you note in `STATUS.md` where to read them.

Use this one-line format everywhere:

`YYYY-MM-DD HH:MM:SS tool-name OK|ERROR short message`

Check: one success line and one forced error line appear in the log. Show both.

## Part 7. Use it, then fix

1. The owner uses it on real work for a week.
2. Every missing thing goes on a list in `OPEN-ITEMS.md`, one line each.
3. At the end of the week, fix the top items, one at a time, with the owner checking each.

Check: the owner opened it at least 3 times in the week.

## Part 8. Write it down

Add a line to `DECISIONS.md` and update `STATUS.md`: what the tool does, its link, where its logs are. Ask the owner for a screenshot to keep.

## Common mistakes

- Building five features. Build the one you will open tomorrow.
- Putting customer data online with no login.
- Putting a key in the code "just for now".
