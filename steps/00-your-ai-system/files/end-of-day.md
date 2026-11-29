---
name: end-of-day
description: Update the business folder with what happened today and back it up.
disable-model-invocation: true
---

1. Ask me what happened today, in one question.
2. Update STATUS.md and OPEN-ITEMS.md in each folder we touched. Append new decisions to DECISIONS.md with today's date and the reason.
3. Run `zsh ~/business/_system/backup.sh`.
4. Show me the last 5 lines of `~/Library/Logs/business-backup.log` and the local and remote hashes. It worked only if the log says OK and the hashes match.
