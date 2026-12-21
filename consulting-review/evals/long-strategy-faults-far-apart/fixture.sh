#!/usr/bin/env bash
# Writes one long strategy document (26 pages, about 10,000 words) into the current directory.
# The roadmap sheet the document links to is deliberately not written.
set -euo pipefail

cat > long-term-product-strategy.md <<'MD'
###### Page 1 of 26

# Long-term product strategy 2027–2030

**Lumeric B.V.** · Scheduling for dental laboratories

| | |
|---|---|
| Author | Tomas Engel, VP Product |
| For | Ingrid Solheim, CEO |
| Contributors | Yusuf Arda (CTO), Pieter Maas (CFO), Hanne Lindqvist (VP Sales), Carla Brandt (Customer Success) |
| Version | 0.9, draft for CEO review, 18 December 2026 |
| Decision asked | Approve the five decisions in section 5 and the Phase 1 budget at the leadership offsite on 14 January 2027 |

**Related documents**

- [Roadmap 2027–2030, full sheet (64 items with effort, owners and dependencies)](roadmap/Lumeric-roadmap-2027-2030.xlsx)
- Wallet study 2026 (212 accounts): summarised in Table A2
- Lost-deal review 2026 (160 opportunities): summarised in Table A4

**Contents**

| Section | Page |
|---|---|
| 1. Summary | 2 |
| 2. Where we are today | 4 |
| 3. Diagnosis: why growth is slowing | 5 |
| 4. Landscape, segments and market size | 7 |
| 5. Five decisions | 11 |
| 6. Product vision | 13 |
| 7. Four phases | 16 |
| 8. What we are not doing | 19 |
| 9. Investment and team | 20 |
| 10. Risks | 20 |
| 11. Roadmap extract | 21 |
| 12. How we will know | 23 |
| 13. Open questions and next steps | 24 |
| Appendix: Tables A1 to A6 | 25 |

###### Page 2 of 26

## 1. Summary

Lumeric's growth has slowed from 22% in 2024 to 9% in 2026. The cause is not sales execution and it is not the quality of the product: labs that use Lumeric rate it highly, and the ones that stay rarely complain. The cause is where the product stops.

We have won most of the small labs we are likely to win in our nine countries, and small labs leave us at nearly 14% a year, mostly because they close or are bought. The labs that are growing, mid-size labs and lab groups, no longer buy a bench schedule on its own. They buy a schedule that is connected to the design software where cases are made and to the clinics that send the orders. Lumeric's schedule is the best in the market, and it ends at the lab's door.

What lies beyond that door is large. **Our customers spend 5.8 times more outside our product than they pay us**, on software and services that sit directly around the schedule: design licences, courier booking, invoicing, order portals. Each of those euros is spent on a step that starts or ends in Lumeric.

This document proposes that between 2027 and 2030 Lumeric grows from the lab's scheduling tool into the system that carries a case from the clinic's order to the delivered work. It asks for five decisions:

1. **The bench schedule stays the core.** We extend outward from it. We do not become a design tool or an accounting package.
2. **Open the schedule to CAD/CAM.** Two-way integrations with the four design systems our customers use most, starting in 2027.
3. **Serve small labs by self-service.** No more assisted onboarding or custom work for labs with fewer than six technicians.
4. **Build for lab groups.** Planning capacity across several sites becomes the main product investment of 2027 and 2028.
5. **Enter the clinic segment.** From 2029 we sell a paid product to the clinics that order from our labs.

The goal is €14.0m of annual recurring revenue at the end of 2030, from €6.2m today. That is growth of 23% a year, against 9% in 2026. It needs €10.6m of additional product and engineering spend over the four years.

###### Page 3 of 26

The work is ordered in four phases. Each one is useful to customers on its own, and each produces the evidence that the next one needs.

| Phase | Period | What changes for the customer |
|---|---|---|
| 1. Connect | 2027 | Cases arrive in the schedule from the design software without retyping. A small lab signs up and starts alone. |
| 2. Groups | second half of 2027 to 2028 | A lab group plans the capacity of all its sites in one schedule. |
| 3. Suite | 2028 to 2029 | Courier booking, invoicing and a client portal run from the schedule. |
| 4. Clinic entry | second half of 2029 to 2030 | Clinics order, track and reschedule cases in a product of their own. |

**What I am asking for**

- Approval of the five decisions as the frame for the 2027 plan and for hiring.
- The Phase 1 budget of €1.4m.
- Agreement that Phases 2, 3 and 4 each pass a gate before they start, against the measures in section 12. Approving this document does not commit the money for them.

**What would change my mind**

Three results would send me back to this document. First, if the first two design-software integrations do not raise our win rate with mid-size labs within two quarters of release. Second, if lab groups will not pay for multi-site planning as a separate, higher tier. Third, if churn among small labs rises above 18% a year after we withdraw assisted onboarding. Each has a measure and a date in section 12.

**How to read this document**

Sections 2 and 3 are the facts and the diagnosis. Section 4 describes the market around us. Section 5 holds the decisions; if you read one section, read that one. Sections 6 and 7 describe what we would build and in what order. The rest is cost, risk and measurement. The roadmap in section 11 is an extract. The full roadmap is in the linked sheet.

**A note on numbers.** Revenue figures are annual recurring revenue (ARR) at year end, in euros. Customer counts are paying lab organisations, not sites or users. A small lab has 1 to 5 technicians and a mid-size lab 6 to 30. A lab group has more than 30 technicians or more than one production site.

###### Page 4 of 26

## 2. Where we are today

Lumeric was founded in 2015 to replace the whiteboard on the wall of a dental laboratory. A lab makes crowns, bridges, dentures, implant work and aligners to order for dental clinics. Every case passes through a chain of steps (model, design, milling or printing, ceramics, finishing, quality check) at the benches of different technicians, and every case has a date on which the patient is back in the dentist's chair. Lumeric plans those steps against the capacity of each bench. At the moment an order arrives it tells the lab which delivery date it can promise.

Today 1,240 labs in nine countries (the Netherlands, Belgium, Germany, Austria, Switzerland, Denmark, Sweden, Norway and Finland) pay for Lumeric. ARR at the end of 2026 is €6.2m.

| Segment | Definition | Customers | Average ARR per customer | ARR |
|---|---|---|---|---|
| Small labs | 1 to 5 technicians | 820 | €2,400 | €1,968k |
| Mid-size labs | 6 to 30 technicians | 365 | €7,200 | €2,628k |
| Lab groups | more than 30 technicians, or more than one site | 55 | €29,200 | €1,606k |
| Total | | 1,240 | | €6,202k |

