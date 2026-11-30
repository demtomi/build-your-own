# Build Your Own

Build your own AI system for your business, step by step, with Claude Code or Codex.

You do not need to write code. You paste a prompt, your AI reads this repo and does the work, and you check the result.

## What you need

- Claude Code or Codex on a paid plan (about USD 100 a month). Pick one and stay with it.
- A Mac or a Windows computer.
- A free GitHub account.
- A few hours a week.

## How to start

Open Claude Code or Codex in an empty folder and paste this:

```text
Clone https://github.com/demtomi/build-your-own into ~/build-your-own (or pull it if it is already there). Read AGENTS.md in it, then run step 00 with me.
```

## The steps

| Step | What you build | Done when |
|---|---|---|
| [00 Your AI system](steps/00-your-ai-system/) | A business folder your AI works in, its rules, a daily backup, an end-of-day routine | Your AI answers questions about your business from the folder, and the backup log says OK |
| [01 Map one process](steps/01-map-one-process/) | A process-mapping kit in your folder, and a short map of one process you verified | You agree the map is how the work really happens |
| [02 Check the data](steps/02-check-the-data/) | Every data source the process uses, checked, backed up and cleaned by your AI, with a way back | The checks pass and you can undo every change |
| [03 Your first tool](steps/03-your-first-tool/) | A page or dashboard on Vercel for that process | It is live and you used it 3 times in a week |
| [04 Morning brief](steps/04-morning-brief/) | A daily message with what needs you today | It arrives 5 mornings in a row |
| [05 Replace one paid tool](steps/05-replace-one-paid-tool/) | The easiest paid tool to replace, found by interview, rebuilt small | You cancel the subscription |
| [06 Keep it running](steps/06-keep-it-running/) | An audit page with run, test and failure logs your AI reads to fix things | A run you broke on purpose shows on the page and your AI fixes it from the log |
| [What's next](steps/99-whats-next/) | A short look at where you can go from here | Not a step |

All steps are written.

## Library

Prompts to paste once and skills to install for daily use, in [library/](library/). Every one works in Claude Code and Codex.

## Update

Your AI pulls the latest version each time a step prompt runs. To update by hand: `git -C ~/build-your-own pull`.

## License

MIT
