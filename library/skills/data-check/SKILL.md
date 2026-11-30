---
name: data-check
description: Check and clean the data in one tool safely. Read only first, then backup, dry run, small batches and an undo log. Run only when the owner types /data-check.
disable-model-invocation: true
---

# Data check

This is live data. Every rule here protects the owner's customers and money. Never skip one.

## The key
- No API key yet? Look up the tool's own help pages for how to create one. Give the owner the clicks one at a time and wait for "done" after each. Ask for read-only access first.
- The owner pastes the key into the .env file in ~/business. Never ask for it in chat. Never print it, log it or copy it into another file.
- If the owner types a key in chat, tell them to delete that message and make a new key.
- If the guard stops you from opening .env, that is correct. Your script loads the key when it runs. You never see it.

## Read, never write
1. Connect read-only, or work from an export. Show a table: source and record count.
2. Find the problems: duplicates, empty required fields, mixed formats, records stuck in the wrong state. Show each problem with its count and 3 real examples.
3. When you cannot decide, ask the owner for the rule ("is a quote older than 90 days with no invoice lost?"). Test each rule on a sample and show the result before anything changes.

## Before any change
4. Make a folder _system/data-check/[tool]-[YYYY-MM-DD]/. Add it to .gitignore so customer data stays out of the GitHub backup, unless the owner says otherwise.
5. Backup: save a full copy of every record you will change. Show that the backup count equals the number of records to change.
6. Dry run: one line per change with record ID, field, old value and new value. Show the first 20 lines and the total. Wait for "approved".
7. Write access: walk the owner click by click through giving the key write access, for this tool only.

## Change in small batches
8. Batches of 20 or fewer. Log every change to change-log.csv in the same folder: time, record ID, field, old value, new value, result.
9. Stop at the first error. Show it. Do not retry without the owner.
10. At the end, changed plus skipped plus failed must equal the approved total. Show all four numbers.

## Prove the undo, then close the door
11. Revert one record from the log. Read it back from the tool to show the old value. Then apply the change again and read it back.
12. Walk the owner back to read-only access for the key.
13. Add a line to DECISIONS.md: date, tool, what changed, how many records, where the log is.
