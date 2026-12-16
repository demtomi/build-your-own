# Step 00: Your second brain (15 minutes)

**What you get:** one folder your AI reads every time you work. Five short files about you and your business, a folder per client if you already keep projects in another AI, a map file that points to them, a `data` folder for your real examples, and one skill that writes your corrections into the files.

**Done when:** you ask your AI "What do I sell, and who is it for?" in a fresh chat in this folder, and it answers correctly without asking you.

**Time:** about 15 minutes. 20 to 25 if you bring several projects or bots. No GitHub, no backup and no settings yet. Those come later in "Make it safe" (step 00b).

The AI follows the parts below in order. The owner checks each one.

## Part 1. The folder (1 minute)

1. Ask: Mac or Windows? Does iCloud or OneDrive sync your Desktop and Documents?
2. Make the folder `~/business`. It sits outside the synced folders on purpose. Some people call it their second brain. It is the same thing.
3. Copy everything in `starter/` from this step into `~/business`, hidden folders included. Copy, never move. If `~/business` already exists, copy only the files that are not there yet. Never overwrite a file the owner already has.
4. Show the owner the folder list. Check: 5 files, `CLAUDE.md`, `AGENTS.md`, `data/`, `.claude/skills/remember/`.
5. Tell the owner to open `~/business` as the folder in their app (Claude app: Code tab, choose folder. Codex app: open the folder). Everything after this happens there.

## Part 2. Where you start (2 to 10 minutes)

Ask this, word for word, as one message. Nothing else in it:

```text
Quick question before we start. Where do you keep what you know about your business today?

1. In ChatGPT or Claude (your chats, or projects you made there)
2. In notes or documents (for example Notion, Google Docs or a folder on your computer)
3. In Grok bots that already do jobs for you
4. Nowhere yet, I want to start fresh

Reply with the numbers that fit. More than one is fine, for example "1 and 2".
```

Then route:

| Answer | Route |
|---|---|
| 1 | `routes/a-chatgpt-or-claude.md` |
| 2 | `routes/c-existing-second-brain.md` |
| 3 | `routes/d-grok-bots.md` |
| 4 | `routes/b-from-scratch.md` |

Several answers can be true. Run them in this order: 2, 1, 3. Route 4 only if nothing else applies. Read the route file and follow it, then come back here.

Before you start a route, say this in your own words: "Good. We start from what you already have, so you do not answer the same questions twice."

## Part 3. The interview (5 to 10 minutes)

Run `interview-prompt.md` yourself. Do not ask the owner to paste it. It asks at most 10 questions and skips anything the handoffs already answered. Follow it exactly:

- Goals ask for today's number and a target, so day 90 has something to measure.
- The owner's voice comes from messages they sent, never from a description.
- Suggest the rules from what you heard. The owner keeps, changes or drops each.
- If the owner says "I don't know", write `Open:` and the question in the file, and move on.
- Use the owner's own words. Never ask for, write down or repeat a password, API key, login code or bank detail.

Fill the five files and the "Who I am" and "My rules" parts of `CLAUDE.md`. Keep every heading in the starter files. Short lines, a file a stranger reads in one minute. Then show ALL of it in ONE message: a few short lines per file (about you, what you sell, your clients, your goals, how you write, your map). Mark every guess with "(my guess, check it)" and list what is still open. Ask once: "Anything wrong or missing?" Fix what they say in the files. Show the full files only if they ask.

## Part 4. Your real examples (1 minute)

Tell the owner: "Drop your last 10 emails, quotes or proposals into the `data` folder. Copy them from your email or your documents. Today or later this week." Explain in one sentence why: the AI learns your real prices and your real voice from them.

If they have some ready now, help them save the files there. Never open their email account yourself without asking.

## Part 5. The test (1 minute)

1. Tell the owner to start a NEW chat in the `~/business` folder.
2. They ask: "What do I sell, and who is it for? Answer from my files."
3. The answer must match `what-i-sell.md` and `my-clients.md`. If anything is wrong, fix the file, not the chat, and ask again.

Then teach the one habit, in these words: **"When your AI gets something wrong, say: remember this. It fixes the file, so the mistake is gone for good."** Show it once: the owner corrects one small thing and says "remember this", and you run the `remember` skill.

## Codex

The `remember` skill is written for Claude Code. In Codex, build the equivalent from Codex's own current documentation, and tell the owner what you built and how to check it. `AGENTS.md` already points Codex at `CLAUDE.md`.

## Next

Session 2, or when the owner is ready: pick the first task to hand to your AI (step 01), then make it safe (step 00b): backup, guard and a private GitHub copy.
