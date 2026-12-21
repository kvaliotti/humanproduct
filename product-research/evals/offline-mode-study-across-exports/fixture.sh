#!/usr/bin/env bash
mkdir -p data/calls data/wiki

cat > data/README.md <<'MD'
# data/ exports (pulled 16 December 2026)

Crewlane is job scheduling and dispatch software for contractors. Plans: Standard ($300 per seat per year) and Pro ($450 per seat per year).

- `crm-accounts.csv`: every account, one row each. `status` is active or churned. `arr_usd` is current ARR, or ARR at the time of churn.
- `support-tickets.csv`: all support tickets from 1 July to 15 December 2026. The `account` column is typed by the support agent.
- `calls/`: call notes by our customer success managers that include product feedback, September to December 2026.
- `wiki/offline-mode-proposal.md`: the mobile PM's draft proposal.
- `usage-mobile-90d.csv`: mobile app usage per active account, 16 September to 15 December 2026. A session has a connectivity error if the app logged at least one failed sync or request timeout during it. Errors are logged on the phone and uploaded later, so sessions with no signal at all are included.
MD

cat > data/crm-accounts.csv <<'CSV'
account_id,account_name,segment,plan,seats,arr_usd,status,customer_since,churn_date,churn_reason,csm,primary_contact,contact_email,notes
A001,Kessler Heating & Air,Field services,Pro,42,18900,active,2023-02-10,,,Maya R.,Dale K.,dale@kessler-heating.example,"Largest account. HVAC installs and service, mostly city-centre commercial buildings. Renewal February 2027."
A002,Northgate Plumbing,Field services,Pro,28,12600,active,2023-09-01,,,Maya R.,Priya N.,priya@northgateplumbing.example,"Residential plumbing, metro area."
A003,Alder & Sons Electrical,Field services,Pro,19,8550,active,2024-03-18,,,Jonah P.,Will A.,will@alderandsons.example,"Electrical contractor, commercial fit-outs and new builds."
A004,Tamarack Mechanical,Field services,Standard,16,4800,active,2024-06-03,,,Jonah P.,Ruth O.,ruth@tamarackmech.example,"Pump stations and municipal work around Tamarack Lake."
A005,Summit Plumbing & Drain,Field services,Standard,12,3600,active,2025-01-20,,,Jonah P.,Leo F.,leo@summitplumbing.example,"Residential, suburbs."
A006,Pine Ridge Well & Pump,Field services,Standard,9,2700,active,2024-10-07,,,Jonah P.,Gus T.,gus@pineridgewell.example,"Well drilling. Remote sites."
A007,Calloway Electric,Field services,Pro,22,9900,active,2023-06-12,,,Maya R.,Bea C.,bea@callowayelectric.example,"Commercial electrical, city."
A008,Bexley Heating Services,Field services,Pro,31,13950,active,2022-10-03,,,Maya R.,Arun S.,arun@bexleyheating.example,"Domestic heating service contracts, city."
A009,Orchard Appliance Repair,Field services,Standard,11,3300,active,2025-03-04,,,Jonah P.,Kit M.,kit@orchardappliance.example,"In-home appliance repair."
A010,Dunmore Septic & Drain,Field services,Standard,8,2400,active,2025-05-19,,,Jonah P.,Hal D.,hal@dunmoreseptic.example,"Septic service across three rural counties."
A011,Harlow Refrigeration,Field services,Standard,14,4200,churned,2023-05-02,2026-03-31,"Price: moved to a cheaper tool",Maya R.,Jo H.,jo@harlowrefrigeration.example,""
A012,Vance & Tully Plumbing,Field services,Pro,25,11250,churned,2022-11-15,2026-06-30,"Acquired by a regional group that runs its own system",Maya R.,Sam V.,sam@vancetully.example,""
A013,Corbel Electrical Contractors,Field services,Pro,17,7650,churned,2024-01-08,2026-08-31,"Switched to a competitor with built-in quoting and invoicing",Maya R.,Nell B.,nell@corbelelectrical.example,"Exit call held 3 November."
A014,Fenwick Boiler Care,Field services,Standard,10,3000,churned,2024-09-12,2026-10-31,"Price: owner cut software spend",Jonah P.,Ada F.,ada@fenwickboilers.example,""
A015,Brightside Office Cleaning,Cleaning,Standard,24,7200,active,2023-08-21,,,Jonah P.,Mo B.,mo@brightsidecleaning.example,""
A016,Lumen Janitorial,Cleaning,Pro,35,15750,active,2022-12-05,,,Maya R.,Rosa L.,rosa@lumenjanitorial.example,"Adding a second city in 2027."
A017,Clearwater Maids,Cleaning,Standard,14,4200,active,2024-02-26,,,Jonah P.,Dee W.,dee@clearwatermaids.example,""
A018,Sparrow Commercial Cleaning,Cleaning,Standard,18,5400,active,2024-07-15,,,Jonah P.,Ian S.,ian@sparrowcleaning.example,""
A019,Tidewell Cleaning Co,Cleaning,Standard,9,2700,churned,2023-10-09,2026-05-31,"Went out of business",Jonah P.,Pat T.,pat@tidewellcleaning.example,""
A020,Polished Stone Care,Cleaning,Standard,7,2100,active,2025-06-02,,,Jonah P.,Uma P.,uma@polishedstone.example,""
A021,Greenline Landscaping,Landscaping,Standard,15,4500,active,2024-04-08,,,Jonah P.,Cal G.,cal@greenlinelandscaping.example,"Large country estates."
A022,Hollis Lawn & Tree,Landscaping,Standard,10,3000,active,2024-11-11,,,Jonah P.,Fay H.,fay@hollislawn.example,""
A023,Fernbank Gardens,Landscaping,Pro,21,9450,active,2023-03-27,,,Maya R.,Ned F.,ned@fernbankgardens.example,""
A024,Cedar Row Landscapes,Landscaping,Standard,6,1800,active,2025-04-14,,,Jonah P.,Liv C.,liv@cedarrow.example,""
A025,Mossgate Grounds,Landscaping,Standard,8,2400,churned,2024-05-06,2026-09-30,"Seasonal business, did not renew",Jonah P.,Roy M.,roy@mossgategrounds.example,""
CSV

