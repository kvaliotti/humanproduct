#!/usr/bin/env bash
set -e
mkdir -p analyses

cat > analyses/marrow-and-vine.md <<'MD'
# Marrow & Vine: sales call analysis

**Calls:** discovery (6 Oct 2026) and demo (21 Oct 2026), merged
**Source files:** `transcripts/marrow-and-vine_2026-10-06_discovery.txt`, `transcripts/marrowvine_2026-10-21_demo.txt`
**Prospect:** Odile Ferrant, Director of Operations. Teodor Ilves, GM at Canal Street, joined the demo.
**Our side:** Jonas Albrecht (AE), Wren Okafor (solutions engineer, demo only)
**Context:** 9 restaurants, about 310 hourly staff, around 30 of them shared across sites. Each GM builds the schedule their own way (spreadsheets, a paper grid) and swaps happen in group chats. Tried HotSeat in 2024. Next step: pilot proposal for two locations by 23 Oct.

## 1. Pain points of the prospect

1. **Sunday-night merging.** Odile checks nine schedules by hand every Sunday for budget and double-bookings. It takes four hours or more. (persistent)
2. **Swaps happen in the group chat.** Staff trade shifts without telling the GM, so the posted schedule is wrong on the day. (persistent)
3. **Same-day callouts pull GMs off the floor.** When someone cancels shortly before service, the GM phones around for cover, with no list of who is free. (persistent)
4. **Penalty pay in Eastmere.** Two locations fall under a 14-day scheduling rule and paid $11,400 in penalties last quarter. She can't prove every change was caught. (persistent)

## 2. Exact quotes of wording used to describe pain points

**Sunday-night merging**
- *"I spend my Sunday nights playing Tetris with people's lives."* [Oct 6]
- *"Four hours if it's clean. It's never clean."* [Oct 6]

**Swaps happen in the group chat**
- *"The schedule on the wall and the schedule in the group chat are two different schedules."* [Oct 6]
- *"Last Saturday I had two people show up for the same bar shift and nobody on the pass."* (Teodor) [Oct 21]

**Same-day callouts pull GMs off the floor**
- *"Somebody texts at four that they can't make a five o'clock, and my GM is on the phone for forty minutes instead of running the floor."* [Oct 6]
- *"There's no list. The good GMs have favourites, and the favourites burn out."* [Oct 6]

**Penalty pay in Eastmere**
- *"Eleven thousand four hundred dollars last quarter. For moving shifts."* [Oct 6]

## 3. Desired outcomes of the prospect

1. **Schedules out 14 days ahead everywhere.** Not only at the two locations where the law requires it.
2. **Swaps approved in one place.** The GM says yes or no, and the schedule updates.
3. **GMs at an hour a week.** Down from about five, so they are on the floor.

## 4. Exact quotes of wording used to describe outcomes

**Schedules out 14 days ahead everywhere**
- *"I want the schedule out fourteen days ahead at every location, not just the two where it's the law."* [Oct 6]

**Swaps approved in one place**
- *"I want swaps to go through one place where the GM says yes or no."* [Oct 6]

**GMs at an hour a week**
- *"An hour a week on scheduling. Not five. They're supposed to be on the floor."* [Oct 6]

## 5. Objections of the prospect, including implied risks

1. **The last scheduling tool was abandoned.** HotSeat went to all nine locations in 2024 and the GMs went back to spreadsheets within a month. (persistent)
2. **No twelve-month contract before December.** She wants a month-to-month pilot at two locations first. (new on Oct 21)
3. **No change at nine locations in December.** Their biggest month. (persistent)

## 6. Exact quotes of wording used to describe objections

**The last scheduling tool was abandoned**
- *"We tried HotSeat in 2024. Rolled it out to all nine. Half the GMs were back on spreadsheets inside a month."* [Oct 6]
- *"HotSeat wanted me at a computer."* (Teodor) [Oct 21]

**No twelve-month contract before December**
- *"I'm not signing a twelve-month contract before we've been through one December with it."* [Oct 21]

**No change at nine locations in December**
- *"I'm not changing how nine locations schedule in the middle of December."* [Oct 6]

## 7. Decision criteria: what they will judge us and the alternatives by