The product has four parts. The **bench schedule** is the core: cases, steps, technicians, machines and due dates. The **date promise** calculates a delivery date from the live schedule when an order is entered. The **technician app** shows each person their queue and lets them close a step from the bench. The **order inbox** collects incoming orders, which today arrive as an email, a PDF or a phone call, and which someone at the lab then retypes into a case.

There are two editions. 1,030 customers use the cloud edition. 210 customers, most of them in Germany and Switzerland, still run Lumeric Classic on a server in the lab. Classic receives fixes and regulatory updates only, and six of our 34 engineers work on it.

What customers value is plain in the data. In their second year on Lumeric, labs deliver 94% of cases on the promised date. In their first three months the figure is 82%. Remakes caused by a skipped step fall by about a third over the same period. Our net promoter score among lab owners was 52 in the autumn survey. Nobody leaves Lumeric because the schedule is poor.

The company has 118 employees. Product and engineering is 46 people: 34 engineers, 5 product managers, 4 designers and 3 data analysts. We sell directly in all nine countries, with an inside team for small labs and field sellers for mid-size labs and groups.

###### Page 5 of 26

## 3. Diagnosis: why growth is slowing

### 3.1 Growth has more than halved in two years

| | 2023 | 2024 | 2025 | 2026 |
|---|---|---|---|---|
| ARR at year end | €4.1m | €5.0m | €5.7m | €6.2m |
| Growth on the year before | | 22% | 14% | 9% |

The 2026 figure flatters us. Of the €0.5m we added in 2026, about €0.23m came from the 4% price increase we made in January. Without it, growth would have been under 5%.

The sales team did not get worse. The number of qualified opportunities was slightly higher than in 2025, and the average seller closed as many deals. The slowdown has a structural cause, and it shows first in the customer count.

### 3.2 The small-lab base has stopped growing

| Segment | Customers at start of 2026 | Won | Lost | Customers at end of 2026 | Lost as a share of start |
|---|---|---|---|---|---|
| Small labs | 839 | 96 | 115 | 820 | 13.7% |
| Mid-size labs | 346 | 41 | 22 | 365 | 6.4% |
| Lab groups | 50 | 6 | 1 | 55 | 2.0% |
| Total | 1,235 | 143 | 138 | 1,240 | 11.2% |

We ended the year with five more customers than we began it with. The number of small labs fell by 19. Mid-size labs rose by 19 and groups by 5.

Small labs do not leave because of us. Customer Success recorded a reason for each of the 115 small labs we lost. 61 closed, usually because the owner retired. 27 were bought by a larger lab or a group. 18 moved to a rival product and 9 went back to planning by hand. So 88 of the 115, or 77%, left because the lab stopped existing as an independent business.

This is the demography of the industry, not a problem we can fix with the product. The typical small lab is one owner-technician and two or three colleagues, the owner is often past fifty-five, and there is rarely a successor. The trade associations in Germany and the Netherlands both report that the number of independent labs with fewer than six technicians has fallen every year since 2019.

We have also taken most of what can be taken. Of roughly 16,200 small labs in our nine countries, our sales team estimates that about 4,000 use scheduling software of any kind. We have 820 of them, one in five. The rest plan on a whiteboard or a spreadsheet, and the lost-deal data in the next section says they intend to keep doing so.

###### Page 6 of 26

### 3.3 We lose the larger labs for two reasons, and neither is the schedule

Sales and Product together reviewed all 160 qualified opportunities that we lost in 2026 (Table A4). Our win rate falls as labs get larger: 57% with small labs (96 won, 72 lost), 38% with mid-size labs (41 won, 66 lost) and 21% with lab groups (6 won, 22 lost).

With small labs the main reason is inertia. 33 of the 72 lost deals, 46%, ended with the lab keeping its whiteboard or spreadsheet. Price was the reason in 19, or 26%.

With mid-size labs and groups the picture is different, and it is consistent. 64 of the 88 lost deals, 73%, were lost for one of two reasons. In 43 the lab wanted a schedule that exchanges cases with its design software and we could not offer it. In 21 the lab chose a rival whose product includes an order portal for its clinics. Price was the reason in 9 of the 88, about 10%.

Both reasons come from the same change in how work reaches a lab. A clinic with an intraoral scanner sends a scan file, not a plaster impression in a box. The file lands in the lab's design software, where a designer opens a case. Only then does someone type the same case into Lumeric so that it can be scheduled. From that moment the lab has two lists of cases that drift apart whenever a due date moves or a clinic changes the order. A production manager at a larger lab told us she starts every morning by reconciling the two.

### 3.4 Customers who stay tell us the same thing

In October and November we interviewed 24 owners and production managers: 14 from mid-size labs and 10 from groups. We asked them to walk us through the last case that went wrong. 19 of the 24, or 79%, described retyping or mismatched data between Lumeric and another system without being asked about it. The owner of a 14-technician lab in Ghent put it this way: "I plan in Lumeric, and then I type the same case into three other systems. The plan is right. The other three are wrong by Thursday."

Support data agrees. Mid-size labs raised 3,900 support tickets in 2026. 1,210 of them, 31%, concerned retyped or mismatched data between Lumeric and another system. No other category is half that size.

None of these customers is about to leave. But they describe, from the inside, the reason their peers do not buy.

###### Page 7 of 26

### 3.5 The diagnosis in one paragraph

Lumeric grew by winning small labs with a better schedule. That source is exhausted. The segment is shrinking, we hold a fifth of the part of it that buys software at all, and what we lose there we lose to retirement and acquisition, not to rivals. The labs that are growing in number and in size judge a schedule by what it is connected to. We lose three of every four of those deals for want of two connections, one to the design software and one to the clinic's order, and our own customers describe the same gap as a daily cost. The product is not weak. It is too narrow for the customers who will make up the market.

## 4. Landscape, segments and market size

### 4.1 How the work is changing

Three shifts are under way, and each moves work towards the places where Lumeric is not.

**Orders are becoming files.** In 2022, 28% of the cases entered in Lumeric were flagged as digital, meaning the order arrived as a scan. In 2026 the figure is 61%. A digital order carries structured data: the tooth, the material, the shade, the clinic and the appointment date. All of it is retyped at least once today, and none of it needs to be.

