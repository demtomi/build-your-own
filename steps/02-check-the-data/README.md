# Step 02: Check the data

**What you get:** `DATA-AUDIT.md` for every data source on your process map (accounting tool, CRM, sheets, database, inbox): what is wrong in each, and the data cleaned by your AI at the source, with a backup and a way to undo every change.

**Done when:** the checks pass, you spot-checked 10 records yourself, and the AI proved the undo works on one record.

The AI follows the parts below in order. The owner checks each one.

The example used below: an accounting tool full of quotes that were won or lost months ago but never closed, so every report is wrong. Your problem will differ. The method is the same.

## Part 1. List the sources

1. Open the verified `PROCESS-MAP.md` from step 01. Read its data sources.
2. For each source, write one line in `DATA-AUDIT.md` (in the same folder as the map): the tool, where it lives, and how you can reach it. Reach means one of: an export file, a read-only connection through a key, or no access yet.
3. Ask the owner which source to clean first. Do one source at a time.

Check: `DATA-AUDIT.md` has one line per source from the map, and the owner picked the first one.

## Part 2. Check the key safe

Your AI must never open the key file. The guard from step 00b blocks any command or file edit that names it. That is on purpose. Do not change the guard to get around it. Use the key safe from step 00b, Part 10.

1. Run `zsh ~/business/_system/keys/check-keys.sh`. If the folder is missing, go back and do step 00b, Part 10 first.
2. Create two folders: `~/business/_system/tools/` (the small scripts you write for this work) and `~/business/_system/data/` (backups and undo logs, which hold customer data).
3. Add the line `_system/data/` to `~/business/.gitignore`.

Check: `git -C ~/business check-ignore -v _system/data/x` names the `.gitignore` line, so customer data stays out of the GitHub backup.

## Part 3. Get the API key, one click at a time

An API key is a long code that lets your AI talk to a tool on your behalf. Start with read-only access. Reading cannot change anything.

1. Ask the owner which tool this is and which plan they are on.
2. Read that tool's own help pages for how to create an API key or access token. Search the web for the tool's own documentation. Use the tool's help site, not a blog post.
3. Say what you found in one line, including whether the tool offers read-only keys, scopes or roles. Some tools use a different kind of login than a plain key. Say so if that is the case.
4. Give the owner the clicks one at a time. One click or one screen per message. Wait for the owner to say "done" before the next.
5. Choose the narrowest access: read-only, and only the data this process needs.
6. Give the key a name: the tool's name in capitals plus `_API_KEY`, for example `XERO_API_KEY`. Tell the owner to copy the key in the tool, then double-click `add-key` in the `keys` folder inside `_system` in their business folder, the same way as the practice key in step 00b, using that name.
7. If the owner pastes the key into this chat, stop. Tell them to remove that message, create a new key in the tool and revoke the pasted one. Never repeat it.

Check: the owner says "key saved" and `check-keys.sh` shows the name as SET. You do not open the file. Part 4 proves the key works.

## Part 4. Prove read-only access

1. Write a small script in `~/business/_system/tools/` that makes one read call to the tool and prints only how many records it found. It reads the key from the environment variable. It never prints the key, never prints request headers and never uses debug or verbose modes.
2. Show the script to the owner before the first run.
3. Run it through the loader: `zsh ~/business/_system/keys/with-keys.sh <command that runs your script>`.
4. Show the record count.

Check: the output is a record count and no key. Also show that the key is set without showing it: `zsh ~/business/_system/keys/with-keys.sh sh -c '[ -n "$TOOLNAME_API_KEY" ] && echo SET'` prints `SET`.

If the tool has no API, or the owner prefers, work from an export file. Everything below still applies, and the "write back" parts become a corrected file the owner imports.

## Part 5. Read, never write: count every source

Still read-only. For each source you can reach, get a record count and show a table: source, how it was read, records.

Check: a record count for every source on the list, in a table.

## Part 6. Find what is wrong