1. **GMs will use it on a phone.** In the ten minutes between lunch and dinner. This is the test that HotSeat failed.
2. **One person, several locations.** It must stop shared staff being double-booked.
3. **Sales forecast from Tillpoint.** A nice-to-have, in her words.

## 8. Exact quotes of wording used to describe decision criteria

**GMs will use it on a phone**
- *"If my GMs won't open it on their phone between lunch and dinner, it's dead."* [Oct 6]

**One person, several locations**
- *"It has to know that one person can work at more than one location and stop me double-booking them."* [Oct 6]

**Sales forecast from Tillpoint**
- *"That one's a nice-to-have. The first two aren't."* [Oct 6]

## 9. What it would take to convert them

1. A month-to-month pilot at Canal Street and Harbor through the end of December, with all nine locations and an annual contract in January if it holds.
2. Teodor builds a real Canal Street week on his own phone, starting from last week's copy, in under 20 minutes.
3. A change log for the two Eastmere locations that shows every edit inside the 14-day window, set against the $11,400 penalty figure.
4. A one-page cost sheet for Bashir (finance): two locations now, nine later. No promise of zero penalties.

## 10. What would hook them

- **Sundays back:** "Stop being the human merge button."
- **Built for the floor:** "A week built on a phone between lunch and dinner."
- **One schedule:** "The wall and the group chat finally say the same thing."

**Words to use:** on the floor, on a phone, copy last week, fourteen days out
**Words to avoid:** dashboard, platform, labour optimisation

**Follow-ups to confirm**
- Will our side approve month-to-month for two locations? Answer promised by 23 Oct.
- Teodor's login, promised for 21 Oct.
- What Bashir's sign-off threshold is.
MD

cat > analyses/tidewell-pharmacy.md <<'MD'
# Tidewell Pharmacy: sales call analysis

**Calls:** discovery (8 Oct 2026) and follow-up with IT (27 Oct 2026), merged
**Source files:** `transcripts/tidewell-pharmacy_2026-10-08_discovery.txt`, `transcripts/tidewell-pharmacy_2026-10-27_followup.txt`
**Prospect:** Marguerite Sokol, VP Pharmacy Operations. Anders Pell, Manager of IT and Payroll Systems, joined the follow-up.
**Our side:** Jonas Albrecht (AE), Wren Okafor (solutions engineer, follow-up only)
**Context:** 22 pharmacies, about 70 pharmacists (8 of them floaters) and 160 technicians. Schedules in StaffGrid since 2019, payroll in PayNorth, credentials in an HR spreadsheet. Next step: security pack, PayNorth sandbox and a CFO one-pager from us; target is floaters live by mid-January.

## 1. Pain points of the prospect

1. **A pharmacist calling out shuts the counter.** Without a licensed pharmacist the counter cannot open. The coordinator phones the eight floaters one by one, and three times since June Marguerite has driven to a store herself. (persistent)
2. **Licence and credential rules live outside the schedule.** StaffGrid lets a manager publish a day with no pharmacist, and it knows nothing about expiry dates. A technician worked nine days on a lapsed registration and the state inspector found it. (persistent)

## 2. Exact quotes of wording used to describe pain points

**A pharmacist calling out shuts the counter**
- *"If a pharmacist calls out at six a.m., it's me driving forty minutes to go open up Harlow Street."* [Oct 8]
- *"My coordinator starts phoning floaters. There are eight of them and she calls them one by one from a list on paper."* [Oct 8]

**Licence and credential rules live outside the schedule**
- *"It will happily let a store manager publish a Tuesday with two technicians and no pharmacist."* [Oct 8]
- *"Every pharmacist has a state licence, every technician has a registration, and they all expire on different dates."* [Oct 8]
- *"Today all of that is in a spreadsheet that HR owns."* [Oct 8]
- *"In March we had a technician working for nine days on a lapsed registration. We found out from the state inspector, not from our own system."* [Oct 8]
- *"The next one is a fine and my name in the letter."* [Oct 8]

## 3. Desired outcomes of the prospect

