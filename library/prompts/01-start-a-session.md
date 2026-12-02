# Start a session

## Get up to speed on one folder

**Step:** every

**When to use:** You open a fresh session in the app, with your business folder selected, to work on one part of your business.

```text
Read CLAUDE.md, STATUS.md and OPEN-ITEMS.md in [folder name].
Tell me in 5 lines or fewer:
1. Where things stand.
2. What is overdue or waiting on someone, with dates.
3. The one thing you suggest we do first, and why.
Do not change any file yet.
```

**Good output:** Five lines with real dates from your own files, and no file changed.

## Pick up where we left off

**Step:** every

**When to use:** You stopped in the middle of something and lost the thread.

```text
Read the newest note in [folder name]/_session and the last 5 entries in DECISIONS.md.
Tell me:
1. What we were in the middle of.
2. What is finished, and how you know (a file, a log line, a count).
3. The next step.
Ask me before you start on it.
```

**Good output:** It names the next step and the proof for what is done, then waits for you.
