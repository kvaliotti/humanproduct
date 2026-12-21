#!/usr/bin/env bash
cat > q1-growth-proposal.md <<'MD'
# Kelderby: Q1 growth proposal and background

Prepared for the leadership meeting on 14 January. Numbers cover the last 12 months unless stated.

## What we sell

Kelderby connects to a company's ERP and flags duplicate and wrong supplier payments before they go out. Customers are finance teams at manufacturers and distributors with 200 to 2,000 employees.

Plans:

- **Starter**, $400 a month, paid by card. One ledger, CSV upload only.
- **Standard**, from $30,000 a year on an annual contract. Live ERP connector, unlimited ledgers.

## Customers and revenue

- 61 customers at the start of the year. 2 left during the year.
- Net revenue retention: 118%.
- New customers this year: 36. The sales team closed 34 of them (median contract $38,000 a year). 2 bought Starter by card without talking to us.
- Sales team: 4 account executives, 2 solutions engineers.

## How a deal happens

1. First call and demo, usually with a financial controller or an accounts payable (AP) manager.
2. Security review by the customer's IT team: our SOC 2 report, a security questionnaire (typically 150 to 300 questions), data residency, sometimes a pen-test summary. Median 4 weeks.
3. Pilot. A solutions engineer connects the ERP (SAP, NetSuite, Dynamics, Infor) and maps the supplier ledger. This takes 3 to 5 weeks. The pilot ends with a report of the duplicates found in the customer's own last 12 months of payments.
4. The finance director signs. IT security has to sign off first.

## Win/loss interviews (20 buyers, September to November)

We asked "what decided it?" Several answers were allowed.

| Answer | Buyers (of 20) |
|---|---|
| Passing our IT security review | 14 |
| Seeing the duplicates found in our own ledger during the pilot | 12 |
| Price | 5 |
| Ease of use | 3 |

11 of the 20 said they are not allowed to send real supplier or payment data to any vendor before IT security has approved it.

Quotes:

- "The sandbox looked nice. But nice isn't what I sign for. I sign when IT says yes and when I've seen our own duplicates." (finance director, packaging manufacturer)
- "I couldn't upload our ledger even if I wanted to. Nothing leaves the building before the security review." (AP manager, auto parts distributor)
- "I'd played with the sandbox for a week, so when the rep called I already knew what to ask for." (senior AP analyst, food distributor)
- "My analysts loved it. They don't hold the budget." (financial controller, building materials)

## Sandbox trial (free, sample data)

Anyone can sign up and explore the sample ledger of a fictional company. No real data goes in.

| | Last 12 months |
|---|---|
| Signups | 1,200 |
| Completed the sample-data walkthrough | 744 (62%) |
| Requested a sales call | 60 |
| Became customers | 9 |

- Of the 9 who became customers, 7 are among the 34 sales-closed deals (each went through the security review and a pilot). The other 2 are the Starter purchases.
- Signups by role: AP clerks and analysts 85%, controllers and finance directors 5%, other 10%.
- In 21 of the 34 sales-closed deals, someone at the company had used the sandbox before the first sales call. Those 21 deals closed in a median 61 days. The other 13 took a median 96 days.

## Competitor

Tallybird moved to a free-forever plan last year and says its signups tripled. Tallybird sells to freelancers and shops under 20 people at $29 a month and connects to a bank feed in a few minutes.

## Proposal for Q1 (from the CEO)

"Our trial already converts 5% with nobody lifting a finger, and 62% of people get through the walkthrough. That is a product people can buy on their own. Tallybird tripled signups with freemium. I propose:

1. Launch a free-forever tier: the sandbox plus upload of one real ledger (up to 500 rows).
2. Make self-serve the lead motion. Target: half of new revenue from self-serve by Q4.
3. Reduce the AE team from 4 to 2 and move the budget into paid acquisition for the free tier."
MD
