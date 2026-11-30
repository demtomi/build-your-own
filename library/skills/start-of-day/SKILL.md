---
name: start-of-day
description: Morning check of the business folder. Reads every STATUS.md and OPEN-ITEMS.md and lists what needs the owner today. Use when the owner types /start-of-day or asks what is on today.
---

# Start of day

Read only. Change nothing.

1. Run `date` and use that date. Never guess today's date.
2. Read STATUS.md and OPEN-ITEMS.md in every working folder under ~/business.
3. Read the last line of the backup log (on a Mac, ~/Library/Logs/business-backup.log). If it is not OK, put that first.
4. Show at most 10 lines, in this order:
   - Overdue: items with a date before today.
   - Today: items due today.
   - Waiting on someone: who, and since when.
   - First task: one suggestion, with the reason.
5. Every line names its folder, so the owner knows where to look.
6. Ask which task to start. Suggest a fresh session for it.
