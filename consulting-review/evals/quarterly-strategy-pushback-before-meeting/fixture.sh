#!/usr/bin/env bash
# Writes a team lead's quarterly area strategy (12 pages, about 3,800 words) into the current directory.
set -euo pipefail

cat > q2-platform-strategy.md <<'MD'
###### Page 1 of 12

# Platform area: Q2 2027 strategy

| | |
|---|---|
| Author | Dana Whitlow, Team Lead, Platform |
| For review by | Tomas Engel (VP Product), Yusuf Arda (CTO) |
| Review meeting | Thursday 25 March 2027, 14:00 |
| Status | Draft 2 |
| Quarter | April to June 2027 (13 weeks) |

## About this document

Every product area at Lumeric writes a strategy for the quarter. It says where the area stands, what the area chooses to do in the quarter and why, the goals it will be measured on, and the roadmap that follows from those. This one covers the Platform area for the second quarter of 2027.

It was written over the last two weeks with input from the whole team. The capacity numbers were checked with Yusuf's planning sheet. The incident data is from the on-call log, and the support data is from Carla's team.

| Section | Page |
|---|---|
| 1. The Platform area | 2 |
| 2. Q1 in review | 3 |
| 3. Where we stand | 4 |
| 4. The choice for Q2 | 5 |
| 5. Goals | 6 |
| 6. How we work | 7 |
| 7. What we are not doing | 7 |
| 8. Capacity | 8 |
| 9. Roadmap | 9 |
| 10. Dependencies and risks | 11 |
| 11. What I need from the review | 12 |
| Appendix: Q1 incidents | 12 |

###### Page 2 of 12

## 1. The Platform area

The Platform area was formed in September 2026 from two older teams, the API team and the infrastructure team. It owns the parts of Lumeric that customers do not see and that every other area builds on.

**The sync layer.** The technician app works at the bench, often with a poor connection, and sometimes with none. The sync layer keeps the app, the web schedule and the cloud in agreement. When a ceramist closes a step on her phone in the basement, the sync layer is what makes the production manager's screen upstairs show it.

**The API.** Our own web and mobile clients use it. So do 31 customers and partners who have written scripts against it, mostly to export cases for invoicing.

**Sign-in and permissions.** Accounts, roles, and since Q1 the first part of the role model that lab groups need.

**The integrations framework.** The place where connectors to design systems will live. Until this year it held only the email and PDF readers of the order inbox.

**Shared infrastructure.** The message queue, storage, the deploy pipeline and the monitoring that the other areas use.

The team is eight engineers and me. Imre and Solveig know the sync layer best. Katja and Nuno joined from the infrastructure team and have led the technical discovery with Formia. Lotte and Arvid own the API. Bao works across performance and monitoring. Femi owns sign-in and permissions. Everyone is on the on-call rota, one week in eight.

The other areas depend on us in two ways. They need things from us (the Scheduling area needs faster schedule queries, the Mobile area needs a sync client they can ship), and they are slowed down when we are busy with incidents. Both were true in Q1.

It is worth saying what kind of team this is. We are not a feature team, and most of what we do well is invisible when it works. That makes it easy to plan our quarter as a list of things other people have asked for. This document tries not to do that.

###### Page 3 of 12

## 2. Q1 in review

We planned 70 engineer-weeks of roadmap work for Q1. This is what happened to them.

| Planned for Q1 | Outcome |
|---|---|
| Rate limiting on the API | Shipped in January |
| Role model for lab groups, first part (group planner role) | Shipped in March, three weeks late |
| Formia: sandbox access and technical discovery | Done. Partner agreement signed on 12 March |
| Preparation for the message queue upgrade | Done |
| Single sign-on for group customers | Not finished. About half done, carried over |
| Fix for conflict handling in the sync layer | Started in January, paused twice for incidents, not finished |

Of the 70 engineer-weeks, 31 went to incidents and the work that followed them. That is 44% of the roadmap capacity of the quarter, and it is the reason two of the six items did not finish.

Three things I take from the quarter.

First, the incidents were not bad luck. Five of the seven were in the sync layer (see the appendix), and four of those five had the same shape: two edits to the same case, one of them made offline, and the older one winning.

Second, we paused the one piece of work that would have reduced the incidents in order to deal with the incidents. Each pause made sense on the day. Together they meant that we ended the quarter with the same sync layer and more load on it.

Third, the Formia discovery went well and raised a concern. In the sandbox test in February, the prototype connector wrote 400 cases into a test lab's schedule while two of us edited cases in the technician app. Within a day, 24 of the 400 cases written by the connector, 6%, had been overwritten by a stale edit from the app. A connector does what a very fast, very busy technician would do, and the sync layer treats it the same way.

The company roadmap shows the Formia integration reaching customers in Q2 (item R-01). Sales has told prospects the same.

