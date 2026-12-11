# Step 04: Morning brief

**What you get:** one short message every morning with what needs you today: overdue items, today's calls, leads waiting, money in.

**Done when:** it arrives 5 mornings in a row, and you changed it once after reading it.

The AI follows the parts below in order. The owner checks each one.

## Part 1. Pick the sources

1. Start with the owner's own folder: `OPEN-ITEMS.md` and `STATUS.md` in each working folder, and the tool from step 03.
2. Ask what else they check first thing every morning. Calendar and email can come later, read-only.
3. Pick at most four sources for the first version.
4. Record the baseline: how many minutes the owner spends each morning today, finding out what needs them. Their best guess is the estimate. Ask them to time one real morning with a clock. Follow `~/business/_system/kits/time-saved/KIT.md`, "The baseline", and write the numbers in `DECISIONS.md`.

Check: a list of the sources, each one reachable by a script today, and the baseline minutes marked `timed` or `estimated`.

## Part 2. Pick the channel

Ask the owner where they read first: email to themselves, or a Telegram message. Pick one. The brief goes to the owner only, never to anyone else.

If it is Telegram, give the owner the clicks one at a time to make a bot and find their chat id. The token goes into the key file themselves, never into the chat.

## Part 3. Write it and run it once by hand

1. Write a script in `~/business/_system/tools/` that builds the message. Five lines or fewer for the first version. Each line points to a real item.
2. Show the owner the message in the chat first.
3. Send it once, by hand, to the owner. This send is a test (`kind=test` in the ledger).
4. Ask: what is missing, and what is noise?

Check: the message arrives, and every line points to a real item in the source. Show the item for each line.

## Part 4. Schedule it

Ask the owner which fits them:

- On their computer. Schedule it the way step 00b Part 8 scheduled the backup (Mac launchd, or Windows Task Scheduler). It runs only when the computer is on or wakes.
- Online, so it runs when the laptop is off. Use a scheduled job on a service the owner already has (for example a scheduled workflow on GitHub). Explain the cost and where the keys live before you build it.

Check: a test run at a set time, and the log line for it. Show both.

From the first scheduled morning on, each brief the owner reads is one real use. Write one ledger row per morning and rebuild the Time saved page, as `~/business/_system/kits/time-saved/KIT.md` says. Two briefs on the same day count once. After the third real morning, ask the owner how many minutes they spend reading and acting on the brief, as the kit says.

## Part 5. Make failure loud

1. Every run writes one line to `~/business/_system/logs/` in the format from step 03.
2. A failed send tells the owner by a second route: a desktop notification, or a message on the other channel.

Check: stop the script on purpose once. The owner sees the failure.

## Part 6. Tune after 3 days

After 3 mornings, ask the owner what they actually read and what they skipped. Make one change based on that. Log it in `DECISIONS.md`.

Check: the brief has arrived 5 mornings in a row, there is one logged change, and the ledger has a `real` row for each morning. Show the rows and the page.

## Post your win

Open the Time saved page for the owner. They take a screenshot of it and post it in the Wins channel with one line on the brief.

## Common mistakes

- A brief so long you stop reading it. Five lines beat fifty.
- A brief that only runs when the laptop is open, and nobody knows.
- Sending the brief to a shared channel. It goes to the owner.
