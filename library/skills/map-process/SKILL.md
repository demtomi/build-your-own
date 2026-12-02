---
name: map-process
description: Map one business process the way it really happens, from the owner's own words, and check it against a real case. Use for step 01, or when the owner says "map this process" or describes a task they repeat.
---

# Map a process

The owner knows the work. You write it down. A map nobody checked is a guess.

## 1. Plain English first
Ask the owner to describe the process the way they would explain it to a new hire. Talk or type, no format. Do not interrupt.

## 2. Interview on the gaps
At most 10 questions, one at a time. Only ask what the description left out:
- What starts it (the trigger).
- Who does each step, and in which tool.
- Minutes per step.
- Each decision and the rule behind it.
- What goes wrong (the exceptions). This is where the time goes.
- Where the data comes from and where it goes.

## 3. Write PROCESS-MAP.md
Put it in the folder the process belongs to. One line per step. It must fit on one screen. If it does not, cut it. Never write paragraphs. If `~/business/_system/kits/process-mapping/` exists, follow its `OUTPUT-RULES.md` too: write `PROCESS-MAP.html` beside the map, and rebuild it in the same turn whenever the map changes.

```text
# [Process name]
Trigger: [what starts it]
| # | Step | Who | Tool | Min | Data |
Decisions: [the rule for each decision]
Exceptions: [what goes wrong, and how often]
Data sources: [each tool or file, for step 02]
Total: [minutes per run] x [runs per week]
```

## 4. Walk a real case
Ask for a real example from last week. Trace it step by step. Flag any step it skipped, any step the map is missing, and any time that is off by more than double. Fix the map.

## 5. The owner verifies
Show the map. The owner corrects it, then marks each step keep, automate or remove. It is done only when the owner says "this is how it really happens". Add a line to DECISIONS.md with the date.

## Example (illustrative)

```text
# Lead to booked call
Trigger: someone fills in the contact form on the website.
| # | Step                         | Who   | Tool            | Min | Data             |
| 1 | Read the enquiry             | Owner | Email           | 3   | form fields      |
| 2 | Check if they are a fit      | Owner | Email           | 5   | budget, location |
| 3 | Reply with 3 call times      | Owner | Email, calendar | 6   | calendar         |
| 4 | Chase if no answer in 2 days | Owner | Email           | 4   | sent folder      |
| 5 | Book the call, send the link | Owner | Calendar        | 3   | calendar         |
Decisions: a fit means budget over the minimum and inside the service area.
Exceptions: about 1 in 3 never answer the chase, and the lead goes cold.
Data sources: contact form, email, calendar.
Total: 21 min x 8 a week
```