Look for: duplicates, empty fields, mixed formats, and records stuck in the wrong state. Example: quotes older than 90 days that were never accepted, declined or closed.

1. Write each problem to `DATA-AUDIT.md` with its count and three example records (ids only, no customer names in the chat).
2. Rank them by how much they distort the owner's numbers.

Check: every problem has a count, and the counts come from reading the data, not from estimating.

## Part 7. Ask and test

1. For anything you cannot decide, ask the owner one question at a time. Example: "Is a quote older than 90 days with no invoice lost?"
2. Write each answer as a rule in `DATA-AUDIT.md`.
3. Test each rule on a sample of 20 records, read-only. Show the owner the sample and what the rule would do to each. The owner confirms or corrects.

Check: each rule was tested on a sample the owner saw.

## Part 8. Back up first

1. Save a full copy of every record you will change to `~/business/_system/data/<tool>/backup-<YYYY-MM-DD>.json`.
2. Count the records in the backup.

Check: the backup count equals the count of records to change. Show both numbers.

## Part 9. Dry run, then approval

1. Write a list of every change you would make to `~/business/_system/data/<tool>/dry-run-<YYYY-MM-DD>.csv`: record id, field, old value, new value.
2. Change nothing. Show the owner the count and the first 10 rows. Ask the owner to open the file and spot-check 10 records of their own choice in the tool.
3. Wait for the owner to say "approved". Silence is not approval.

Check: the owner spot-checked 10 records and said "approved" in this chat.

## Part 10. Turn on write access, one click at a time

1. Repeat Part 3 for write access. Same method: read the tool's help pages, one click at a time, wait for "done".
2. The new key goes on its own line in the key file, named `TOOLNAME_WRITE_KEY`. The owner saves it themselves with `add-key`, the same way. Never in the chat.
3. Write access is for this tool only, and only for what the cleanup changes.

Check: the owner says the write key is saved. Do not test it with a write.

## Part 11. Clean through the API, in small batches

Do not clean by hand. Write the changes back to the tool through the API.

1. Write a script that reads the approved dry-run file and applies it. For every record it handles, it appends a line to `~/business/_system/data/<tool>/undo-<YYYY-MM-DD>.csv`: record id, field, old value, new value, time, result.
2. Run a first batch of 5 records. Show the owner the log lines and the 5 records in the tool. Then 25. Then 100. Then the rest. Wait for "go" before each larger batch.
3. Respect the tool's rate limits. Pause between calls if it asks.
4. Stop at the first error. Do not retry in a loop. Show the error and ask.

Check: changed plus skipped plus failed equals the approved list. Show the three numbers and the total.

## Part 12. Prove the undo

1. Pick one changed record. Revert it from the undo log, using the old value.
2. Read it back from the tool and show it has its old value.
3. Apply the change to it again and show the new value.

Check: the record went back, then forward, and the owner saw both. Now the owner knows they can go back.

## Part 13. Close the door

1. Ask the owner to remove the `TOOLNAME_WRITE_KEY` line from the key file and revoke that key in the tool. Give the clicks one at a time as before.
2. Run the Part 4 read script again to show read access still works.
3. Write a line in `DECISIONS.md` (what was cleaned, the rule behind it, the date and the backup file name) and update `STATUS.md`.
4. Remind the owner that `_system/data/` holds customer data and stays out of the GitHub backup. It stays on this computer. They decide if that changes.

Check: the owner confirms the write key is revoked and the line is gone, and the read script still prints its count.

## Post your win

Nothing from this step runs on its own yet, so the Time saved page still has no real uses. Ask the owner to take a screenshot of the counts table from `DATA-AUDIT.md` (records found, records changed) and post it in the Wins channel with one line on what was wrong. No customer names or ids in the screenshot.

## Common mistakes

- Fixing records by hand. It is slow, and nothing tells you what changed.
- Changing live data with no backup and no dry run.
- Leaving the AI with write access after the cleanup.
- Pasting a key into the chat. If it happens, revoke the key and make a new one.