1. **Rule-breaking shifts cannot be published.** Hard blocks, not warnings. (persistent; shown in the demo on Oct 27)
2. **An open shift goes to every floater at once.** The first qualified one takes it and nobody dials.
3. **Something to show the inspector in February.** The licence block working on real people.

## 4. Exact quotes of wording used to describe outcomes

**Rule-breaking shifts cannot be published**
- *"I want it to be impossible to publish a shift that breaks a rule. No pharmacist, no publish."* [Oct 8]
- *"Hard blocks. I've got warnings. Nobody reads warnings."* [Oct 8]

**An open shift goes to every floater at once**
- *"I don't want my coordinator dialling. And I don't want to be the ninth floater."* [Oct 8]

**Something to show the inspector in February**
- *"If I can show her the licence block working on real people, even eight of them, that's worth more to me than a spreadsheet of savings."* [Oct 27]

## 5. Objections of the prospect, including implied risks

1. **Two years left on the StaffGrid contract.** The CFO may not pay two vendors. (persistent)
2. **IT will not run two systems side by side.** Anders accepts a start with the floater pool only. (new on Oct 27, partly resolved)
3. **Security review takes three weeks.** And he wants the PayNorth sandbox tested at the same time, before anyone signs. (new on Oct 27)

## 6. Exact quotes of wording used to describe objections

**Two years left on the StaffGrid contract**
- *"We've got two years left on the StaffGrid contract. I'm not sure my CFO pays for two scheduling systems at once."* [Oct 8]

**IT will not run two systems side by side**
- *"I'm not running two scheduling systems in parallel for two years."* (Anders) [Oct 27]

**Security review takes three weeks**
- *"I'm not doing three weeks of paperwork to find out afterwards that the pay codes don't map."* (Anders) [Oct 27]

## 7. Decision criteria: what they will judge us and the alternatives by

1. **The pharmacist rule is a hard block.** Seen in the first five minutes of the follow-up; she called it the thing she needed to see. (resolved)
2. **Hours post to PayNorth with their fourteen pay codes.** No file export, and proven in their sandbox.
3. **Price comes after those two.**

## 8. Exact quotes of wording used to describe decision criteria

**The pharmacist rule is a hard block**
- *"If it lets a manager publish a day with no pharmacist on it, we're done talking."* [Oct 8]

**Hours post to PayNorth with their fourteen pay codes**
- *"If your answer is export a file and upload it, that's what we do now, and I'm not buying the same thing twice."* [Oct 8]
- *"I'll want to see that with our codes, not yours."* (Anders) [Oct 27]

**Price comes after those two**
- *"Price matters after those two. Not before."* [Oct 8]

## 9. What it would take to convert them

1. A sandbox connected to their PayNorth test account, posting floater hours across their fourteen pay codes, running while the security review is under way.
2. Credentials for all 230 pharmacists and technicians loaded from the HR spreadsheet, with the lapsed-registration block shown on a real record.
3. The eight floaters live by mid-January, so there is a month of use before the February inspection.
4. A one-page note for the CFO on why this sits beside StaffGrid for now instead of replacing it.

## 10. What would hook them

- **Compliance first:** "No pharmacist, no publish."
- **Out of the car:** "The open shift reaches all eight floaters at once."
- **Inspector-ready:** "Show the licence block working before February."

**Words to use:** hard block, licensed, floaters, inspector, PayNorth
**Words to avoid:** overtime savings (raised twice by us, never taken up by them), warnings, coffee-shop examples

**Follow-ups to confirm**
- Has Marguerite spoken to the CFO about paying two vendors?
- Security pack, promised for 27 Oct.
- HR credential spreadsheet from their side.
MD

cat > analyses/brackenridge-outfitters.md <<'MD'
# Brackenridge Outfitters: sales call analysis

**Call:** discovery (15 Oct 2026)
**Source file:** `transcripts/brackenridge-outfitters_2026-10-15_discovery.txt`
**Prospect:** Halle Quist, COO
**Our side:** Jonas Albrecht (AE)
**Context:** 6 outdoor-gear stores, about 60 staff year-round and about 140 in November and December. Shared calendars and a whiteboard per store, which work for the year-round staff. Next step: pricing for both headcounts and a setup timeline from us by 16 Oct.

