#!/usr/bin/env bash
cat > revenue.md <<'MD'
# Larkfield: revenue snapshot for Q1 planning

Larkfield is appointment scheduling for physiotherapy and massage practices. All figures are for November. September and October were within 5% of these.

## Plans

| Plan | Price | Paying accounts, end of November | MRR |
|---|---|---|---|
| Solo (one practitioner) | $30 a month | 6,000 | $180,000 |
| Team (a clinic, flat price) | $300 a month | 400 | $120,000 |
| Total | | 6,400 | $300,000 |

MRR at the end of August was $316,200.

## New customers

Every new customer starts on Solo after a 14-day free trial.

| Step | November |
|---|---|
| Website visitors | 20,000 |
| Trial signups | 1,000 |
| Took a first booking during the trial | 400 |
| Became paying | 100 |

New MRR: 100 × $30 = $3,000.

Signups are up 20% since June, after the SEO work.

## Changes in the existing base

| | Accounts | MRR |
|---|---|---|
| Solo accounts lost | 300 | −$9,000 |
| Team accounts lost | 4 | −$1,200 |
| Extra locations bought by Team accounts | | +$1,800 |

## Billing export: the 300 Solo accounts lost in November

| Reason recorded by the billing system | Accounts |
|---|---|
| Card charge failed and the subscription ended (we make one attempt; no retry, no email) | 150 |
| Cancelled in settings | 150 |

Exit survey of the cancelled-in-settings group (62 answers): "stopped practising or joined a clinic" 24, "too expensive" 14, "switched to another tool" 13, "other" 11.

## What is on the table for Q1

From the leadership offsite notes:

- "Churn is about 3% a month blended. That's fine. Our problem is the top of the funnel."
- **Option A (marketing):** $12,000 a month on paid search. Marketing's estimate: 20% more signups (200 more a month), converting to paying at the same rate as today.
- **Option B (customer success):** hire a customer success manager for Team accounts to bring Team churn down. About $7,000 a month fully loaded.

We can fund one thing properly this quarter. Engineering has two developers free for it.
MD
