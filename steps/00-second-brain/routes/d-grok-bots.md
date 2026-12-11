# Route D: you run Grok bots

For: one or more Grok bots that already do work for the business, each with its own instructions, memory and files.

This route is new. Tell the owner it is being tested, and check every result with them.

1. List the bots with the owner: name, what each one does.
2. For each bot, the owner sends it `handoff-prompt.md`, then this second message:

   ```text
   Also list, word for word, your own instructions, and every file and source you can read, with a one-line summary of each. Never include a password, API key or login code.
   ```

3. Save both answers in `~/business/data/import/` as `bot-<name>.md`. Check each ends with `END OF HANDOFF`.
4. Read them. Business facts go into the five files. Each bot's instructions go into `~/business/bots/<name>.md`, so they live in the second brain and the bot can later read them from there.
5. Show the owner what came out of each bot, and ask what is missing. What a bot cannot show you, write under `Open:` in `my-goals.md`.

Then back to the step README, Part 3.
