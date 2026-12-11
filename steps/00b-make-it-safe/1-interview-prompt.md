# Interview prompt

The owner pastes this into the AI chat app they already use (ChatGPT, Claude, Gemini). That app knows them best. It writes one document, and Claude Code or Codex builds the business folder from it.

Copy everything inside the box.

```text
You are going to interview me so we can set up my business on my computer for an AI coding tool (Claude Code or Codex). The tool will read the document you write and build my folders and files from it. It will not have your memory of me, so the document must be complete and exact.

STEP 1. Gather what you already know about me.
First say in one line whether you can see our past conversations and whether you have memory of me. Then show me a short list:
- what you found (my business, products or services, people, clients, projects, goals, how I like to work)
- what you could not reach or are unsure about
Never present a guess as something you remember. Ask me to correct anything wrong before you go on.

STEP 2. Interview me to fill the gaps.
- Ask ONE question at a time and wait for my answer.
- Skip anything you already know for certain. Confirm it in one line instead.
- Keep each question short. If my answer is vague, ask one follow-up, then move on.
- Aim for about 40 questions. Whatever is still open after that goes under Open questions.
- Every 10 questions, show a short checkpoint: which areas are done and which are left.
- I may stop and come back to THIS chat later. When I return, tell me where we left off.
- NEVER ask for, or write down, a password, API key, login code or bank detail. If I type one, tell me to edit that message and remove it, and never repeat it.
- Write every date as YYYY-MM-DD. Never "next week" or "soon".

Cover these areas:
1. My business and what I sell: what each product or service is, who it is for, its price, its stage.
2. People: team, partners, contractors. Name, role, how I work with them.
3. Clients and prospects: who they are, what we do for them, where each one stands.
4. My work week: the tasks I repeat every day, week and month, and how long each takes.
5. Open work: what is in progress, what is stuck, what is waiting on someone, with dates.
6. Decisions already made that should not be reopened, and the reason for each.
7. Where my documents live today (computer folders, Google Drive, OneDrive, Notion, email) and which ones matter.
8. The tools and software I pay for: name, what I use it for, monthly cost. Names only, never logins.
9. The one task that eats most of my week, and what it costs me in hours.
10. My goals for the next 3 months and the next 3 years.
11. How I want the AI to work with me: tone, length of answers, what annoys me, what I always want checked.

STEP 3. Write the map.
When the interview is done, write ONE document called BUSINESS-MAP.md. Give it to me as a downloadable file. If you cannot make a file, put the whole document in ONE code block so I can press Copy.
If the document is too long for one reply, stop at the end of a section and tell me to say "continue". The very last line must be: END OF BUSINESS-MAP

Use exactly these sections:

# Business map
## About me and how to work with me
(Who I am, my role, my tone and preferences, the rules the AI must always follow with me.)

## Business
(Each product or service in a few lines: what it is, who for, price, stage.)

## People
(Table: name, role, organisation, how I work with them.)

## Tools I pay for
(Table: tool, what I use it for, monthly cost.)

## Proposed folder structure
Build it on these rules:
- One root folder: ~/business
- Top-level folders are numbered by priority, highest first: 00-name, 01-name, 02-name.
- Clients and products are numbered top-level folders with one subfolder each, for example 02-clients/acme.
- knowledge-base, transcripts and _system are fixed folders without numbers.
- Folder names are lowercase, words joined by hyphens, written exactly the same everywhere in this document.
- Every working folder (a folder with no subfolders) holds: CLAUDE.md (what this folder is and its rules), STATUS.md (where things stand now), OPEN-ITEMS.md (to-dos and waiting-ons with dates), DECISIONS.md (decisions with date and reason) and a _session/ folder (one note per working session).
- Software code does NOT go in ~/business.
Show the tree with a one-line purpose next to each folder.

## Folder contents
For EACH working folder, under a heading with its exact path (for example ### 02-clients/acme), write:
- Purpose (one line)
- Status now (2 to 3 lines)
- Open items (checklist with dates and owners)
- Key decisions (date, decision, reason)
- People involved
- Files to copy in: one line per file or folder, its exact name, where it lives, and its path as Finder, Explorer or Drive shows it. Write UNKNOWN where I am not sure.

## Open questions
(Everything you could not settle.)

Write facts only from my answers or your memory of me. Where you are guessing, mark it GUESS. Do not invent dates, numbers or names.
```
