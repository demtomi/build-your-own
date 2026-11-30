# Skill library

A skill is a saved routine your AI runs the same way every time. Install it once, then type its name.

Every skill here is a Claude Code skill folder (`SKILL.md`). In Codex, the same steps go into your `AGENTS.md`. The install prompt under each skill does either.

## start-of-day

**Step:** 04

**What it does:** Reads every STATUS.md and OPEN-ITEMS.md and shows what needs you today: overdue, due today, waiting on someone, and one first task. Changes nothing. The by-hand version of the step 04 morning brief.

**When it runs:** You type /start-of-day, or ask what is on today.

**Install:**

```text
Install the start-of-day skill from ~/build-your-own/library/skills/start-of-day/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: start-of-day", with the line "Run this when I type start-of-day."
Show me where it went.
```

Full file: [start-of-day/SKILL.md](start-of-day/SKILL.md)

## end-of-day

**Step:** 00

**What it does:** Updates your status files and decisions, writes a short session note, runs the backup and shows you the proof it worked.

**When it runs:** Only when you type /end-of-day.

**Install:**

```text
Install the end-of-day skill from ~/build-your-own/library/skills/end-of-day/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: end-of-day", with the line "Run this when I type end-of-day."
Show me where it went.
```

Full file: [end-of-day/SKILL.md](end-of-day/SKILL.md)

## plan-first

**Step:** every

**What it does:** Interviews you, writes PLAN.md with what it will and will not build, the way back and the checks, then waits for your "go".

**When it runs:** You type /plan-first. Claude Code also starts it on its own before a big or risky task.

**Install:**

```text
Install the plan-first skill from ~/build-your-own/library/skills/plan-first/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: plan-first", with the line "Run this when I type plan-first."
Show me where it went.
```

Full file: [plan-first/SKILL.md](plan-first/SKILL.md)

## map-process

**Step:** 01

**What it does:** The step 01 kit. You describe a process in plain English, it asks at most 10 questions, writes a one-screen map, walks a real case through it and waits for you to confirm.

**When it runs:** You type /map-process, or say "map this process".

**Install:**

```text
Install the map-process skill from ~/build-your-own/library/skills/map-process/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: map-process", with the line "Run this when I type map-process."
Show me where it went.
```

Full file: [map-process/SKILL.md](map-process/SKILL.md)

## data-check

**Step:** 02

**What it does:** Cleans the data in one tool without risk: read only first, API key found click by click and pasted by you into .env, backup, dry run, batches of 20, an undo log, and a tested undo.

**When it runs:** Only when you type /data-check.

**Install:**

```text
Install the data-check skill from ~/build-your-own/library/skills/data-check/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: data-check", with the line "Run this when I type data-check."
Show me where it went.
```

Full file: [data-check/SKILL.md](data-check/SKILL.md)

## find-the-easiest-win

**Step:** 05

**What it does:** Interviews you on every tool you pay for, scores each one, and recommends the one with the shortest route to replacing it.

**When it runs:** You type /find-the-easiest-win, or ask which subscription to replace first.

**Install:**

```text
Install the find-the-easiest-win skill from ~/build-your-own/library/skills/find-the-easiest-win/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: find-the-easiest-win", with the line "Run this when I type find-the-easiest-win."
Show me where it went.
```

Full file: [find-the-easiest-win/SKILL.md](find-the-easiest-win/SKILL.md)

## read-the-logs-and-fix

**Step:** 06

**What it does:** Reads the logs before it touches anything, names the cause, proposes the smallest fix, and proves it with the test that failed.

**When it runs:** You type /read-the-logs-and-fix. Claude Code also starts it on its own when you say something is broken.

**Install:**

```text
Install the read-the-logs-and-fix skill from ~/build-your-own/library/skills/read-the-logs-and-fix/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: read-the-logs-and-fix", with the line "Run this when I type read-the-logs-and-fix."
Show me where it went.
```

Full file: [read-the-logs-and-fix/SKILL.md](read-the-logs-and-fix/SKILL.md)

## weekly-review

**Step:** every

**What it does:** Looks back over 7 days: done, slipped, stuck, old items to keep or drop, and 3 priorities for next week written to STATUS.md.

**When it runs:** Only when you type /weekly-review.

**Install:**

```text
Install the weekly-review skill from ~/build-your-own/library/skills/weekly-review/.
Claude Code: copy that folder into ~/business/.claude/skills/.
Codex: add its steps to ~/business/AGENTS.md under the heading "Skill: weekly-review", with the line "Run this when I type weekly-review."
Show me where it went.
```

Full file: [weekly-review/SKILL.md](weekly-review/SKILL.md)