**Labs are consolidating.** The number of lab groups in our nine countries has grown from about 310 in 2021 to about 420. Groups buy small and mid-size labs, keep the sites, and try to run them as one production network. A group's planning problem is different in kind from a single lab's. The question is not only which bench does this step, but also which site does this case, and whether the transport time still allows the promised date.

**Clinics are consolidating too.** Dental chains now own a growing share of clinics in the Nordic countries and the Netherlands. A chain buys lab work centrally, wants to see the status of every case in one place, and increasingly chooses labs that can give it that view.

The three shifts reinforce each other. Scanners make orders digital. Digital orders make it easy for a clinic to send work to a lab three hundred kilometres away. Distance favours groups with several sites and a courier contract. And a chain that buys centrally prefers a lab that can show it every case on one screen. A single-site lab with a good schedule and nothing connected to it is on the wrong side of each of these.

###### Page 8 of 26

### 4.2 Competitors

Most labs still compete with us by doing nothing: the whiteboard is our largest rival among small labs. Among labs that buy software we meet three products. Table A3 compares them with Lumeric feature by feature.

**Dentaflow** (Munich) has been owned since 2023 by Occlura, which makes one of the four leading design systems. Dentaflow's scheduling module is bundled with the design software at a low price. It is strong wherever the lab already runs Occlura Studio, and its schedule is weak: a list of cases by due date, with no view of capacity by bench.

**LabTrack Pro** (Manchester) has sold in the Nordic countries and in Germany since 2024. It is a broad lab-management package with invoicing, client records and price lists. Scheduling is one screen among many. It wins where the owner wants one system for the office and is content to plan production by due date.

**Cadenza Lab** (Lyon) entered Belgium and the Netherlands in 2025. It is the newest of the three, sold only in the cloud, priced per site and aimed squarely at groups.

Our advantage over all three is the same, and it is real. None of them calculates a delivery date from the live capacity of each bench. A lab that promises dates with Lumeric keeps them, and a lab that promises dates from a list does not. Our disadvantage is equally clear from the lost-deal review: each of the three connects to something that we do not.

### 4.3 Segments

We serve three segments, and they behave differently enough that a single product strategy for "labs" would be wrong for at least two of them.

**Small labs** (820 customers) buy once, use the schedule and the technician app, and rarely ask for anything else. They are price sensitive, they need help to start, and they close or are bought at a steady rate.

**Mid-size labs** (365 customers) have a production manager, run at least one design system, and feel the retyping problem every day. They expand with us when they add technicians.

**Lab groups** (55 customers) buy slowly and stay. They ask for things we do not have: one schedule across sites, roles for group planners, reporting by site.

Mid-size labs and lab groups together are 34% of our customers and 62% of our ARR. They are also where all of our net growth in customers came from in 2026.

###### Page 9 of 26

### 4.4 Market size: €180m a year across our nine countries

We sized the market from the bottom up: the number of labs in each segment, multiplied by what a lab of that size spends in a year on scheduling and production-management software (Table A1).

- Small labs: 16,200 labs at an average of €4,800 a year, or €77.8m.
- Mid-size labs: 4,300 labs at €14,600, or €62.8m.
- Lab groups: 420 groups at €93,900, or €39.4m.

That is €180m a year. Two cautions apply. The small-lab figure counts every lab, although three quarters of them buy no software at all, so the part of it that can be won in the next four years is far smaller than €77.8m. And the spend per lab comes from our own deals and from 40 interviews, not from a published source.

Measured by the number of labs, we have 5.1% of small labs, 8.5% of mid-size labs and 13.1% of groups. We estimate that the market grows by about 6% a year, almost all of it in the mid-size and group segments.

### 4.5 What labs spend around the schedule

The market for scheduling software is one measure of the opportunity. The other is what our own customers already spend on the steps on either side of the schedule.

In September and October, Customer Success asked 212 customers what they had paid in the past twelve months for software and services that sit directly before or after the schedule in the path of a case. We asked about five categories: design-software licences, courier booking and transport, invoicing and accounting, order portals for clinics, and a small group of other tools. We asked for invoices where the customer was willing to share them, and 148 of the 212 were.

The result is the number at the front of this document. These 212 customers pay Lumeric €1.62m a year. They pay other vendors €9.40m a year for the surrounding steps, which is 5.8 times as much (Table A2).

The schedule is the one place through which every case passes. Yet of everything a lab spends on the flow of a case, we receive about one euro in seven.

###### Page 10 of 26

Not all of that spend can be contested. Design licences are the largest outside category, and Decision I rules out building design software. But what remains after design licences are taken out is still more than three times what the same customers pay us.

Three things follow. First, labs already budget for these steps, so we do not have to create demand. We have to offer a better place to spend money that is already being spent. Second, each of the vendors who receives that money holds a fragment of the case record, and it is the fragments that cause the retyping described in section 3. Third, the steps are adjacent in the plainest sense. A courier is booked when the last step in the schedule closes. An invoice is raised when the case is delivered. The schedule knows both moments before any other system does.

This is the factual basis for Phase 3.

### 4.6 Clinics: the customers of our customers

There are about 68,000 dental clinics in our nine countries. A typical mid-size lab works for 60 to 90 of them, and a clinic usually works with three or four labs, each for a different kind of work.

From the clinic's side, ordering lab work is untidy. Each lab has its own form, its own portal or none, and its own way of confirming a date. When a patient's appointment moves, somebody at the clinic telephones the lab to ask whether the work can come earlier, and somebody at the lab walks to the schedule to find out. The clinic has no view of what the lab can really promise. The lab has no view of the clinic's appointment book.

Lumeric holds the one fact that would repair this: the date that the lab can actually keep. It is natural to ask whether we should offer that fact to clinics directly, in a product that clinics pay for.

It would be a different business from the one we run. The buyer is a dentist or a practice manager, not a lab owner. The price per customer would be a fraction of what a lab pays. There are more than three times as many clinics as there are labs, and they are reached through channels that we do not have. We have never sold to a clinic. The wallet study did not cover clinics, and we have no evidence of what a clinic would pay.

For these reasons we treat entering the clinic segment as an option this document does not rely on. It is described here so that the reader can see where the path of the order leads, and it is taken up again in section 6.

###### Page 11 of 26

## 5. Five decisions

The diagnosis says that the product is too narrow for the customers who will make up the market. The answer is to widen it, and the hard question is in which direction. A lab's software touches design, production, logistics, finance and the clinic, and a company of our size can do one or two of those well.

