# Security checklist

Run this before anything you built goes live, and again whenever it gets new access.
Your AI checks each line and shows proof: the file, the setting or the log line. A line without proof is a fail.

1. No key or password sits in any backed-up file or in a chat.
2. Client data folders are listed in `.gitignore`, so they never reach the backup.
3. It reads only what its `ACCESS.md` lists.
4. It never sends, posts, pays or changes a record in another system on its own.
5. Drafts wait for your approval.
6. Anything it puts online asks for a login.
7. Every run writes a log line in `_system/logs/`.
8. You know how to stop it and how to undo its last run.

All 8 pass: it can go live. Any fail: fix it first, then run the checklist again.
