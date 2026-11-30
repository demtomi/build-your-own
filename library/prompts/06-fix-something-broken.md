# Fix something broken

## Read the logs first

**Step:** 06

**When to use:** Something did not run, shows the wrong thing, or an error popped up.

```text
Something is broken: [what you saw, and when].
Do not guess and do not change anything yet.
1. Read the logs in _system/logs/ and any error output. Show me the lines that explain it.
2. Tell me the cause in one sentence. If the logs do not prove it, say so.
3. Propose the smallest fix and the test that will prove it works.
Wait for my "go". After the fix, rerun the test and show me the output.
```

**Good output:** The log line that shows the cause, then the same test passing.

## Undo the last change

**Step:** every

**When to use:** The last step made things worse, or did something you did not ask for.

```text
Undo what you changed in the last step.
First show me exactly what you will undo: the files and the lines.
Use the backup or the git history. Never delete by hand.
After the undo, show me the proof it is back to how it was.
If something cannot be undone (a sent message, a changed record in a live tool), list it.
```

**Good output:** A list of what went back, and a clear list of anything that could not.

## Explain what you just did

**Step:** every

**When to use:** The AI did a lot and you are not sure what changed.

```text
Explain what you just did in plain English, in 5 lines or fewer.
Then list every file you created, changed or deleted, with one line on what changed in each.
Say if you changed anything outside my business folder or in a live tool.
If you are not sure, say so. Do not guess.
```

**Good output:** A short list of files you open and check yourself.