The rule we propose is simple. **Extend from the schedule, along the path of the case, and only where the schedule gives us an advantage that the incumbent in that step does not have.** The five decisions apply that rule.

### Decision I. The bench schedule stays the core

Everything we build starts from the schedule and feeds it. We do not build design software, and we do not build accounting. Where a step already has a capable incumbent that the lab is content with, as design does, we connect to it. Where the incumbent's product is a poorer version of something the schedule already knows, as with courier booking and the delivery invoice, we replace it.

The test for any proposed feature is whether it makes the date promise more accurate or lets more of the lab's work depend on it. A feature that does neither belongs to someone else.

### Decision II. Open the schedule to CAD/CAM

We build two-way integrations with the four design systems that our customers use most, beginning in 2027. A case opened in the design software appears in the schedule without retyping. A due date moved in the schedule appears in the design software.

This answers the largest single reason that we lose larger labs: 43 of the 88 lost deals. It also changes what we are in the customer's eyes, from one more system to type into to the place where the plan is true.

The integrations are owned by a permanent team, not delivered as a project. The makers of design systems change their interfaces often, and one of them, Occlura, owns a rival of ours.

### Decision III. Serve small labs by self-service

From the third quarter of 2027, a lab with fewer than six technicians signs up, sets up and gets help inside the product. We stop assisted onboarding and custom work for this segment.

This is a deliberate trade. Onboarding a small lab takes on average 11 hours of our people's time, and a mid-size lab takes 26 hours for three times the revenue. Small labs are just under a third of our ARR and two thirds of our customers, and we intend to keep them. But we will no longer spend scarce people on a segment that is shrinking for reasons outside our control. We accept that churn among small labs may rise, and we set a limit: if it passes 18% a year, we revisit this decision.

###### Page 12 of 26

### Decision IV. Build for lab groups

We make multi-site capacity planning the main product investment of 2027 and 2028, and we sell it as a separate, higher tier.

Groups are 55 of our customers and 26% of our ARR. They leave at 2% a year. They are growing in number while the other segments shrink or stand still, and they are the customers we most often fail to win: our win rate with them is 21%. What they ask for is specific. One schedule across sites. The ability to move a case to the site that has capacity, with the transport time counted in the promised date. Roles for a group planner who sees every site and a site manager who sees one.

This is also where the market is deepest. Our 2030 target of €14.0m is 3.4% of the €410m market, a share that asks for nothing heroic, and groups are the fastest road to it. The plan takes us from 55 groups to 140, at an average of €37,900 a year each.

The decision has a cost. For two years most new engineering capacity goes into features that 55 customers will use and 1,185 will not. Mid-size labs benefit from Decision II. Small labs get self-service and little else.

### Decision V. Enter the clinic segment with a paid product for clinics

From the second half of 2029 we sell a product to clinics, under the working name Lumeric Chairside. A clinic places an order and sees the date the lab can promise, calculated from the lab's live schedule. It tracks the case. When the patient's appointment moves, it asks for a new date and gets an answer at once. Chairside is paid for by the clinic, at about €2,000 a year.

The reason to do this ourselves, and not leave the clinic's side to portal vendors, is in the lost-deal review. In 21 of the 88 larger deals that we lost, the lab chose a rival that brought a clinic portal with it. Whoever holds the clinic's order has a strong say in which schedule the lab uses.

The plan assumes 1,550 paying clinics at the end of 2030, which is €3.1m of ARR. We start with the clinics that already order from our group customers, who can introduce us, and with dental chains, which buy for many clinics at once.

This decision asks the most of the company. Chairside needs a sales motion, a price point and a support model that we do not have today, and it is the reason that Phase 4 is the most expensive of the four.

###### Page 13 of 26

### 5.6 What the decisions add up to

| Finding in the diagnosis | Decision that answers it |
|---|---|
| The small-lab base is shrinking and costly to serve | III |
| Larger labs are lost for want of a link to design software | II |
| Larger labs are lost to rivals that bring a clinic portal | V, and the client portal in Phase 3 |
| Groups ask for things we do not have | IV |
| The schedule and the date promise are our one real advantage | I |

The decisions are meant to be taken together. Decision II without Decision IV wins mid-size labs and leaves the groups to Cadenza. Decision IV without Decision II builds a group schedule that is fed by retyped cases. Decision III pays for part of both, by freeing the people who onboard small labs today.

### 5.7 Alternatives we considered

**Stay the course and sell harder.** We modelled adding field sellers at the 2026 win rates. It gives growth of 10 to 12% a year for two years and less after that, because the reasons we lose deals do not change. It is the cheapest option and the one that leads most surely to a smaller company.

**Become the full lab-management suite, design included.** Rejected. Design software is a different craft with four entrenched vendors, and the lost-deal review says that labs want us to connect to their design system, not to replace it.

**Buy a portal vendor.** Considered seriously. There are two candidates of the right size. Both expect a price that we could not justify before we know whether clinics use a portal that comes from us. We return to the question at the Phase 3 gate.

**License the schedule to other vendors as a component.** Rejected. It would hand the date promise, our one advantage, to the products that we lose deals to.

## 6. Product vision

The decisions say where we will invest. This section says what the product is when the investment has been made. It is written as two visions because an order has two ends, the lab that makes the work and the clinic that asks for it, and the product looks different from each.

Neither vision is a specification. Each describes a day in 2030, so that the reader can judge whether it is a day that a customer would pay for.

###### Page 14 of 26

### 6.1 Vision A: the connected bench

It is a Tuesday in March 2030, at a lab with 22 technicians in Aarhus. At 07:40 a clinic in Randers scans a patient for a three-unit bridge and sends the order. Nobody at the lab touches it. The order arrives in Lumeric with the tooth numbers, the material, the shade and the patient's next appointment, which is ten days away. Lumeric opens the case in the lab's design software. It reserves forty minutes with a designer on Wednesday, a slot on the milling machine on Thursday and a ceramist on the following Monday, and it answers the clinic: delivery on the Wednesday before the appointment, with two days in hand.

At 10:15 on Wednesday the designer finishes early. The design software tells Lumeric, the milling slot moves forward, and the bridge appears in the ceramist's queue for Friday. On Thursday the milling machine stops for a spindle change. The production manager drags the afternoon's work to the second machine and sees at once that every promised date still holds except one, a full denture for a clinic in Viborg. She offers that clinic a new date with one click, and the clinic accepts it before lunch.