## 1. Pain points of the prospect

1. **No-shows on peak days, found out at the register.** Eleven seasonal staff did not turn up last Black Friday. Managers called whoever they could think of, with no list of who was free.
2. **Seasonal availability goes stale on paper.** About 80 seasonal hires fill in a paper form on hiring day. Class timetables change and by the second week the form is wrong.

## 2. Exact quotes of wording used to describe pain points

**No-shows on peak days, found out at the register**
- *"Last Black Friday I had eleven no-shows across six stores and I found out at the register."* [Oct 15]
- *"There's no list of who's free and who's trained on the register. One manager drove to a kid's house."* [Oct 15]

**Seasonal availability goes stale on paper**
- *"We don't have a scheduling problem, we have a November problem."* [Oct 15]
- *"Then the student's class timetable changes, or they get a second job, and the form is wrong by week two."* [Oct 15]

## 3. Desired outcomes of the prospect

1. **Seasonal staff keep their own availability up to date.** The manager builds the schedule from that.
2. **A standby list that fills a no-show within the hour.** Without Halle stepping in.

## 4. Exact quotes of wording used to describe outcomes

**Seasonal staff keep their own availability up to date**
- *"The seasonal people put their own availability in, on their phone, and change it themselves when their classes change."* [Oct 15]

**A standby list that fills a no-show within the hour**
- *"When someone doesn't show, there's a standby list and the shift is filled inside an hour, not by me."* [Oct 15]

## 5. Objections of the prospect, including implied risks

1. **Paying for peak seats all year.** She walked away from a vendor that priced on 140 seats for twelve months.
2. **Setup may take too long.** Hiring day is 7 November. If setup takes six weeks, she waits a year.
3. **Year-round staff will not move now.** That part works and she will not change it mid-season.

## 6. Exact quotes of wording used to describe objections

**Paying for peak seats all year**
- *"They wanted a twelve-month contract at a hundred and forty seats and a implementation partner. I closed the tab."* [Oct 15]

**Setup may take too long**
- *"It's mid-October. If this takes six weeks to set up, it's next year's conversation."* [Oct 15]

**Year-round staff will not move now**
- *"I'm not going to make my managers change something that works in the middle of the season."* [Oct 15]

## 7. Decision criteria: what they will judge us and the alternatives by

1. **Price follows headcount.** What she pays in February for 60 people against December for 140.
2. **Live for availability by hiring day.** The week of 7 November.
3. **A student sets it up on a phone alone.** There are no trainers.
4. **A store manager can run it without her.**

## 8. Exact quotes of wording used to describe decision criteria

**Price follows headcount**
- *"I'm not paying for a hundred and forty seats in February when I've got sixty people on the floor."* [Oct 15]

**Live for availability by hiring day**
- *"Hiring day is November seventh. I'd want the seasonal people entering availability that week."* [Oct 15]

**A student sets it up on a phone alone**
- *"It has to be something a nineteen-year-old sets up on their phone in five minutes with nobody showing them."* [Oct 15]

**A store manager can run it without her**
- *"If they need to call me to fix it, it's worse than the whiteboard."* [Oct 15]

## 9. What it would take to convert them

1. Two prices in writing: 60 staff in February and 140 in December.
2. A setup timeline that has the 80 seasonal hires entering availability in the week of 7 November, with no more than an hour needed from each store manager.
3. A standby list tested on one busy Saturday before Black Friday.

## 10. What would hook them

- **The November problem:** "Built for the eighty people you hire in three weeks."
- **Pay for who's on the floor:** "Sixty seats in February, a hundred and forty in December."
- **Black Friday:** "Know about the no-show before the register does."

**Words to use:** seasonal, November, hiring day, standby list, on the floor
**Words to avoid:** annual contract, implementation partner, replace your whiteboard

**Follow-ups to confirm**
- Pricing and timeline promised for Friday 16 Oct. She will hire a temp agency if it slips to Monday.
- Whether Corin (finance) needs anything.
MD

cat > analyses/calder-street-fitness.md <<'MD'
# Calder Street Fitness: sales call analysis

