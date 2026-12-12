# Step 00b: Make it safe

**What you get:** your second brain from step 00 grows into a full business folder: rules the AI follows, a session-start briefing, a daily backup to a private GitHub repo, an end-of-day routine, and a Time saved page that fills as you build.

**Done when:** you ask your AI a question about your business and it answers from the folder, and the backup log says OK.

**When:** after session 2, once you used your second brain for a week. Step 00 must be done first.

**Your second brain stays.** `~/business` already holds the five files, `CLAUDE.md`, `AGENTS.md`, `data/` and the `remember` skill from step 00. Keep every one of them. Add to the folder, never overwrite those files. Merge new rules and folders into the existing `CLAUDE.md`.

The AI follows the parts below in order. The owner checks each one.

## Part 1. Ask first

Ask these one at a time:

1. Mac or Windows?
2. The Claude app (Code tab) or the Codex app, and is it on a paid plan? (Both work. Stay with one.)
3. Do you have a GitHub account? If not, help them make one at github.com first.
4. Does iCloud or OneDrive sync your Desktop and Documents? If yes, the business folder goes at `~/business`, outside the synced folders. Git inside a synced folder causes trouble.
5. Is this the only computer you will work on? If two, one writes at a time.
6. What is one hour of this work worth? Your own rate, or the pay of the person who does the work. Your AI uses it to show the money your system saves. Ask for the currency too. If the owner does not know, suggest this: yearly take-home pay of the person who does the work, divided by 2,000 working hours. Ask for that yearly number, do the sum, show it, and let the owner keep it or change it. Write down how the number was chosen.

## Part 2. The business map

Optional if the five files from step 00 already cover the business. Use it when the owner wants the full map with areas, people, tools and open work.

Send the owner to `1-interview-prompt.md`. They paste it into the chat app that knows them best and answer the interview. That takes about an hour and can be split over days.

They give you the result: they paste the text into this session, or tell you where the downloaded file is. You save it as `~/business-intake/BUSINESS-MAP.md`. The owner makes no folder and saves no file by hand. Check its last line is `END OF BUSINESS-MAP`. If not, the document is cut off: ask them to say "continue" in that chat and paste you the rest.

## Part 3. Tools

You run these. The owner only clicks what a window asks.

- Git: Mac `xcode-select --install` (a Mac window asks the owner to click Install). Windows: Git for Windows from git-scm.com.
- GitHub CLI from cli.github.com, then `gh auth login --hostname github.com --git-protocol https --web` and `gh auth setup-git`. The login prints a one-time code. Give it to the owner. They open the page it names in their browser, enter the code and approve.

Check: `gh auth status` shows their login.

## Part 4. Rules and safety

1. Write their personal rules from `files/personal-rules.md` into the tool's personal instructions file (Claude Code: `~/.claude/CLAUDE.md`). Fill the "About me" lines from `BUSINESS-MAP.md`. Show it before saving.
2. Claude Code: copy `files/guard.sh` and `files/session-start.sh` to `~/business/_system/` (`chmod +x` both) and `files/claude-settings.json` to `~/business/.claude/settings.json`. The settings file loads the guard before every action and runs the session-start script when a session opens. Codex: build the equivalent (see AGENTS.md).
3. Prove the guard works. Run: `echo test > .env.probe && cat .env.probe`. It must be blocked. If it runs, the guard is not loaded. Fix it before going on.
4. Prove session start works. Once `STATUS.md` exists (Part 5), the owner starts a new session in the app with the `~/business` folder selected. The guard and the session start only load when that folder is the one the session opens in. Your AI must open by quoting the top of `STATUS.md` and `OPEN-ITEMS.md`. Come back to this check after Part 5.
5. Copy `files/security-checklist.md` to `~/business/_system/SECURITY-CHECKLIST.md` after Part 5 creates `_system/`. Add this line to the root `CLAUDE.md`: `Run _system/SECURITY-CHECKLIST.md before anything I built goes live, and show proof for each line.` Tell the owner in one line: nothing goes live until all 8 checks pass.

## Part 5. Build the folder (plan first)

1. Read `BUSINESS-MAP.md`. Read `files/example-tree.md` to see the shape, a made-up business, not theirs. Show the owner the folder tree and the root `CLAUDE.md` you will write (a short map of the folders plus their rules, under 150 lines). Create nothing until they say "go".
2. Create the folders. In each working folder write `CLAUDE.md`, `STATUS.md`, `OPEN-ITEMS.md`, `DECISIONS.md` and `_session/` from the map's "Folder contents".
3. Write a root `STATUS.md` and `OPEN-ITEMS.md` too. The session-start script from Part 4 prints their top lines.
4. `AGENTS.md` already exists from step 00. Check it still says `Read CLAUDE.md in this folder and follow it.`
5. Create `~/business/_system/logs/` (one log line per run of anything that runs by itself) and `~/business/_system/kits/` (reusable method kits that later steps add). Put a one-line `README.md` in each that says what it is for.
6. Install the time-saved kit. Copy the folder `~/build-your-own/library/kits/time-saved/` to `~/business/_system/kits/time-saved/`. Copy, do not move. Read `KIT.md` in it.
   - Write `~/business/_system/time-saved-settings.md` from the owner's answer to Part 1 question 6, in the three-line shape `KIT.md` shows.
   - Create `~/business/_system/time-saved.csv` with only the header line from `KIT.md`.
   - Build `~/business/_system/time-saved.html` from the template, following `KIT.md`, "Rebuilding the page".
   - Add this line to the root `CLAUDE.md`: `Every time something I built runs for real, follow _system/kits/time-saved/KIT.md and add a row to the time-saved ledger.`
   - Tell the owner in two lines: from now on your system records the time and money it saves, and test runs are never counted.

