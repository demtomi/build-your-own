# Example folder tree

This is an example for a made-up business: a small cleaning company with two owners, a few staff and about 40 regular customers. Yours will differ. Build yours from the owner's `BUSINESS-MAP.md`, not from this file. Use it to see the shape: numbered folders, the same five files in each working folder, and one `_system` folder.

```text
~/business/
  CLAUDE.md             Root map: what each folder is for, plus the rules. Under 150 lines.
  AGENTS.md             One line: Read CLAUDE.md in this folder and follow it.
  STATUS.md             Where the whole business stands today. Read at every session start.
  OPEN-ITEMS.md         What is waiting on someone. Read at every session start.
  .gitignore
  .env                  Keys. Never committed, never read by the AI.
  .claude/
    settings.json       Permissions and hooks.
    skills/end-of-day/SKILL.md
  00-business/          Who we are, offer, prices, brand.
  01-customers/         Customer list, contracts, complaints.
  02-sales/             Quotes, leads, follow-ups.
  03-operations/        Schedules, staff rota, supplies, checklists.
  04-finance/           Invoices, costs, tax dates.
  05-marketing/         Website text, posts, reviews.
  _inbox/               Files that arrived and are not sorted yet.
  _system/
    guard.sh
    session-start.sh
    backup.sh
    logs/               One log line per run of anything that runs by itself.
    kits/               Reusable method kits your AI follows (for example process-mapping, time-saved).
    time-saved.csv      One row per use of anything you built. The numbers behind the Time saved page.
    time-saved.html     The Time saved page. Your AI rebuilds it from the CSV.
    time-saved-settings.md   Your hourly value, used for the money figure.
```

Each working folder (`00-` to `05-`) holds the same files:

```text
01-customers/
  CLAUDE.md             What this folder is, its rules, what the AI may and may not do here.
  STATUS.md             Where this area stands. Five lines or fewer at the top.
  OPEN-ITEMS.md         Open items for this area, one line each, with a date.
  DECISIONS.md          Dated decisions with the reason. Append only.
  _session/             One short note per working session.
  customers.md          The area's own content goes beside these files.
```

Why this shape:
- The number is the priority. The folder list sorts itself.
- The same five files everywhere means the AI always knows where to look.
- `_system` holds the machinery. Nothing in it is business content.