**Call:** discovery (13 Oct 2026)
**Source file:** `transcripts/calder-street-fitness_2026-10-13_discovery.txt`
**Prospect:** Ines Habib, Head of Studio Operations
**Our side:** Jonas Albrecht (AE)
**Context:** 7 boutique fitness studios, about 95 instructors, most of them contractors who teach at several studios and are paid per class. Member bookings run in ClassPilot; the instructor rota is a spreadsheet plus a group chat. Next step: demo of substitute requests on 29 Oct.

## 1. Pain points of the prospect

1. **An instructor cancels and the class has no teacher.** Cancellations come in by text shortly before class, and the front desk hunts for a substitute.
2. **Substitute requests run through a group chat.** Instructors trade classes among themselves, and the rota is out of date by midweek.
3. **Pay per class is reconciled by hand.** Payroll has to work out who really taught each class.

## 2. Exact quotes of wording used to describe pain points

**An instructor cancels and the class has no teacher**
- *"An instructor texts at five-forty that she's sick, and I've got twenty-two people booked into a six a.m. spin class and nobody to teach it."* [Oct 13]

**Substitute requests run through a group chat**
- *"Ninety-five people in one group chat. Someone posts can anyone cover my Thursday, and I find out who taught it when the members complain."* [Oct 13]

**Pay per class is reconciled by hand**
- *"Every month I pay someone for a class they gave away, and I don't pay the person who taught it."* [Oct 13]

## 3. Desired outcomes of the prospect

1. **A substitute is found without the front desk.** The request goes out once and comes back with a name.
2. **One rota that instructors trust.**
3. **Pay follows whoever taught the class.**

## 4. Exact quotes of wording used to describe outcomes

**A substitute is found without the front desk**
- *"I want the sub request to go out once and come back with a name, without my front desk in the middle."* [Oct 13]

**One rota that instructors trust**
- *"One place that's true. That's all."* [Oct 13]

**Pay follows whoever taught the class**
- *"Whoever's name is on the class when it ends is who gets paid."* [Oct 13]

## 5. Objections of the prospect, including implied risks

1. **The last staff tool was dropped.** They bought ClassPilot's staff module two years ago and instructors stopped using it within months.
2. **Contractors can't be told what to install.** Instructors are not employees, and she cannot make an app mandatory.

## 6. Exact quotes of wording used to describe objections

**The last staff tool was dropped**
- *"We bought the ClassPilot staff module two years ago. By March the instructors was all back to texting me, and I'm paying for software nobody logs into."* [Oct 13]

**Contractors can't be told what to install**
- *"They're contractors. I can ask. I can't make them."* [Oct 13]

## 7. Decision criteria: what they will judge us and the alternatives by

1. **As easy as a text, on a phone.** If asking for cover takes more effort than texting, instructors will keep texting.
2. **It pays per class.** Pay is worked out from who taught, not from who was on the rota.
3. **It works beside ClassPilot.** Member bookings stay where they are.

## 8. Exact quotes of wording used to describe decision criteria

**As easy as a text, on a phone**
- *"My instructors live on their phones. If it's harder than sending a text, they'll send a text."* [Oct 13]

**It pays per class**
- *"If it can't tell me who to pay for the six a.m., it has solved half my problem."* [Oct 13]

**It works beside ClassPilot**
- *"Members book in ClassPilot. That's not changing."* [Oct 13]

## 9. What it would take to convert them

1. A substitute request for a 6 a.m. class that is filled from an instructor's phone without the front desk taking part.
2. A month-end pay report that matches who taught each class at two studios.
3. Instructor take-up at one studio measured over four weeks, with no instruction to use it beyond one message from Ines.

## 10. What would hook them

- **Cover without the scramble:** "The sub request comes back with a name."
- **One true rota:** "One place that's true."
- **Pay the person who taught:** "The name on the class when it ends."

**Words to use:** sub, cover, rota, per class
**Words to avoid:** shifts, employees, mandatory, module

**Follow-ups to confirm**
- Does ClassPilot expose class times so the rota can stay in step?
- How many instructors teach at more than one studio.
MD

cat > analyses/northfold-home-care.md <<'MD'
# Northfold Home Care: sales call analysis

