# Worked example: lead to booked call

EXAMPLE ONLY. This is an invented process for a generic small service business. It shows the shape and the level of detail. Do not copy its steps. Map the owner's real process.

```text
PROCESS: Lead to booked call
Date: 2026-01-15
Verified by the owner: yes

Trigger: someone fills in the contact form on the website
Result: a call is in the calendar, or the lead is closed with a reason
Time today: estimated 20 min | timed 17 min (2026-01-16)

Steps
1. Read the form message | owner | email | 2 | keep
2. Check if the person is already a customer | owner | CRM | 2 | automate
3. Decide if the lead is a fit (see Decisions) | owner | none | 3 | keep
4. Reply with the booking link | owner | email | 3 | automate
5. Wait for the booking | system | calendar tool | 0 | keep
6. If no booking in 3 days, send one reminder | owner | email | 3 | automate
7. Log the lead and the outcome | owner | spreadsheet | 4 | automate
8. Send a confirmation after the booking | system | calendar tool | 0 | keep

Decisions
- Is it a fit? Yes if the budget is above the minimum price and the request is a service we offer. Otherwise a polite no.
- Remind or close? Remind once after 3 days. If still silent after 7, close as "no reply".

Exceptions
- Spam or sales pitches, about 1 in 4 forms, delete with no reply.
- The lead asks for a price before a call, about 1 in 5, send the price range and the booking link.
- The booking link fails, rare, reply by hand and book the call.

Data sources
- Contact form submissions: the website form tool, export or read-only access
- Customers: the CRM, read-only access
- Lead log: one spreadsheet, read and write
- Calendar: the calendar tool, read-only access

Total: 17 minutes per lead. 12 minutes could be automated (steps 2, 4, 6, 7).
```