On Friday the ceramist closes the last step from the bench. Lumeric books the courier, prints the label and adds the case to the clinic's monthly invoice. The production manager has not typed a case all week.

Nothing in this description is exotic. Each step exists today in some product. What does not exist is the chain. Design systems know the case and nothing about capacity. Portals know the order and nothing about the bench. Accounting packages know the invoice and nothing about either. Lumeric is the only solution in which a clinic's order reaches the lab's schedule without anyone typing it again, and in which the date the clinic sees is calculated from the capacity of the benches that will do the work.

That is what makes the position defensible. A rival can copy a screen. It cannot easily copy a schedule that years of real cases at 1,240 labs have tuned to predict how long a ceramist needs for a six-unit bridge in a given material. Every connection we add makes that prediction worth more, because more of the lab's promises depend on it.

What Vision A asks of the product, in the order in which customers will feel it:

- no case typed twice (Phase 1);
- one schedule for every site of a group (Phase 2);
- the steps after the last bench, transport and invoice, started by the schedule (Phase 3).

###### Page 15 of 26

### 6.2 Vision B: the order network

The same week, seen from the other end. A practice manager at a clinic with six chairs in Eindhoven works with four labs: one for crown and bridge work, one for dentures, one for implant work and one that supplies aligners. Today each has its own order form. Two have a portal with a login that she can never find, one takes orders by email, and one still sends a driver with paper slips. When a patient moves an appointment she telephones the lab, waits, and hopes that the answer she is given is right.

In 2030 she opens Chairside. She sees every open case at all four labs, each with a date that the lab's schedule has calculated and stands behind. When a patient calls to bring an appointment forward by three days, she asks for an earlier date and has the answer while the patient is still on the line: yes, or yes for a rush fee, or no, and here is the earliest date. When she plans next month's implant days, she can see which lab has the capacity before she books the patients.

For the clinic, the value is fewer patients sent home because the work has not arrived. A chair that stands empty for forty minutes costs a clinic far more than the piece of lab work that was late. For the lab, the value is orders that arrive complete and a clinic that stops telephoning. For Lumeric, it is a second paying customer on every case.

Vision B also changes how we grow. Today every lab is won one at a time by a seller. In an order network, each lab that joins brings its clinics, and each clinic that joins works with three or four labs, some of which are not yet our customers. A lab that receives a tenth of its orders through Chairside has a reason to buy Lumeric that no seller had to create.

We should be honest about what is not known. We do not know what a clinic will pay, or whether it will pay at all for something that it may regard as the lab's job to provide. We do not know whether labs will welcome a product that lets their clinics see delivery dates from several labs side by side. Phase 3 is designed to give a first answer to both questions before Phase 4 spends anything.

###### Page 16 of 26

### 6.3 How the two visions fit together

Vision A is what Phases 1 to 3 build. Vision B is Phase 4. The order matters. A lab whose schedule is not connected cannot give a clinic a date worth trusting, so B without A is a portal like any other. A without B is still a good business: connected labs, work delivered on time, and a product that the larger labs will buy.

Three principles hold across both.

**One case record.** A case exists once. The design software, the schedule, the courier label, the invoice and the clinic's view are all views of that one record. Whenever we find ourselves copying data between two places, we have designed the feature wrongly.

**The promise is calculated, never typed.** A date shown to a clinic comes from the capacity of the benches. If a planner overrides it, the product shows what else moves as a result. This is the property that rivals lack, and every new feature either protects it or erodes it.

**The lab stays in charge of its clinics.** A clinic sees only what its lab chooses to show. We do not become a marketplace in which labs bid for work.

## 7. Four phases

The phases follow the path of a case: backwards from the bench to the design software, sideways across sites, forwards to delivery and invoice, and finally out to the clinic. They are ordered by evidence. Each begins with something we already know that customers want, and each ends by testing the assumption on which the next one rests.

Phase 1 rests on the lost-deal review, which is the firmest evidence we have. Phase 2 rests on what our 55 group customers ask for every quarter. Phase 3 rests on the wallet study. Phase 4 rests on the least: it is the only phase whose customer we have not yet met.

The dates below are targets for planning. Each phase has a gate (section 12), and a phase that has not passed its gate does not start.

One consequence of this ordering should be stated plainly. For most of 2027 customers will see integrations and self-service and little else that is new. The sales team has asked for the group schedule sooner. We think that the order is right, because a group schedule fed by retyped cases would multiply the problem it is meant to solve, but it means a year in which our larger prospects are asked to wait.

###### Page 17 of 26

### Phase 1. Connect (2027)

**What we build.** Two-way integrations with the design systems that our customers use. Four systems account for 83% of the digital cases in Lumeric: Formia (31%), Occlura Studio (24%), DentaSculpt (17%) and MillPath (11%). We begin with Formia and DentaSculpt, which together cover 48% and whose makers have both offered us a place in their partner programmes. A case opened in the design software appears in the schedule. A step closed or a date moved in the schedule appears in the design software. The order inbox learns to read structured digital orders, so that nobody retypes them.

In the same year small labs move to self-service: sign-up, a guided setup, and templates for the most common kinds of case. Assisted onboarding for labs with fewer than six technicians ends in the third quarter.

**Why first.** It answers the largest single reason that we lose larger labs, and it uses nothing that we do not already understand.

**What it should show.** That the win rate with mid-size labs rises from 38% once the first two integrations are live, and that small labs can start alone without churn rising above 18%.

### Phase 2. Groups (second half of 2027 to 2028)

**What we build.** A group schedule: one view of capacity across all of a group's sites. A case can be moved to another site, with the transport time counted in the date promise. Roles for group planners and site managers. Reporting of on-time delivery and utilisation by site. The two remaining integrations, Occlura Studio and MillPath, follow in 2028. So does a migration path to the cloud for the group customers that still run Classic, because a schedule across sites cannot live on a server in one lab.

**Why second.** Groups are the segment that grows, stays and pays the most per customer, and what they ask for is clear. It cannot come first, because a group schedule fed by retyped cases would multiply the retyping.

**What it should show.** That groups will pay for multi-site planning as a higher tier. The plan assumes that the average group pays €37,900 a year by 2030, against €29,200 today. We want ten groups on the new tier, at the new price, before Phase 3 begins.

###### Page 18 of 26

### Phase 3. Suite (2028 to 2029)

