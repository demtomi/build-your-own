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
| 00 Your AI system | A business folder your AI works in, its rules, a daily backup, an end-of-day routine | Your AI answers questions about your business from the folder, and the backup log says OK |
| 01 Process audit and map | A map of one process you want the system to run | You agree the map is how the work really happens |
| 02 Data audit and cleaning | Clean data for that one process | The data passes the checks the map names |
| 03 Your first tool | A page or dashboard on Vercel | It is live and you use it |
| 04 Morning brief | A daily summary of what needs you | It arrives every morning |
| 05 Replace one paid tool | Your own version of one tool you pay for | You cancel the subscription |
| 06 Keep it running | Checks that tell you when something breaks | A broken run reaches you |
| Advanced | n8n on your own server, for work that runs all day | On demand |

Step 00 is ready. The others are coming.

## Update

Your AI pulls the latest version each time a step prompt runs. To update by hand: `git -C ~/build-your-own pull`.

## License

MIT