Check: show the tree and the count of folders against the map. Show that `_system/logs/` and `_system/kits/` exist. Show the settings file, the CSV header line, and the page open in the owner's browser saying "No real uses yet". Run the session-start check from Part 4.

## Part 6. Copy files in (copy, never move)

1. For each line under "Files to copy in", print the source's file count and size.
2. Copy into the matching folder.
3. Print the destination's count and size, and a table proving they match.
4. Skip anything that looks like a password, key or `.env` file (name only, never open it), anything over 50 MB, and any folder with a `.git` inside. List what you skipped and why.

The owner deletes the originals later, by hand, if they want.

## Part 7. Private backup repo

1. Copy `files/gitignore` to `~/business/.gitignore`. Show it.
2. `git init -b main`.
3. Before the first commit, list every file that would be committed and scan for anything that looks like a key or password (`sk-`, `sk_live_`, `ghp_`, `github_pat_`, `AKIA`, `BEGIN PRIVATE KEY`, `password=`). Stop and show any hit.
4. Commit "first snapshot".
5. Ask the owner to confirm the name, then `gh repo create <their-login>/business --private --source . --push`. It must be PRIVATE.
6. Prove it: `git rev-parse HEAD` must equal the hash from `git ls-remote origin main`. Show both.

## Part 8. Daily backup

Mac:
1. Copy `files/backup.sh` to `~/business/_system/backup.sh`, `chmod +x`.
2. Copy `files/backup.plist` to `~/Library/LaunchAgents/com.business.backup.plist`, replacing `HOME_DIR` with their home folder path (the output of `echo $HOME`).
3. `launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.business.backup.plist`
4. Test now: `launchctl kickstart -k gui/$(id -u)/com.business.backup`, wait 20 seconds, show the last 20 lines of `~/Library/Logs/business-backup.log` and the local and remote hashes.

Windows: write a PowerShell version of `backup.sh` with the same checks and schedule it in Task Scheduler. Test it the same way.

Check: the log says OK and the hashes match. It runs at 23:30 when the computer is on. Asleep, it runs on wake. Off, it does not run.

## Part 9. End-of-day routine

Claude Code: copy `files/end-of-day.md` to `~/business/.claude/skills/end-of-day/SKILL.md`. Codex: build the equivalent.

Check: the owner types `/end-of-day` and it runs.

## Part 10. Your key safe

Later steps connect your AI to your tools with API keys. A key is like a password. This part sets up the one safe way keys enter your business folder, before you need one.

How it works, in plain words for the owner:
- Keys live in one file, `~/business/.env`. Only your computer user can read it. It never goes to GitHub.
- You put a key in by double-clicking a small program and pasting. Nothing shows on screen. You never open the file by hand.
- Your AI never sees a key. It can list which keys exist, and it can run a command with the keys loaded. If a key value ever shows up in the output, the output is blocked.

1. Copy the folder `files/keys/` to `~/business/_system/keys/`. Copy, do not move. Mac: `chmod +x` the `.command` and `.sh` files.
2. Read the three files aloud to the owner in plain words:
   - `add-key.command` (Mac) or `add-key.ps1` (Windows): the owner runs it, types the key name you give them, and pastes the key. It saves the key, locks the file to their user, and adds `.env` to `.gitignore`.
   - `check-keys.sh`: you run it. It prints each key name with SET or EMPTY and its length. Never a value.
   - `with-keys.sh`: you run a command through it. It loads the keys for that one command and blocks any output that contains a key value.
3. Practice with a fake key. Tell the owner the name `PRACTICE_KEY` and to paste any made-up text, like `hello12345`.
   - Mac: open Finder, press Cmd+Shift+H, open `business`, then `_system`, then `keys`, and double-click `add-key.command`. If the Mac says it cannot open it, right-click it, choose Open, then Open again.
   - Windows: open File Explorer, go to your user folder, `business`, `_system`, `keys`, right-click `add-key.ps1` and choose Run with PowerShell.
   - A small window opens and asks for the key name, then the key. The owner types no commands. They answer those two questions.
   - When it says "Saved PRACTICE_KEY", the owner types "key saved" in the chat.
4. Run `zsh ~/business/_system/keys/check-keys.sh`. Windows: build the same check in PowerShell, names and lengths only.
5. Run `zsh ~/business/_system/keys/with-keys.sh sh -c '[ -n "$PRACTICE_KEY" ] && echo LOADED'`.
6. Teach the three rules, then leave the practice key in place. The owner can overwrite it later.
   - Never paste a key into this chat. If it happens, remove the message, make a new key in the tool and delete the old one.
   - Ask for the narrowest key: read-only first, only the data needed.
   - When a job is done, turn write access back off.

Check: `check-keys.sh` shows `PRACTICE_KEY  SET` and `Kept out of GitHub: yes`, and step 5 prints `LOADED`.

These scripts stop accidents: a key in the chat, in GitHub, or in output on screen. They are not a vault. That is why every key you make should be as small as the job.

## Habits to teach before you finish

- One task per session. Start a fresh session in the app for an unrelated task, with your business folder selected.
- For anything big: "interview me first, then write a plan", then build.
- Always give the AI a way to check its work ("show me the count before and after").
- Rules that must never bend go in the guard, not only in a text file.
