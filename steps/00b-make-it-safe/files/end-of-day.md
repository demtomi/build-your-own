---
name: end-of-day
description: Update the business folder with what happened today, write a session note and back it up. Run only when the owner types /end-of-day.
disable-model-invocation: true
---

# End of day

1. Ask what happened today that you do not already know. One question.
2. In every folder touched today, update STATUS.md and OPEN-ITEMS.md. Tick what is done. Add new items with a date and an owner.
3. Append each new decision to DECISIONS.md: today's date, the decision, the reason.
4. Write one note in that folder's _session/ named YYYY-MM-DD-[topic].md: what we did, what is unfinished, the first step for tomorrow. Under 15 lines.
5. If `~/business/_system/kits/time-saved/KIT.md` exists, follow it: add a ledger row for every real use today that is not in `time-saved.csv` yet, then rebuild `time-saved.html`.
6. Run the backup: `zsh ~/business/_system/backup.sh` on a Mac, or the backup script from step 00b on Windows.
7. Show the last 5 lines of the backup log and the local and remote hashes. It worked only if the log says OK and the hashes match. If not, show the error and stop.