**Call:** discovery (22 Oct 2026)
**Source file:** `transcripts/northfold-home-care_2026-10-22_discovery.txt`
**Prospect:** Gareth Molnar, Scheduling Manager
**Our side:** Jonas Albrecht (AE)
**Context:** Home-care agency, about 180 caregivers and 400 clients across three counties. Three schedulers build the week in a spreadsheet; visits are confirmed in TrueVisit, the state's visit-verification system, and payroll runs in CareLedger. Next step: Gareth to send one week of visits for a travel-time mock-up.

## 1. Pain points of the prospect

1. **Travel time is not in the schedule.** Visits are placed back to back with no allowance for the drive, so caregivers run late and the drive is unpaid.
2. **Clients lose their regular caregiver.** When the week is rebuilt, clients get whoever fits, and families complain.
3. **Building the week by hand takes two days.** Three schedulers spend Thursday and Friday on next week's spreadsheet.

## 2. Exact quotes of wording used to describe pain points

**Travel time is not in the schedule**
- *"The spreadsheet thinks Dunmore and Castle Hill are next door. They're forty minutes apart."* [Oct 22]
- *"Thats forty minutes of windshield time nobody pays for, twice a day."* [Oct 22]

**Clients lose their regular caregiver**
- *"Mrs Albury has had four different caregivers this month. Her daughter rings me every time."* [Oct 22]

**Building the week by hand takes two days**
- *"Three of us, all of Thursday and all of Friday, to make one week."* [Oct 22]

## 3. Desired outcomes of the prospect

1. **Visits grouped by area.** A caregiver's day stays within one part of a county.
2. **The same caregiver for the same client.** Wherever the hours allow.
3. **The week built in half a day.**

## 4. Exact quotes of wording used to describe outcomes

**Visits grouped by area**
- *"I want a caregiver's day to make sense on a map."* [Oct 22]

**The same caregiver for the same client**
- *"Same face at the door. That's what families pay us for."* [Oct 22]

**The week built in half a day**
- *"If Thursday afternoon was enough, I'd get a scheduler back for the phones."* [Oct 22]

## 5. Objections of the prospect, including implied risks

1. **No budget until April.** The financial year is fixed and new software waits for the next one.
2. **Unsure it fits home care.** He thinks of scheduling tools as built for shifts in one building, not visits at clients' homes.

## 6. Exact quotes of wording used to describe objections

**No budget until April**
- *"There's no money for this before April. I can look now, I can't buy now."* [Oct 22]

**Unsure it fits home care**
- *"Everything I've seen is built for a shop with a rota. My people don't work in a building."* [Oct 22]

## 7. Decision criteria: what they will judge us and the alternatives by

1. **It schedules with travel time.** Drive time between visits is counted and visible.
2. **Visits flow to TrueVisit.** The state requires verification of every visit, and double entry is not acceptable.
3. **Hours and mileage reach CareLedger.**

## 8. Exact quotes of wording used to describe decision criteria

**It schedules with travel time**
- *"Show me a Tuesday for one caregiver with the driving in it. If the driving isn't there, it's a spreadsheet with a logo."* [Oct 22]

**Visits flow to TrueVisit**
- *"If my schedulers have to type each visit into TrueVisit as well, I've made their week longer, not shorter."* [Oct 22]

**Hours and mileage reach CareLedger**
- *"Mileage has to come out the other end into CareLedger. We pay it, we just can't count it."* [Oct 22]

## 9. What it would take to convert them

1. A mock-up of one real week for one county, with drive time shown between visits and total unpaid driving compared with the current spreadsheet.
2. Proof that scheduled visits can be sent to TrueVisit without retyping.
3. A proposal timed for the April budget, with a number he can put in the request by February.

## 10. What would hook them

- **A day that makes sense on a map:** "Schedule the visit and the drive."
- **Same face at the door:** "Keep Mrs Albury's caregiver hers."
- **Thursday afternoon:** "Build the week in half a day, not two."

**Words to use:** visits, caregivers, drive time, same face, counties
**Words to avoid:** shifts, stores, rota

**Follow-ups to confirm**
- One week of visit data from Gareth.
- Whether TrueVisit accepts scheduled visits from outside systems.
- Who signs the April budget request.
MD