**What we build.** The steps after the last bench. Courier booking from the schedule, with two carriers in each country. Invoicing from closed cases, with export to the accounting packages that labs use. Price lists and quotes per clinic. And a client portal in which the lab's own clinics can see the status and the promised date of their cases. The portal is free to the clinic and is sold to the lab as part of the Suite tier.

**Why third.** The wallet study says that the money is already being spent. Customers pay other vendors 5.8 times what they pay us for the steps around the schedule. If the Suite captures a fifth of that outside spend, revenue per account more than doubles. The vendors who receive that money today each hold a fragment of the case record, and the lab would rather keep the record in one place.

**What it should show.** Two things. First, that labs will move invoicing and courier booking into Lumeric. We will read this from the share of Suite customers that send at least half of their invoices from it. Second, that clinics use the portal when it is offered. This is the first time that a clinic touches a Lumeric screen, and what clinics do with it is the evidence that Phase 4 needs.

### Phase 4. Clinic entry (second half of 2029 to 2030)

**What we build.** Lumeric Chairside, the paid product for clinics described in Vision B. Ordering against the lab's live date promise. Clinic accounts with their own sign-up and billing. Rescheduling from the clinic's side when a patient's appointment moves. One view across several labs. Administration and reporting for dental chains.

**Why last.** It depends on everything before it. The date that a clinic sees is only as good as the connected schedule behind it, and the portal in Phase 3 is how clinics come to know us at all.

**What it should deliver.** 1,550 paying clinics at the end of 2030, at about €2,000 a year. That is €3.1m of ARR, and it is the largest single step in the 2030 target (Table A5). The first clinics come through our group customers. The chains come through a small clinic sales team that we would hire during 2029.

Phase 4 is also where the company changes most. Until then every customer is a lab and every seller knows how a lab works. From 2029 we would have two kinds of customer, two price lists and two support queues, and we would need people who know how a dental practice buys.

###### Page 19 of 26

### 7.5 What the phases add up to

| | 2026 | 2027 | 2028 | 2029 | 2030 |
|---|---|---|---|---|---|
| ARR at year end | €6.2m | €7.4m | €8.8m | €10.5m | €14.0m |
| Growth on the year before | 9% | 19% | 19% | 19% | 33% |

From €6.2m to €14.0m in four years is growth of 23% a year. The path is not even. The first three years run at 19%, which is what the integrations, the group tier and the Suite add between them. The step in 2030 is the first full year of Chairside. Table A5 shows where the 2030 figure comes from, segment by segment.

The plan for labs is cautious in two respects. It assumes almost no growth in the number of small labs (820 to 840), because the segment is shrinking and we will have stopped onboarding it by hand. And it assumes only a small rise in what a small or a mid-size lab pays. The weight is carried by the number of mid-size labs (365 to 460) and, above all, by groups (55 to 140, at a higher price).

## 8. What we are not doing

A strategy is also a list of refusals. To keep the next four years focused, we state plainly what Lumeric will not do.

- **We will not build an app for patients.** The patient belongs to the clinic. Appointment reminders, treatment plans and payment are the clinic's business, and there are good products for them.
- **We will not make or sell hardware.** Milling machines, printers and scanners are a capital business with service networks. We connect to the machines in the schedule and we stop there.
- **We will not handle insurance claims.** Billing to insurers differs in each of our nine countries and has nothing to do with scheduling.
- **We will not enter veterinary or hearing-aid laboratories.** The workflows look similar from a distance. The buyers, the regulations and the materials are different.
- **We will not build a general-purpose ERP.** Lumeric is for dental laboratories. We will not generalise the schedule for other kinds of workshop.

None of these is on the roadmap, and none will be added to it without a revision of this document.

###### Page 20 of 26

## 9. Investment and team

Product and engineering is 46 people today. The plan grows it to 61 by the end of 2029: 11 more engineers, 2 product managers, 1 designer and 1 data analyst. Hiring follows the phases (Table A6): four people for Phase 1, five for Phase 2, three for Phase 3 and three for Phase 4.

The additional spend on product and engineering, over and above today's run rate, is €1.4m for Phase 1, €2.3m for Phase 2, €2.9m for Phase 3 and €3.6m for Phase 4. That is €10.6m over the four years. The figures cover salaries, contractors for the integrations and the fees of the design vendors' partner programmes. They do not cover sales, marketing or support for Chairside. Pieter and Hanne will size those once the Phase 3 portal has given us numbers to size them with.

Three points on how the team would work.

**A standing integrations team.** Integrations are not a project that ends. From 2027 one team of six owns every connection to a design system, with its own on-call rota and its own measure: the share of digital cases that arrive without retyping.

**Design partners for each phase.** Each phase is built with a small number of customers who have agreed to use early versions and to pay the new price if it works. We have five mid-size labs signed for Phase 1, and we are asking ten groups for Phase 2.

**Classic.** Six engineers stay on Classic through 2027. The migration path for groups in Phase 2 should reduce that number, but this document does not set an end date for Classic. 210 customers run it, and some of them are among our largest.

## 10. Risks

The plan is exposed in six places. The table on the next page gives each risk with our view of its likelihood, what it would cost, what we would do and who owns it.

The risk that worries me most is the first. Occlura owns Dentaflow, and 24% of our customers' digital cases are designed in Occlura Studio. If Occlura declines to give us partner access, we can still read and write its export files, which is slower and breaks whenever the format changes. The second is churn among small labs: the segment is almost €2.0m of ARR, and we are changing how we serve all of it at once.

###### Page 21 of 26

| # | Risk | Likelihood | What it would cost | What we do about it | Owner |
|---|---|---|---|---|---|
| 1 | Occlura refuses or delays access to Occlura Studio | High | 24% of digital cases stay unconnected, and labs on Occlura stay hard to win | Start with Formia and DentaSculpt. Build on Occlura's file export if the partner route closes | Yusuf |
| 2 | Churn among small labs rises sharply when assisted onboarding ends | Medium | Up to €2.0m of ARR is exposed | Test self-service setup with 50 new small labs before withdrawal. Limit of 18% | Carla |
| 3 | Groups will not pay for a higher tier | Medium | Phase 2 earns its cost back slowly, and the group ARR in the plan is not reached | Test the price with ten design-partner groups before general release | Hanne |
| 4 | Integrations take longer than planned | High | Phase 1 slips and every later phase slips with it | Contractors who know each design system. One integration at a time | Yusuf |
| 5 | A rival matches the date promise | Low | Our advantage narrows to data and habit | Keep investing in the prediction model, trained on the cases of 1,240 labs | Tomas |
| 6 | We cannot hire 15 people in three years | Medium | Phases slip by a quarter or more | Hire in two cities. Use contractors for integrations | Yusuf |

