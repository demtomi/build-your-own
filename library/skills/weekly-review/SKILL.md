---
name: weekly-review
description: Review the last 7 days across the business folder. What got done, what slipped, what is stuck, what to drop, and 3 priorities for next week. Run when the owner types /weekly-review.
disable-model-invocation: true
---

# Weekly review

1. Run `date`. The week is the 7 days up to today.
2. Read every STATUS.md, OPEN-ITEMS.md and DECISIONS.md, this week's _session notes, and `git log --since="7 days ago" --oneline` in ~/business.
3. Show at most 20 lines:
   - Done this week, with the folder.
   - Slipped: items whose date passed, and how many days late.
   - Stuck: waiting on someone for more than 7 days.
   - Backup: on how many days this week the log said OK.
4. Items open for more than 30 days: ask about each one, one at a time. Keep, new date, or drop.
5. Suggest 3 priorities for next week from the open items, each with its reason. The owner picks or changes them.
6. Write the 3 priorities at the top of the root STATUS.md under "This week", with today's date. Show the change before you save it.