cat > data/support-tickets.csv <<'CSV'
ticket_id,date,account,plan,type,subject,body
T-4101,2026-07-03,Lumen Janitorial,Pro,question,Adding seats mid-month,"How are extra seats billed if we add them halfway through the month?"
T-4102,2026-07-09,Calloway Electric,Pro,bug,Calendar sync duplicates jobs,"Jobs show twice in the technicians' phone calendars after a reschedule."
T-4103,2026-07-14,Kessler Heating & Air,Pro,request,Need offline mode,"Our techs work in basements and plant rooms with no signal. The app just spins. We need an offline mode."
T-4104,2026-07-21,Brightside Office Cleaning,Standard,question,Recurring job every second Friday,"How do I set a job to repeat every second Friday?"
T-4105,2026-07-29,Northgate Plumbing,Pro,request,Offline access to jobs,"Can the app work offline? Crawl spaces have no reception and the job notes will not load."
T-4106,2026-08-04,Bexley Heating Services,Pro,bug,Calendar sync drops afternoon jobs,"Afternoon jobs disappeared from four technicians' calendars on Monday."
T-4107,2026-08-11,Fernbank Gardens,Pro,request,Export to accounting package,"We would like to export completed jobs straight into our accounting package."
T-4108,2026-08-15,Tamarack Mechanical,Standard,request,No coverage at pump stations,"Half our sites around the lake have no coverage at all. Techs write the job on paper and retype it at night. Is offline mode planned?"
T-4109,2026-08-22,Kessler Heating & Air,Pro,complaint,Still no offline mode,"Second time asking. A tech lost a whole boiler install report yesterday, twelve photos, the app spun for ten minutes in the plant room. When is offline coming?"
T-4110,2026-08-27,Orchard Appliance Repair,Standard,question,Reset technician password,"A technician is locked out. How do I reset his password?"
T-4111,2026-09-02,Hollis Lawn & Tree,Standard,question,Invoice shows wrong tax rate,"Our September invoice shows the old tax rate."
T-4112,2026-09-09,Northgate Plumbing,Pro,request,Offline again,"Following up on my July ticket. Any date for offline mode?"
T-4113,2026-09-12,Clearwater Maids,Standard,request,Customer text reminders,"Can customers get a text reminder the day before a clean?"
T-4114,2026-09-18,Alder and Sons Electric Ltd,Pro,request,Offline for new-build sites,"We have two new-build sites with no coverage yet. It would be useful to fill in the job sheet offline and sync later. Thanks, Will"
T-4115,2026-09-24,Bexley Heating Services,Pro,bug,Calendar sync again,"Same problem as August. Afternoon jobs missing from calendars."
T-4116,2026-09-30,Kessler Heating & Air,Pro,complaint,Offline mode - urgent,"Third ticket. This is costing us hours every week. Photos will not upload from plant rooms and the techs give up. We cannot keep doing this. Call me on 555-0142 or email dale@kessler-heating.example. Dale"
T-4117,2026-10-02,Sparrow Commercial Cleaning,Standard,question,Change billing contact,"Please change our billing contact to our new office manager."
T-4118,2026-10-08,Summit Plumbing & Drain,Standard,request,Offline would be nice,"Not urgent, but an offline mode would be nice to have for the odd basement job."
T-4119,2026-10-15,Northgate Plumbing,Pro,complaint,Offline mode status?,"Third time. My guys keep asking me. Please escalate."
T-4120,2026-10-20,Dunmore Septic & Drain,Standard,question,Print the day's job sheets,"Is there a way to print all of the day's job sheets in the morning? My drivers take paper out with them."
T-4121,2026-10-27,Kessler Heating & Air,Pro,complaint,Escalation: offline,"Please escalate to product. We renew in February and offline mode will decide it."
T-4122,2026-11-02,Calloway Electric,Pro,request,Quote templates,"We would like reusable quote templates for standard jobs."
T-4123,2026-11-06,Tamarack Mechanical,Standard,request,Offline job sheets,"Following up on August. Two techs were at the north pump station all day Tuesday with no signal and could not open a single job."
T-4124,2026-11-12,Lumen Janitorial,Pro,bug,Notification sent twice,"Cleaners get the shift notification twice."
T-4125,2026-11-20,Northgate Plumbing,Pro,request,Offline,"Adding my vote again for offline mode."
T-4126,2026-11-25,Polished Stone Care,Standard,question,Cancel a recurring job,"How do I cancel one visit of a recurring job without cancelling the series?"
T-4127,2026-12-02,Kessler Heating & Air,Pro,complaint,Offline mode,"Fifth ticket since July. Still nothing on the roadmap page. Photo upload from site is the daily problem."
T-4128,2026-12-05,Cedar Row Landscapes,Standard,question,Seasonal pause on subscription,"Can we pause the subscription for January and February?"
T-4129,2026-12-09,Greenline Landscaping,Standard,request,Offline mode for crews,"Some of our estates have patchy signal. Could crews tick off tasks offline?"
T-4130,2026-12-12,Orchard Appliance Repair,Standard,request,Parts list on job sheet,"Could the job sheet carry a parts list the technician can tick off?"
CSV

