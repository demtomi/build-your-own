# Check data

## Find my API key, click by click

**Step:** 02

**When to use:** Your AI needs to read a tool you use (accounting, CRM, shop) and you have no key yet.

```text
I use [tool name]. I want you to read my data in it.
Look up [tool name]'s own help pages for how to create an API key. Read-only access if the tool offers it.
Give me the clicks one at a time. Wait for me to type "done" after each one.
When I have the key, I will paste it into the .env file in my business folder myself.
Never ask me to paste the key into this chat, and never print it.
Then make one read call and show me how many records you can see.
```

**Good output:** One record count on screen, and the key never on screen.

## Count before you clean

**Step:** 02

**When to use:** Before anyone touches the data in a tool.

```text
Connect to [tool name] read-only, or use the export at [file path].
Change nothing.
Show me a table: each kind of record, how many there are, and how many have a problem.
Look for duplicates, empty required fields, mixed formats (dates, phone numbers, currencies) and records stuck in the wrong state.
For each problem, show 3 real examples. Ask me for the rule when you cannot decide it yourself.
```

**Good output:** A count for every problem, with three examples you recognise.

## Dry run before any change

**Step:** 02

**When to use:** You agreed what to clean and the AI is about to write to a live tool.

```text
Before you change any record in [tool name]:
1. Back up every record you will change to a file in my folder. Show me the backup count.
2. Write a dry run: one line per record with the old value and the new value. Show me the first 20 lines and the total.
3. Wait for me to type "approved".
Then change records in batches of [20]. Log each change with the record ID, old value, new value and time. Stop at the first error.
At the end, show changed, skipped and failed, and check they add up to the approved total.
```

**Good output:** Backup count, dry run total and changed plus skipped plus failed are the same number.