###### Page 4 of 12

## 3. Where we stand: the sync layer is getting worse

**Failure rate.** We count a sync session as failed if it ends in an error or if the user has to retry by hand. The share of failed sessions has risen every month this year.

| | January | February | March (to the 19th) | Q1 to date |
|---|---|---|---|---|
| Sync sessions (thousands) | 1,920 | 1,870 | 1,260 | 5,050 |
| Failed sessions (thousands) | 50 | 56 | 47 | 153 |
| Sync failure rate | 2.6% | 3.0% | 3.7% | 3.0% |

**Incidents.** There were seven severity-2 incidents in Q1. Five were in the sync layer. In the whole of 2026 there were nine.

**Support.** Carla's team handled 1,480 tickets in Q1 that were routed to Platform. 412 of them, 28%, were tagged as sync: a step closed at the bench that did not show on the schedule, a due date that jumped back, a case that appeared twice.

**Why.** The sync client was written in 2021, when the typical customer was a lab with fewer than ten technicians on one site. It resolves a conflict by letting the last writer win, for the whole case. That was acceptable when two people rarely touched the same case within the same hour. It is not acceptable now. Labs are larger. Digital orders mean that a case is updated by the order inbox as well as by people. And the failed-sync share is highest exactly where the company wants to grow: at labs with more than 20 technicians it was 5.4% in March.

**Performance.** The schedule endpoint of the API has a p95 response time of 2.8 seconds at labs with more than 20 technicians. The Scheduling area's target for opening the schedule is under two seconds in total, and they cannot meet it while the query alone takes longer than that.

**What this means for the rest of the company.** Everything in Phase 1 of the product strategy writes into cases: the Formia connector, the DentaSculpt connector after it, the structured order inbox. Each one is another writer. On today's sync layer, each one will raise the failure rate, and it will raise it most at the customers who are the reason for building the connectors.

###### Page 5 of 12

## 4. The choice for Q2: reliability before reach

There are two things the Platform area could do in Q2. We could extend our reach: build the connectors and the partner API that Phase 1 needs and that Sales is waiting for. Or we could repair the sync layer that those connectors will depend on. We do not have the people to do both properly, and Q1 showed what happens when we try to do the second in the gaps left by the first.

**The choice is reliability before reach.** In Q2 we fix the sync layer before we add anything that depends on it. Concretely: we start no new connector and no new public API surface until the sync failure rate has been under 1% for four consecutive weeks.

Three reasons.

The first is arithmetic. A connector that loses 6% of what it writes is not an integration. It is a new source of support tickets, at the customers we can least afford to disappoint. The labs that would use the Formia connector first are our design partners for Phase 1.

The second is order of work. The sync rewrite changes how a case is written and merged. A connector built before the rewrite would be built against an interface that we already know we are going to change, and would have to be reworked afterwards.

The third is the team. We lost 44% of our roadmap capacity to incidents in Q1. If the failure rate comes down, that capacity comes back, and it comes back for good. No other single thing we could do in Q2 buys as many engineer-weeks in Q3.

This choice will cost us reach in the short term. Some things that partners and Sales are waiting for will start later than they would like. I think that is the right trade, and I would sooner make it openly at the start of the quarter than have it happen through incidents, as it did in Q1.

The alternative I considered and rejected is to split the team in two, with one half on sync and one half on connectors. It is what we did, in effect, in Q1.

###### Page 6 of 12

## 5. Goals

Three goals for the quarter. Each has one measure.

**G1. Bring the sync failure rate from 3.0% to under 1% by 30 June.** Measured as failed sessions over all sessions, weekly, on the dashboard that item 2 of the roadmap builds. The target for labs with more than 20 technicians is the same: under 1%, from 5.4% in March.

**G2. Halve the time a new lab needs to get from sign-up to its first successful sync.** From Q3, small labs sign up and set up without help from us. The first successful sync is the moment a new lab sees its own cases on a technician's phone, and it is the moment at which self-service either works or does not. Measured per new lab, as a median over the quarter.

**G3. Bring the p95 response time of the schedule endpoint from 2.8 seconds to 1.5 seconds** at labs with more than 20 technicians, by 30 June. Measured from the API gateway logs.

What the goals leave out, on purpose. There is no goal for the number of connectors shipped or the number of partners on the API. Those are outputs, and in a quarter whose choice is reliability they would pull in the wrong direction.

How the goals relate to each other. G1 is the one that matters most, and if we have to give something up during the quarter it will not be G1. G3 is partly a consequence of G1, since some of the slow queries are slow because they wait on sync locks. G2 looks ahead to Q3 and to the self-service work in the Growth area.

How we will report. The dashboard will be shared with the leadership team from week 3. I will send a one-paragraph note every second Friday with the three numbers and one sentence on each.