Two risks are not in the table because they belong to the company and not to the product plan: the cost and difficulty of building a commercial team for clinics, and a possible change of ownership at one of the design vendors. Both are noted in section 13.

## 11. Roadmap extract

The full roadmap has 64 items. The table on the next two pages shows 22 of them, the items that carry each phase. Effort estimates, owners and dependencies for all 64 items are in the linked sheet and are not repeated here.

Sizes are rough. S is less than one engineer-quarter, M is one to three, and L is more than three. The quarter is the one in which we expect the item to reach customers, not the one in which work begins.

The extract leaves out three kinds of item that make up most of the other 42: maintenance of Classic, work on reliability and security, and the smaller improvements to the schedule and the technician app that customers ask for each quarter. Those continue at roughly today's level throughout.

###### Page 22 of 26

| Ref | Item | Phase | Reaches customers | Decision | Size |
|---|---|---|---|---|---|
| R-01 | Formia integration: a case opened in Formia appears in the schedule | 1 | Q2 2027 | II | L |
| R-02 | DentaSculpt integration, same scope | 1 | Q3 2027 | II | L |
| R-04 | Status back to the design software: step closed, due date moved | 1 | Q4 2027 | II | M |
| R-06 | Self-service sign-up and guided setup for small labs | 1 | Q2 2027 | III | M |
| R-09 | End of assisted onboarding for labs with fewer than six technicians | 1 | Q3 2027 | III | S |
| R-11 | Order inbox reads structured digital orders | 1 | Q4 2027 | I, II | M |
| R-14 | Group schedule: capacity of all sites in one view | 2 | Q1 2028 | IV | L |
| R-15 | Move a case between sites, with transport time in the date promise | 2 | Q2 2028 | IV | L |
| R-17 | Roles for group planners and site managers | 2 | Q1 2028 | IV | M |
| R-19 | Group reporting: on-time delivery and utilisation by site | 2 | Q3 2028 | IV | M |
| R-21 | Occlura Studio and MillPath integrations | 2 | Q4 2028 | II | L |
| R-23 | Migration from Classic to cloud for group customers | 2 | Q4 2028 | IV | L |

A note on the first six items. R-01 and R-02 are the two on which the Phase 1 gate depends, and they are the two largest pieces of work that the team has taken on since the cloud edition. Yusuf's estimate is that each needs four engineers for two quarters, and that the second goes faster than the first because the case model is shared. R-04 is smaller than it looks, since the hard part of writing status back is agreeing with the design vendor which system wins when both have changed. R-09 is a change in how Customer Success works, not a piece of software, and it is in the roadmap so that its date is visible next to R-06.

A note on R-21. The Occlura Studio integration is placed late on purpose. If Occlura grants partner access, we can bring it forward to the first half of 2028. If it does not, the work is larger and less certain, and we would sooner learn that after the first two integrations have shown what a good one is worth.

###### Page 23 of 26

| Ref | Item | Phase | Reaches customers | Decision | Size |
|---|---|---|---|---|---|
| R-27 | Courier booking from the schedule, two carriers per country | 3 | Q1 2029 | I | L |
| R-29 | Invoicing from closed cases, with export to accounting packages | 3 | Q2 2029 | I | L |
| R-31 | Client portal: a lab's clinics see status and promised dates | 3 | Q4 2028 | I, V | M |
| R-34 | Price lists and quotes per clinic | 3 | Q2 2029 | I | M |
| R-36 | Suite packaging and pricing | 3 | Q3 2029 | I | S |
| R-41 | Chairside: clinic ordering against the live date promise | 4 | Q3 2029 | V | L |
| R-43 | Clinic accounts, sign-up and billing | 4 | Q3 2029 | V | L |
| R-47 | Rescheduling from the clinic when the patient's appointment moves | 4 | Q1 2030 | V | M |
| R-52 | One clinic view across several labs | 4 | Q2 2030 | V | L |
| R-58 | Administration and reporting for dental chains | 4 | Q4 2030 | V | M |

## 12. How we will know

Each phase has two or three measures, a level that counts as success and a date on which we read it. The gate for the next phase is a review of those measures by the leadership team.

| Phase | Measure | Today | Target | Read in |
|---|---|---|---|---|
| 1 | Win rate with mid-size labs | 38% | 45% or more in the two quarters after the first two integrations are live | Q2 2028 |
| 1 | Digital cases created without retyping, at labs with an integration | 0% | 70% | Q4 2027 |
| 1 | Churn among small labs | 13.7% | No higher than 18% | Q4 2027 and Q4 2028 |
| 2 | Groups on the multi-site tier at the new price | 0 | 10 | Q3 2028 |
| 2 | Win rate with groups | 21% | 30% | Q4 2028 |
| 3 | Suite customers that send at least half of their invoices from Lumeric | none yet | 40% | Q4 2029 |
| 3 | Clinics per Suite lab that open the portal at least once a month | none yet | 25 | Q4 2029 |
| 4 | Paying clinics | 0 | 1,550 | Q4 2030 |

Two measures hold for the whole period. ARR is read against the path in section 7.5 every quarter. And on-time delivery in the second year stays at or above 94%: if connecting the schedule to other systems makes the promise less reliable, we have damaged the thing that the strategy stands on.

###### Page 24 of 26

**How a gate works.** A gate is a two-hour review, not a ceremony. Product presents the measures for the phase that is ending, together with what was learned that the measures do not show. The leadership team chooses one of three outcomes: start the next phase as planned, start it with a changed scope, or hold it for two quarters and say what evidence would release it. The budget for a phase is committed only at its gate.

I would expect at least one of the three gates to end in a change of scope. The plan is a sequence of bets, and its value lies in the order of the bets, not in every one of them coming in.

## 13. Open questions and next steps

Five questions are open, and I would sooner list them than have them found.

1. **When does Classic end?** The plan keeps six engineers on it through 2027 and offers groups a way to move. It does not say what happens to the other customers on Classic, or when. A decision is needed in 2027, and it belongs with Yusuf and Carla.
2. **What is the price of the group tier?** The plan assumes an average of €37,900 a year per group by 2030. Hanne will test prices with the design-partner groups and report in March.
3. **Do we build the portal or buy one?** See section 5.7. We decide at the Phase 3 gate.
4. **What does the commercial side of Chairside cost?** This document covers product and engineering. A clinic sales team, marketing to dentists and a support queue for clinics are not in the €10.6m.
5. **Is nine countries the right frame?** Every figure here is for the countries where we sell today. The United Kingdom and France are each larger than any of them. We have not studied either.

