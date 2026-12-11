# Build Your Own

Build your own AI system for your business, step by step, with the Claude app or the Codex app.

You do not need to write code, and you never type a command. You paste a prompt, your AI reads this repo and does the work, and you check the result. Your AI runs every command itself.

## What you need

- The Claude app (Claude Code is in its Code tab) or the Codex app, on a paid plan (about USD 100 a month). Pick one and stay with it. Get the Claude app at https://claude.com/download.
- A Mac or a Windows computer. Everything you build stays in folders on your own computer.
- A free GitHub account.
- A few hours a week.

## How to start

1. Install the Claude app from https://claude.com/download, or the Codex app. Open it and sign in.
2. Claude app: open the Code tab. Codex app: start a new session.
3. Choose an empty folder on your computer, or create one. This is only a starting place. Your AI makes and manages the folders for your business.
4. Paste this into the chat:

```text
Clone https://github.com/demtomi/build-your-own into ~/build-your-own (or pull it if it is already there). Read AGENTS.md in it, then run step 00 with me.
```

The app may ask you to approve what your AI wants to do. Approve what you understand. Ask your AI to explain the rest.

## The steps

| Step | What you build | Done when |
|---|---|---|
| [00 Your second brain](steps/00-second-brain/) | In about 15 minutes: one folder your AI reads every time, five short files about you and your business, a map file, and a skill that remembers your corrections | A fresh chat answers what you sell and who it is for, from your files |
| [00b Make it safe](steps/00b-make-it-safe/) | After a week of use: rules, a daily backup to a private GitHub repo, an end-of-day routine, and a Time saved page that fills as you build | The backup log says OK |
| [01 Map one process](steps/01-map-one-process/) | A process-mapping kit in your folder, and a short map of one process you verified, with a picture of it | You agree the map is how the work really happens |
| [02 Check the data](steps/02-check-the-data/) | Every data source the process uses, checked, backed up and cleaned by your AI, with a way back | The checks pass and you can undo every change |
| [03 Your first tool](steps/03-your-first-tool/) | A page or dashboard on Vercel for that process | It is live and you used it 3 times in a week |
| [04 Morning brief](steps/04-morning-brief/) | A daily message with what needs you today | It arrives 5 mornings in a row |
| [05 Replace one paid tool](steps/05-replace-one-paid-tool/) | The easiest paid tool to replace, found by interview, rebuilt small | You cancel the subscription |
| [06 Keep it running](steps/06-keep-it-running/) | An audit page with run, test and failure logs your AI reads to fix things | A run you broke on purpose shows on the page and your AI fixes it from the log |
| [What's next](steps/99-whats-next/) | A short look at where you can go from here | Not a step |

All steps are written.

## Library

Prompts to paste once and skills to install for daily use, in [library/](library/). Every one works in the Claude app and the Codex app.

## Update

Your AI pulls the latest version each time a step prompt runs. To update by hand, paste this into the chat:

```text
Update ~/build-your-own to the latest version.
```

## License

MIT
