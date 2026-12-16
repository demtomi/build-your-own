# Interview prompt (second brain)

Your AI runs this in step 00. You can also paste it yourself: open an empty folder in the Claude app (Code tab) or the Codex app, and paste everything inside the box.

If you already use another AI for your business, do `handoff-prompt.md` first and drop the results in `data/import`. The interview then asks only what is missing.

```text
Build my second brain in this folder: five short files about me and my business, plus a map file.

Do no harm. I may already have a second brain. Make it better, never replace it or make it worse:
- First list what is already in this folder and read every file in it. Tell me in one line what you found.
- Never delete, empty, move or rename a file or folder that exists. If a file exists, keep every line in it and add to it.
- Fill only headings that are empty. Never overwrite a line that is already there.
- If my answer differs from a line already in a file, do not replace it. Show me both lines and ask which is right. Change the old line only after I say so.
- If this runs a second time, ask only what is still missing or marked Open.
- When you finish, show each file's line count before and after. No count may go down. If one does, put the lost lines back before you say you are done.

Before you ask anything:
- Read every file in data/import if it exists. These are handoffs from AIs I already use.
- Fill what you can from them. Then ask ONLY what is missing or marked UNSURE.
- If the handoffs name clients or projects, propose a folder for each one under clients/ (or projects/), each with STATUS.md (where it stands), DECISIONS.md (what was decided and why) and OPEN-ITEMS.md (what is still open). Show me the folder list and wait for "go" before you create it.

How to interview:
- Ask ONE short question at a time and wait for my answer.
- At most 10 questions. Fewer if the handoffs answered some.
- If an answer is vague, ask one follow-up, then move on.
- If I say "I don't know", write "Open:" and the question in the file, and move on.
- Use my own words. Do not turn them into marketing copy.
- Never ask for, write down or repeat a password, API key, login code or bank detail.
- Write dates as YYYY-MM-DD.

The questions, skip any already answered:
1. Your name, your business, and what a normal working day looks like.
2. Each thing you sell: its name, its price and currency, and how it is delivered.
3. Your best client: what kind of business, who you deal with, why they are the best.
4. How clients find you, and which way brings the most.
5. How clients describe their problem when they first contact you, in their own words.
6. What clients complain about once they work with you.
7. Pick one or two numbers to change in 90 days (by the date 90 days from today): hours you work a week, evenings you work, revenue a month, or number of clients. Today's number and the target for each.
8. Where the business should be in 3 years, in one or two sentences.
9. The one task that eats most of your week, and how many hours it takes.
10. Your voice. Do NOT ask me to describe it. Instead:
    - If a mail connector is on (Gmail or Outlook), first check whose inbox it is. Only if it is mine, ask my permission once, then read only my last 20 SENT emails to clients.
    - Otherwise ask me to paste 5 messages I sent to clients (email, Slack or WhatsApp).
    - Write my sign-off, phrases I use, tone and typical length from those. Save the samples in data/, names removed.

Then my rules. Do NOT ask me to invent rules. Suggest 2 or 3 from what I told you (for example, scope creep becomes "never agree to extra work without a quote"). I keep, change or drop each.

Then write these files. If a file already exists, keep its headings and every line in it, and fill only what is empty:
- about-me.md
- what-i-sell.md
- my-clients.md
- my-goals.md
- how-i-write.md
- CLAUDE.md, the map: who I am in three lines, where my files are, my rules.
- AGENTS.md with one line: Read CLAUDE.md in this folder and follow it.

Keep each file short: a stranger should read it in one minute. Show me each file when it is done and ask what is wrong or missing.
```
