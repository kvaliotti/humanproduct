# Two Agent PRDs

Two invented features for an invoicing app, to show the size and the source marks. The owner lines repeat what the owner said; the rest is looked up or the agent's call.

## A backend change

The request was one sentence. The owner-only part is short; how the export runs was the builder's.

```markdown
# Exports that finish for large accounts — PRD

**Status:** verified by the owner 2026-03-04 · **Source:** support thread, 2026-03-02
**Bar:** simplest that works · **Limits:** none

## Why
> "Our biggest customers can't export a year of invoices, it just spins and dies" (owner, 2026-03-02)

The export is built inside the web request, which is cut off at 60 s. Accounts above about 8,000 invoices never get
a file: 41 accounts today, 9 of them on the top plan (agent's call, from a read-only count on 2026-03-03).

## Done means
Any account gets its export, whatever its size. Judged by a test with a 50,000-invoice account, and by zero
export timeouts in the logs for two weeks.
1. 300 invoices → clicks Export → the file downloads at once, as today.
2. 20,000 invoices → clicks Export → sees "we'll email you the file" → gets a link within 10 minutes.
3. Clicks Export twice → gets one file, not two jobs.
4. The link is opened after it expired → sees how to request the export again.

## Not this
New export formats; scheduled exports; changing which columns are exported.
Anti-goals: small accounts waiting for an email; a link that works for someone outside the account.

## Yours
Where the size threshold sits, how the job runs and retries, how long a link lives, the email's wording.
```

## A UI feature

The owner gave one sentence and a competitor to match. Layout, field order and defaults were the builder's.

```markdown
# First invoice in five minutes — PRD

**Status:** verified by the owner 2026-04-11 · **Source:** owner, planning call 2026-04-09
**Bar:** brilliant · **Limits:** web only

## Why
> "People sign up, see an empty dashboard and a settings form, and leave. I want them to send a real invoice in
> the first five minutes." (owner, 2026-04-09)

Of 1,240 signups in March, 310 sent an invoice in their first week (agent's call, from the events table). Setup
asks for tax details, a logo and bank details before the first invoice can be created.

## Done means
A new user sends a real invoice to a real client in their first session. Judged by the share of signups who send
one within 24 hours, measured from the same events, and by the owner trying it with a fresh account (See first).
1. Signs up with nothing prepared → is asked only for a client's name, an amount and an email → sends the invoice.
2. Has no logo or tax number yet → the invoice still goes out, and says what can be added later.
3. Quits halfway → comes back the next day → the draft is where they left it.
4. The client's email bounces → the user is told, with one control to fix the address and resend.

## Fixed
- No required field before the first invoice beyond the three in case 1 (owner, 2026-04-09).
- "As quick as paying with a saved card" is the reference for how it should feel (owner, 2026-04-09).

## Not this
Redesigning the dashboard; the settings pages; importing clients from other tools.
Anti-goals: an invoice that is not legally valid in the user's country going out without a warning; a tour that
has to be clicked through.

## Decisions
| Decision | Whose | Rejected, and why |
|---|---|---|
| Tax details are asked after the first send, not before | owner 2026-04-11 | Asking first: it is where people leave today |
| The first invoice uses a default template | agent's call | A template picker: one more choice before value |

## Yours
Layout, field order, defaults, what the empty dashboard shows afterwards. Existing components only.

## See first
A clickable prototype of case 1 and case 2 before any backend work.

## Pointers
Recording of a new user's first session (2026-04-08), linked in the planning notes.
```