cat > data/usage-mobile-90d.csv <<'CSV'
account_name,segment,active_mobile_users,mobile_sessions_90d,sessions_with_connectivity_error,error_rate_pct
Kessler Heating & Air,Field services,37,4210,38,0.9
Northgate Plumbing,Field services,24,2880,49,1.7
Alder & Sons Electrical,Field services,16,1950,41,2.1
Tamarack Mechanical,Field services,13,1120,212,18.9
Summit Plumbing & Drain,Field services,10,980,14,1.4
Pine Ridge Well & Pump,Field services,8,760,236,31.1
Calloway Electric,Field services,19,1640,21,1.3
Bexley Heating Services,Field services,27,2300,30,1.3
Orchard Appliance Repair,Field services,9,890,9,1.0
Dunmore Septic & Drain,Field services,7,540,131,24.3
Brightside Office Cleaning,Cleaning,20,1480,12,0.8
Lumen Janitorial,Cleaning,30,2650,19,0.7
Clearwater Maids,Cleaning,11,720,6,0.8
Sparrow Commercial Cleaning,Cleaning,15,1010,11,1.1
Polished Stone Care,Cleaning,5,310,2,0.6
Greenline Landscaping,Landscaping,12,860,52,6.0
Hollis Lawn & Tree,Landscaping,8,590,13,2.2
Fernbank Gardens,Landscaping,18,1330,17,1.3
Cedar Row Landscapes,Landscaping,5,280,5,1.8
CSV

cat > data/wiki/offline-mode-proposal.md <<'MD'
# Proposal: offline mode for the mobile app (Q1)

Owner: Teo (PM, mobile) · Status: draft · Last edited 28 November 2026

## Why

- Field services is our largest segment: 18 active customers.
- Offline mode is our number one support request: 14 of the 30 tickets since July ask for it.
- Kessler Heating & Air, our largest account, has said they will leave in the spring without it.
- We already lost Corbel and Fenwick this year, partly over this.
- Technicians lose signal on roughly a third of jobs (my estimate, from talking to Kessler).

## What

Full offline mode: jobs, checklists, photos and signatures available with no connection, and synced when the phone is back online.

## Cost

About 9 engineer-weeks, which is the whole mobile team for most of Q1. It displaces the calendar sync rewrite.

## Decision

Go or no-go at the roadmap review on 6 January.
MD

cat > data/calls/2026-09-04-kessler-quarterly-review.md <<'MD'
# Kessler Heating & Air: quarterly review

