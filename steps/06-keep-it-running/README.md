# Step 06: Keep it running

**What you get:** an audit page that shows every run, every test and every failure from your tools in one place, and a habit. When something breaks, you tell your AI "read the logs and fix it".

**Done when:** you break one run on purpose, it shows on the audit page, and your AI finds it in the log, fixes it and reruns the test.

The AI follows the parts below in order. The owner checks each one.

## Part 1. List what runs

1. List everything that runs by itself or that the owner depends on: the backup, the morning brief, the tools from steps 03 and 05, anything else scheduled.
2. Write the list to `~/business/_system/RUNS.md`, one line each: name, what it does, when it runs, where it runs.

Check: the owner agrees the list is complete.

## Part 2. Logs in one place

1. Each item writes one line per run to `~/business/_system/logs/`, in the format from step 03: `YYYY-MM-DD HH:MM:SS tool-name OK|ERROR short message`.
2. The backup writes to its own log from step 00b. Add one line to `backup.sh` so it also writes an OK or ERROR line in the shared format.
3. An item that runs online writes its line wherever its host keeps logs. Pick the simplest way for you to read them, and tell the owner where they live.

Check: one log line from every item on the list. Show them.

## Part 3. Tests your AI can rerun

For each item write one short test that your AI can run on its own: the page loads, the brief has lines, the backup hash matches.

1. Put the tests in `~/business/_system/tests/`, one script each.
2. Each test prints `PASS` or `FAIL` with a reason, and writes a line to the log.
3. Run them all once and show the result.

Check: every item has a test, and all of them print a result.

## Part 4. The audit page

1. Build one page that shows, for every item: the last run time, the last result, the last test result and the last failure.
2. An item turns red when its last run was too long ago, or its last result was ERROR, or its test failed.
3. Keep it on the owner's computer. If it shows customer data, it does not go online without a login.
4. Save it as `~/business/_system/audit.html`. Add a link on it to `time-saved.html`, the Time saved page in the same folder.
5. Record the baseline for the audit: how many minutes the owner spends today checking by hand that everything on the list ran. Best guess first (`estimated`), then ask them to time one real check with a clock (`timed`). Follow `~/business/_system/kits/time-saved/KIT.md`, "The baseline". Use `Audit check` as the process name.
6. Each real audit run, with the tests rerun and the page refreshed for the owner to read, is one ledger row and a rebuilt Time saved page, as the kit says. The same audit twice in one day counts once. After the third real run, ask the owner for their own minutes, as the kit says.

Check: the page lists every item with its last run time, and its link opens the Time saved page. The baseline is written down, marked `timed` or `estimated`.

## Part 5. A message when it breaks

A failed run or failed test tells the owner, on the same channel as the morning brief from step 04.

Check: cause one failure and show the message arriving.

## Part 6. Break one on purpose

1. Ask the owner which item to break. Stop that job or change one setting. Say exactly what you did.
2. The owner opens the audit page and sees it go red.
3. The owner types: "something is broken, read the logs and fix it".
4. You read the log first. Say what you found. Fix it. Rerun the test.
5. Undo the break if the fix did not already do so.
6. Every run in this part is a test (`kind=test` in the ledger).

Check: the owner saw the red item, you found the cause in the log, and the test passes again. Show the log lines before and after.

## Post your win

Open the Time saved page for the owner. They take a screenshot of it and post it in the Wins channel with one line on what they now keep running.

## Habits

- When something looks wrong, ask your AI to read the logs first, not to guess.
- Every fix ends with the test passing again.
- Every bug you find gets one line in the log or in `OPEN-ITEMS.md`, so it does not come back.
- One owner step at a time. Never fix several things at once.

## Common mistakes

- A test that only checks the job started. Test the result.
- A log nobody reads. The audit page and the failure message are how it gets read.
- Fixing without rerunning the test.