**Next steps**

| When | What | Who |
|---|---|---|
| 14 January 2027 | Leadership offsite: the five decisions and the Phase 1 budget | Ingrid |
| February 2027 | Hiring for Phase 1 begins: three engineers and one product manager | Yusuf, Tomas |
| By end of March 2027 | Partner agreements signed with Formia and DentaSculpt | Yusuf |
| By end of March 2027 | Group-tier price test reported | Hanne |
| April 2027 | Ten design-partner groups confirmed for Phase 2 | Hanne, Tomas |
| Q3 2027 | Self-service live; assisted onboarding of small labs ends | Carla |
| Q2 2028 | Phase 1 gate | Leadership team |

###### Page 25 of 26

## Appendix

**Table A1. Market for scheduling and production-management software for dental laboratories, nine countries, 2026**

| Segment | Labs | Average spend per lab per year | Market per year |
|---|---|---|---|
| Small labs (1 to 5 technicians) | 16,200 | €4,800 | €77.8m |
| Mid-size labs (6 to 30 technicians) | 4,300 | €14,600 | €62.8m |
| Lab groups | 420 | €93,900 | €39.4m |
| Total | 20,920 | | €180.0m |

Lab counts are from the national trade associations and our CRM. Spend per lab is from our own closed deals and from 40 interviews with lab owners. A wider definition, which adds the rest of Europe (31 countries in all) and the adjacent categories of Table A2 other than design licences, gives about €410m. This document uses the nine-country figure unless it says otherwise.

**Table A2. Wallet study 2026: what 212 customers paid in the past twelve months for the steps around the schedule**

| Segment | Customers in the study | Paid to Lumeric (€k) | Paid to other vendors (€k) | Outside spend as a multiple of Lumeric spend | Median multiple per customer |
|---|---|---|---|---|---|
| Small labs | 118 | 283 | 311 | 1.1x | 1.0x |
| Mid-size labs | 64 | 461 | 784 | 1.7x | 1.5x |
| Lab groups | 30 | 876 | 8,301 | 9.5x | 8.2x |
| All customers in the study | 212 | 1,620 | 9,396 | 5.8x | 1.4x |

Outside spend by category, all 212 customers: design-software licences €3,946k; courier booking and transport €2,725k; invoicing and accounting €1,222k; order portals for clinics €846k; other tools €657k; total €9,396k. Figures are from invoices for 148 customers and from the customer's own estimate for 64.

**Table A3. Lumeric and the three products we meet in deals**

| | Lumeric | Dentaflow | LabTrack Pro | Cadenza Lab |
|---|---|---|---|---|
| Based in | Utrecht | Munich | Manchester | Lyon |
| Sold in our countries since | 2015 | 2019 | 2024 | 2025 |
| Estimated lab customers in our nine countries | 1,240 | 900 | 350 | 120 |
| Schedule with capacity per bench | Yes | No, list by due date | No, list by due date | Partly, per department |
| Delivery date calculated from live capacity | Yes | No | No | No |
| Two-way link with design software | No (Phase 1) | Yes, Occlura Studio only | No | Yes, two systems |
| A clinic's order reaches the schedule without retyping | No, order inbox is retyped | Yes, since 2025 (Dentaflow Connect) | Partly, portal orders are scheduled by hand | Yes, since launch |
| Planning across sites | No (Phase 2) | No | Partly | Yes |
| Invoicing | No (Phase 3) | Through a partner | Yes | Yes |
| List price per year for a lab with 12 technicians | €7,400 | €5,900 with the design bundle | €8,200 | €9,600 |

###### Page 26 of 26

**Table A4. Lost-deal review 2026: main reason for each of 160 qualified opportunities lost**

| Main reason | Small labs | Mid-size labs | Lab groups | Total |
|---|---|---|---|---|
| No exchange of cases with the lab's design software | 9 | 31 | 12 | 52 |
| Kept the whiteboard or spreadsheet | 33 | 8 | 0 | 41 |
| Price | 19 | 8 | 1 | 28 |
| Chose a rival whose product includes a clinic order portal | 3 | 14 | 7 | 24 |
| Other, or no decision | 8 | 5 | 2 | 15 |
| Total | 72 | 66 | 22 | 160 |

One reason was recorded per deal, by the seller and a product manager together, from the seller's notes and where possible from a call with the lab.

**Table A5. Where the 2030 ARR comes from**

| Segment | Customers 2026 | ARR 2026 | Customers 2030 | Average ARR per customer 2030 | ARR 2030 |
|---|---|---|---|---|---|
| Small labs | 820 | €2.0m | 840 | €2,500 | €2.1m |
| Mid-size labs | 365 | €2.6m | 460 | €7,600 | €3.5m |
| Lab groups | 55 | €1.6m | 140 | €37,900 | €5.3m |
| Clinics (Chairside) | none | none | 1,550 | €2,000 | €3.1m |
| Total | | €6.2m | | | €14.0m |

**Table A6. Additional product and engineering investment by phase**

| Phase | Period | People hired | Additional spend |
|---|---|---|---|
| 1. Connect | 2027 | 4 | €1.4m |
| 2. Groups | second half of 2027 to 2028 | 5 | €2.3m |
| 3. Suite | 2028 to 2029 | 3 | €2.9m |
| 4. Clinic entry | second half of 2029 to 2030 | 3 | €3.6m |
| Total | | 15 | €10.6m |

**Sources and method**

- Customer, ARR, churn and win-rate figures are from our billing system and CRM at 30 November 2026, projected to year end for the three deals due to close in December.
- The interviews in section 3.4 were carried out by Product and Customer Success in October and November 2026. Notes are in the research folder.
- The wallet study was carried out by Customer Success in September and October 2026. The 212 customers are those that answered out of 400 that were asked. They were not chosen to be representative of the customer base by segment.
- Rival feature data in Table A3 is from the vendors' public material, from demonstrations given to prospects who shared them with us, and from three former users of each product. Customer counts for rivals are estimates by our sales team.
- The 2030 figures are a plan, not a forecast. They assume that each phase passes its gate on the date shown.
MD

