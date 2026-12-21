#!/usr/bin/env bash
cat > activation.md <<'MD'
# Tandemnote: activation review, November signup cohort

Tandemnote is a shared agenda for 1:1 meetings. A manager signs up, creates an agenda for one of their reports and invites them. Both add topics before the meeting and tick them off in it. Free for 2 agendas, then $8 per manager per month.

## Dashboard (what we report today)

- Activation rate: 85% (defined as "completed profile setup")
- Managers still active in week 8: 20%

## Funnel: managers who signed up in November

| Step | Managers |
|---|---|
| 1. Signed up | 4,000 |
| 2. Completed profile setup (role, team size, timezone, photo, calendar connect) | 3,400 |
| 3. Created a first agenda | 2,900 |
| 4. Invited their report | 2,600 |
| 5. Report joined | 1,000 |
| 6. Report added at least one topic | 800 |
| 7. Held a first 1:1 with the agenda (both ticked items) | 700 |

## Retention by what happened in the first 14 days

| Happened in the first 14 days | Managers | Still active in week 8 |
|---|---|---|
| All signups | 4,000 | 800 (20%) |
| Completed profile setup | 3,400 | 780 (23%) |
| Created a first agenda | 2,900 | 760 (26%) |
| Invited their report | 2,600 | 740 (28%) |
| Report joined | 1,000 | 640 (64%) |
| Report added at least one topic | 800 | 600 (75%) |
| Held a first 1:1 with the agenda | 700 | 540 (77%) |

## How the invites went out

| How the report got the invite | Invites | Report joined |
|---|---|---|
| Tandemnote email only | 2,200 | 700 (32%) |
| Manager also pasted the invite link into chat (the "Copy link" button sits below the fold on the invite screen) | 400 | 300 (75%) |

## The invite as the report sees it

- Email subject: "Dana Whitlock invited you to Tandemnote"
- Body: "Dana Whitlock has invited you to collaborate on Tandemnote, the modern workspace for better 1:1s." Button: "Create your account"
- After the click: a sign-up form (work email, password, email verification), then profile setup, then the agenda.

## Notes from 8 calls with managers whose report never joined

- "She thought it was spam. Honestly the email looks like every other SaaS invite."
- "He asked me why he needed another account just to see a list of topics."
- "I forgot about it. Nothing reminded either of us before the 1:1."
- "I ended up pasting my topics into our chat like before."
- 5 of the 8 said their report never opened the email or didn't recognise what it was.

## Support tickets tagged "onboarding", November (41)

| Topic | Tickets |
|---|---|
| Report can't find or didn't receive the invite | 17 |
| Calendar connect failed during profile setup | 9 |
| How to add a second report | 6 |
| Other | 9 |

## Plan for next sprint (PM draft)

"The profile setup form is too long: five fields plus calendar connect. That's where we lose people. Redesign it as a three-step wizard with a progress bar, and add a product tour after it. Goal: activation from 85% to 90%."
MD