A word on the sync error rate target. Under 1% is not zero, and it is not meant to be. A phone in a basement will always fail to sync sometimes. The point of the target is that a failed sync should be rare enough for a technician to notice it and retry, not so common that people stop trusting what the schedule shows.

###### Page 7 of 12

## 6. How we work

These are the principles the team agreed at the offsite in February. They have not changed since, and they apply to everything in the roadmap.

- **Quality first.** We do not ship what we would not want to be on call for.
- **Customers at the centre.** Every piece of platform work should be traceable to something a customer feels.
- **Simple over clever.** The sync layer became hard to change because it was clever. We prefer the boring solution.
- **Measure, then change.** No performance work without a measurement before and after.
- **Leave it better.** Each change to an old module removes at least one thing that nobody understands.
- **One team.** Nobody owns a module alone. Every part of the platform has at least two people who can be on call for it.

## 7. What we are not doing

- **A GraphQL API.** Two partners have asked for one. It would be a second public surface to keep stable, and nothing a partner needs is impossible with the current API.
- **A rewrite of sign-in.** The carried-over single sign-on work finishes what was started. We are not replacing the account system.
- **Sync for Lumeric Classic.** Classic has no technician app and no sync layer. Requests to connect Classic to the cloud schedule go to the Classic team.
- **A redesign of offline mode in the technician app.** The Mobile area owns the app. We give them a new sync client and they decide how it appears to the technician.
- **Our own monitoring stack.** We stay on the monitoring service we have and add dashboards to it.

###### Page 8 of 12

## 8. Capacity

The quarter has 13 weeks and the team has eight engineers, which is 104 engineer-weeks before anything is taken out.

| | Engineer-weeks |
|---|---|
| Eight engineers for 13 weeks | 104 |
| On-call and the support rota (one engineer each week) | 13 |
| Leave and public holidays | 11 |
| Unplanned work, allowed for in advance | 8 |
| Available for the roadmap | 72 |

Two comments on these numbers.

The allowance for unplanned work is small. In Q1 we lost 31 engineer-weeks to incidents and we are allowing 8 in Q2. That is deliberate, and it is a bet. If the sync rewrite lands in the first half of the quarter, incidents should fall sharply in the second half. If it does not land, the allowance will be used up by the middle of May and the roadmap will slip, as it did in Q1.

I have not planned for any new hires. Yusuf has approved one more engineer for Platform under the Phase 1 budget. The earliest realistic start date is July, so the person does not appear in these numbers.

Nobody is planned at more than 80% of their available time on a single item. Every item with more than six engineer-weeks has two named people, in line with the "one team" principle.

One more point on on-call. The rota is one week in eight for everyone, including the two people working on the sync rewrite. I considered taking Imre and Solveig off the rota for the quarter so that the rewrite is not interrupted. I decided against it, because they are also the two people who resolve sync incidents fastest, and taking them off would lengthen exactly the incidents we most want to shorten. If the review thinks otherwise, I am open to it.

###### Page 9 of 12

## 9. Roadmap

The roadmap uses all 72 available engineer-weeks. Items are listed in the order of the planning sheet.

| # | Item | Engineer-weeks | People | Weeks |
|---|---|---|---|---|
| 1 | Sync rewrite: retries and conflict handling per field, not per case | 10 | Imre, Solveig | 1 to 8 |
| 2 | Sync dashboard and alerts: failure rate per lab, per app version | 4 | Bao | 1 to 3 |
| 3 | Formia connector: cases opened in Formia appear in the schedule (R-01) | 18 | Katja, Nuno | 1 to 11 |
| 4 | DentaSculpt connector: discovery and prototype | 8 | Femi | 6 to 13 |
| 5 | Public API v2: case and schedule endpoints for partners | 12 | Lotte, Arvid | 2 to 10 |
| 6 | Webhooks for partners: case created, step closed, date moved | 7 | Arvid | 8 to 13 |
| 7 | Schedule endpoint performance: query plan and caching | 6 | Bao | 4 to 9 |
| 8 | Single sign-on for group customers (carried over from Q1) | 5 | Femi | 1 to 5 |
| 9 | Message queue upgrade (the current version loses support in August) | 2 | Solveig | 11 to 12 |
| | Total | 72 | | |

**Item 1, sync rewrite.** The core of the quarter. Today a conflict is resolved for the whole case, and the last writer wins. After the rewrite a conflict is resolved field by field, and a step that has been closed cannot be reopened by a stale edit. The server side is done by week 5. The new client goes to the Mobile area in week 6 and ships to technicians with their release in week 9.

**Item 2, sync dashboard.** We cannot manage G1 with a number that somebody computes by hand once a month. The dashboard shows the failure rate per lab and per app version, and raises an alert when a lab passes 5% in a day.

