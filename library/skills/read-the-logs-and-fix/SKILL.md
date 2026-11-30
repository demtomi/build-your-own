---
name: read-the-logs-and-fix
description: Find why something broke from the logs, fix it and prove the fix. Use when the owner says something is broken, failed, missing or wrong, or a check turns red.
---

# Read the logs, then fix

Never guess. The log shows what happened.

1. If the owner did not say what they saw and when, ask. One question.
2. Read before you touch anything: _system/logs/, the backup log, and the error output of the failed run. Show the lines that explain the failure, with their times.
3. Check _system/logs/bugs.md. If the same bug is there already, say so: the last fix did not hold.
4. Say the cause in one sentence. If the logs do not prove it, say "not proven yet" and name what would prove it. You may rerun the failing step once with more output. Read only.
5. Propose the smallest fix and the test that will prove it. Wait for "go". Ask first if the fix touches a live system, sends anything or deletes anything.
6. Fix it. Rerun the test and show the output. It is fixed only when the same test that failed now passes.
7. Add one line to _system/logs/bugs.md: date, what broke, the cause, the fix, the test.
