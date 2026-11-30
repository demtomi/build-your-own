# Plan before build

## Interview me, then plan

**Step:** every

**When to use:** Anything that takes more than an hour, or touches a live system.

```text
I want to [what you want, in one sentence].
Interview me first. One question at a time, at most 8 questions. Skip anything you can read in my folder.
Then write PLAN.md with:
- What you will build, in 5 lines or fewer.
- What you will NOT build.
- Every file and tool you will touch.
- What could go wrong, and how we undo it.
- How we will check it works: the exact command, count or page I will see.
Do not build anything until I type "go".
```

**Good output:** A plan you read in two minutes, with a check you understand.

## Find the holes in this plan

**Step:** every

**When to use:** Before you say "go" on anything that sends messages, changes data or costs money.

```text
Read PLAN.md. Act as a careful reviewer who expects this to fail.
List the 5 most likely ways it goes wrong, ranked by what it would cost me (money, customers, hours).
For each one, write one change to the plan that prevents it.
Do not build anything. Do not edit PLAN.md until I pick which changes to make.
```

**Good output:** Five concrete risks, ranked, each with a fix. No vague advice.