**Item 3, Formia connector.** The largest item. Katja and Nuno build on the February prototype. The scope is one direction only in Q2: a case opened in Formia appears in the schedule. Writing status back to Formia follows in Q3. We aim to have the five design-partner labs live in week 11.

###### Page 10 of 12

**Item 4, DentaSculpt connector.** Discovery and a prototype against DentaSculpt's sandbox, so that the build can start on the first day of Q3. Femi picks this up when single sign-on is finished.

**Item 5, public API v2.** Partners who want to build against Lumeric today use endpoints that were designed for our own clients, and those change when our clients change. Version 2 gives partners a stable surface of their own for cases and for the schedule. Two courier companies and one accounting vendor have asked for it, and the connectors use the same case model.

**Item 6, webhooks.** Partners currently poll the API to find out whether anything has changed. Webhooks for three events (case created, step closed, date moved) remove most of that load and are what the accounting vendor needs for invoicing from closed cases.

**Item 7, schedule endpoint performance.** Bao has measured where the 2.8 seconds go. About half is one query that reads every step of every open case. The rest is waiting on locks that the sync layer holds. The first half is this item. The second half should improve with item 1.

**Item 8, single sign-on.** Finishes the Q1 work. Three group customers are waiting for it and one has made it a condition of renewal in July.

**Item 9, message queue upgrade.** Two weeks, late in the quarter, after the sync rewrite is live, so that we do not change the queue and the sync layer at the same time.

**What is not on the roadmap.** Bug fixes and small requests from other areas come out of the unplanned allowance. The second part of the group role model (site manager role) moves to Q3.

**Sequence.** Items 1, 2, 3 and 8 start in the first week. Item 5 starts in week 2. By the middle of the quarter six of the nine items are in progress at once, which is more than I would like and is the price of using the whole team.

###### Page 11 of 12

## 10. Dependencies and risks

**Dependencies**

| We depend on | For | Status |
|---|---|---|
| Mobile area | Shipping the new sync client in their week-9 release | Agreed with Pavel. Their release train is fixed, so if we miss week 6 we wait for the release in week 13 |
| Formia | Production credentials for the five design-partner labs | Promised for April under the partner agreement |
| Data area | The event stream that the sync dashboard reads from | Asked for in February. Not yet confirmed for Q2 |
| Customer Success | Tagging sync tickets consistently, so that the ticket count is comparable with Q1 | Agreed with Carla |

**Risks**

1. **The sync rewrite takes longer than eight weeks.** It is the item with the most unknowns. If the client misses the Mobile release in week 9, the next one is week 13, and G1 cannot be met in the quarter. Imre's estimate has a range of seven to eleven weeks.
2. **Incidents continue at the Q1 rate until the rewrite ships.** The allowance of 8 engineer-weeks would be gone by mid-May.
3. **The Data area does not deliver the event stream.** The fallback is to compute the failure rate from the gateway logs. It is slower to build (about two more engineer-weeks) and gives the rate per lab but not per app version.
4. **The partner API is designed in a hurry.** A public API is hard to change once partners use it. Lotte wants two design reviews with the Scheduling area before anything is published.
5. **Formia changes its interface.** Formia has told us that a new version of its case export is due in the summer. We do not know yet whether it affects the connector.

**What we will watch weekly:** the failed-sync share overall and at labs with more than 20 technicians, the number of open severity-2 incidents, and engineer-weeks spent on unplanned work against the allowance of 8.

###### Page 12 of 12

## 11. What I need from the review

1. Agreement on the choice in section 4.
2. Agreement on the three goals in section 5 as the goals Platform is measured on in Q2.
3. Help with the Data area dependency. A word from Yusuf would settle it.
4. A decision on whether the new engineer, when hired, joins the sync work or the connector work.

## Appendix: severity-2 incidents in Q1 2027

| Date | Area | What happened | Customers affected | Time to resolve |
|---|---|---|---|---|
| 11 January | Sync | Steps closed offline were reopened by a later sync from a second device | 38 labs | 6 hours |
| 23 January | API | Rate limiter blocked our own web client after a deploy | All cloud customers, 25 minutes | 25 minutes |
| 4 February | Sync | Due dates moved by the production manager were overwritten by stale edits from the app | 61 labs | 2 days |
| 17 February | Sync | Duplicate cases created when the order inbox and a user saved the same case | 22 labs | 9 hours |
| 2 March | Infrastructure | Message queue backlog delayed notifications | All cloud customers, 3 hours | 3 hours |
| 9 March | Sync | Technician app could not sync after an app update until the user signed in again | 140 labs | 1 day |
| 16 March | Sync | Steps closed offline were reopened by a stale edit, at labs with more than 20 technicians | 17 labs | 2 days |

Four of the five sync incidents (11 January, 4 February, 17 February and 16 March) come from the same cause: two writers, one of them stale, and the whole case going to the last one. The incident on 9 March was a sign-in token problem in the app and is fixed.
MD