Date: 4 September 2026 · Crewlane: Maya R. (CSM) · Customer: Dale K. (operations manager), Tess (dispatcher)
Notes by Maya. Quotes are from the recording.

- 42 seats, 37 technicians active on mobile. Renewal February 2027.
- Dale opened with offline mode. He has filed two tickets and wants a date.

  > Dale: "If we don't have offline mode by spring, we're looking elsewhere. I'm not saying that to be dramatic."

- I asked where it happens. Mostly plant rooms and basements in city-centre commercial buildings.

  > Dale: "Mostly it's the photos. A tech takes twelve photos of a boiler install and the app just spins. He stands there for ten minutes, then he gives up and texts them to Tess."

- Tess said job details and checklists usually load fine. It is the photo upload at the end of a job that hangs.

  > Tess: "The job opens. It's closing it out with the photos that kills them."

- How often: Dale said "all day, every day". Tess said two or three techs a week text her photos.
- Other topics: happy with the dispatch board. Asked about a parts list on the job sheet.
- Follow-up: I said I would raise offline mode with product.
MD

cat > data/calls/2026-09-25-alder-electric-check-in.md <<'MD'
# Alder Electric: check-in

Date: 25 September 2026 · Crewlane: Jonah P. (CSM) · Customer: Will A. (owner)
Notes by Jonah. Quotes are from the recording.

- 19 seats. Will filed a ticket last week about working offline.

  > Will: "It'd help on the two or three new-build sites where there's no coverage yet. Once the building has power and there's a mast nearby it's fine."

- I asked how they cope now. The foreman fills in the job sheet in the van once he is back on the road.

  > Will: "It's a nuisance, not a crisis. I wouldn't pay extra for it."

- His bigger ask is quote templates for standard fit-out jobs.
- No risk on renewal.
MD

cat > data/calls/2026-10-13-pine-ridge-renewal.md <<'MD'
# Pine Ridge Well & Pump: renewal call

Date: 13 October 2026 · Crewlane: Jonah P. (CSM) · Customer: Gus T. (owner)
Notes by Jonah. Quotes are from the recording.

- 9 seats. Renewed for 12 months at the same price.
- I asked what was not working for them. He brought up signal without my asking.

  > Gus: "We drill wells. Half our sites are forty minutes past the last cell tower. My guys write the job on paper and I type it in at night, about an hour most evenings."

  > Gus: "I never filed a ticket. I figured that's just how it is out here."

- Two of his drillers have stopped opening the app on site at all.
- He asked whether there is any way to load the day's jobs onto the phone before leaving the yard.
- I said I would pass it on. No ticket was opened.
MD

cat > data/calls/2026-11-03-corbel-exit-call.md <<'MD'
# Corbel Electrical Contractors: exit call

Date: 3 November 2026 · Crewlane: Maya R. (CSM) · Customer: Nell B. (office manager)
Notes by Maya. Quotes are from the recording. Corbel churned on 31 August.

- Reason for leaving: they moved to a competitor that does quoting and invoicing in the same tool.

  > Nell: "We were typing every job twice, once in Crewlane and once in the invoicing system. The other tool does both."

- I asked about the mobile app and signal, since product wanted to know.

  > Nell: "Connectivity was never an issue for us. We're in town. The app was fine."

- Price was not the reason. They pay slightly more now.
- She would look at us again if we had invoicing.
MD

cat > data/calls/2026-11-18-bexley-quarterly-review.md <<'MD'
# Bexley Heating Services: quarterly review

Date: 18 November 2026 · Crewlane: Maya R. (CSM) · Customer: Arun S. (service manager)
Notes by Maya. Quotes are from the recording.

- 31 seats. Two open tickets, both calendar sync.

  > Arun: "Fix the calendar sync. Afternoon jobs vanish from the techs' calendars twice a month and I look like an idiot."

- I asked whether offline mode would matter to them.

  > Arun: "Not really, we're all in town. I'd rather you fixed the sync."

- Renewal is in October 2027. He said the sync problem would come up at renewal if it is still there.
MD

cat > data/calls/2026-12-04-lumen-janitorial-expansion.md <<'MD'
# Lumen Janitorial: expansion call

Date: 4 December 2026 · Crewlane: Maya R. (CSM) · Customer: Rosa L. (operations director)
Notes by Maya. Quotes are from the recording.

- 35 seats. Opening in a second city in spring 2027, expects 15 to 20 more seats.
- Wants inspection checklists with photos that a site supervisor can sign off.

  > Rosa: "Our clients ask for proof the clean happened. A signed checklist with photos would win us contracts."

- The duplicate shift notification is still happening. Ticket open.
- No mention of signal or working offline. Their cleaners work in office buildings with wifi.
MD
