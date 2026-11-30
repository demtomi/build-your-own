# Build a page

## Build one small page

**Step:** 03

**When to use:** You know the one thing you want to see or do on a screen every day.

```text
Build one small page for [who uses it] to [what they do on it].
It shows [what data], from [where the data lives].
Rules:
- One screen. Build the one thing I will open tomorrow, nothing else.
- No API keys or passwords in the code.
- Every action and every error writes one line to _system/logs/.
Run it on my computer first and give me the link to click.
Then show me one success line and one error line from the log.
```

**Good output:** A local link that opens with your real data, and two log lines.

## Check it before it goes online

**Step:** 03

**When to use:** The page works on your computer and you want it on a real link.

```text
Before this page goes online, check it and show me the proof for each line:
1. No key, password or token anywhere in the code or the git history. Show the search you ran.
2. If it shows customer data, it asks for a login. Open it in a private window and show me.
3. Every screen in PLAN.md opens without an error.
4. It works at phone width.
Say pass or fail for each line. Do not put it online until I type "go".
```

**Good output:** Four lines, each pass or fail, each with its proof.
