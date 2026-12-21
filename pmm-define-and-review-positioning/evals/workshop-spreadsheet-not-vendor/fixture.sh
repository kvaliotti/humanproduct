#!/usr/bin/env bash
mkdir -p notes

cat > notes/founder-brief.md <<'MD'
# Founder brief for the positioning work

Ines (CEO), 9 December 2026

Gaugewright keeps a shop's measuring instruments in calibration: calipers, micrometers, torque wrenches, height gauges, CMMs. We have 34 paying customers, four people and about £160k of annual recurring revenue. Typical price is £4,800 a year.

This is my take. I would rather be told I'm wrong than ship the wrong message, so check it against the other notes.

**Competitor.** It's Veritrak. Every deal, we're up against Veritrak QMS. The positioning should say why we beat Veritrak.

**What makes us special.** Smart Intervals. Our model looks at each instrument's calibration history and predicts how long it can safely go between calibrations. Our own modelling says a typical shop could cut calibration spend by about 20%. No customer has switched it on yet, it's still in beta, but it's the future of the product and I'd like it to be the headline benefit.

**Market.** Every manufacturer has gauges. There are something like 250,000 manufacturers in our markets. I don't want us boxed into a niche.

**Category.** I'd like us to be "the AI Quality Intelligence Platform". "Calibration software" sounds small.

**What I need.** One positioning document the four of us can write the new website and the sales deck from.
MD

cat > notes/customer-interviews.md <<'MD'
# Customer interviews, October to November 2026

Six calls of 30 to 40 minutes, run by Teodor (customer success). Notes and direct quotes. Each person was asked what they used before, why they looked for something, what else they considered, and what they would miss if Gaugewright disappeared.

---

## 1. Halvorsen Precision

Quality manager. 120 employees. Contract machining of parts for orthopaedic implant makers. ISO 13485 certified.

- **Before:** an Excel workbook with one row per instrument and Outlook reminders, kept by one quality technician. "When she was on holiday, nothing got sent out."
- **Why they looked:** two calibration findings in the 2025 surveillance audit. A micrometer had been used on jobs for three weeks after its due date.
- **What else they considered:** asked Veritrak for a quote. "£38k a year and a six-month rollout for a whole quality system. We only needed calibration." They never saw a demo.
- **What they value:** the scan at the bench. The operator scans the gauge and the job traveler; if the gauge is overdue, the traveler will not accept it.
  - "The auditor asked how we stop an expired gauge being used on a job. Before, the honest answer was a sticker and hope. Now the traveler won't take the scan."
- **Result:** 2026 surveillance audit, zero calibration findings.
- **Asked about Smart Intervals:** "We wouldn't lengthen intervals. Our customers' auditors would ask why, and I don't want that conversation."
- **Would miss:** "The block. Reminders I can get anywhere."

---

## 2. Marrow & Pike Medical

Operations director. 80 employees. Injection moulding of catheter components. ISO 13485 certified.

- **Before:** a spreadsheet on the shared drive. "There were three versions of it and nobody knew which was right."
- **Why they looked:** a device maker audited them as a supplier and raised a major finding: no evidence that out-of-calibration instruments were kept out of use.
- **What else they considered:** nothing. "I searched for calibration tracking software and you were the one that talked about the shop floor."
- **What they value:** the bench scan, and the audit packet export. "I hand the auditor one PDF per instrument. It used to take two days to pull that together."
- **Would miss:** "Being able to say, with a straight face, that an overdue gauge cannot be used here."

---

## 3. Tolland Devices

Quality engineer. 240 employees. Contract assembly of diagnostic instruments. ISO 13485 certified, FDA registered.

- **Before:** a spreadsheet plus a paper logbook at each cell.
- **Why they looked:** preparing for an FDA inspection.
- **What else they considered:** trialled CalLedger for a month. "CalLedger is a nicer spreadsheet. It emails you. It doesn't stop anyone using the gauge."
- **What they value:** the bench scan, and the where-used report. "When a torque wrench came back from the lab out of tolerance, I had the list of every job it touched in ten minutes."
- **Asked about Smart Intervals:** "Intervals are set in our quality manual. Changing one means a change control. Not interested."
- **Would miss:** the block and the where-used report.

---

## 4. Sennet Surgical Components

Quality manager, eight months in the job. 60 employees. Machining of surgical instrument components. ISO 13485 certified.

- **Before:** a spreadsheet.
- **Why they looked:** a caliper was found out of tolerance and nobody could say which parts it had measured. They re-inspected 1,400 parts. "That week cost more than five years of your software."
- **What else they considered:** nothing.
- **What they value:** the where-used report, which exists because every use is scanned. "If it happens again I re-inspect forty parts, not fourteen hundred."
- **Would miss:** "Knowing which jobs a gauge touched."

---

## 5. Fenwater Brewing

Head of maintenance. 45 employees. Brewery.

- **Before:** a spreadsheet.
- **Why they looked:** they didn't. Met us at a trade show and took a 40% discount.
- **What they use:** the due-date calendar and email reminders for pressure gauges and thermometers. The bench scan is switched off. "We don't have job travelers. Nobody scans anything."
- **What they value:** "It's fine. It reminds me."
- **Usage:** last login was nine weeks before the call.
- **Would miss:** "Honestly, I'd go back to the spreadsheet."

---

## 6. Dunmore Axle & Gear

Quality lead. 300 employees. Automotive parts. Cancelled after five months.

- **Before:** the calibration module in their ERP system. They went back to it.
- **Why they tried us:** a new plant manager wanted "something modern".
- **Why they left:** "Our ERP does due dates well enough. The scanning was extra steps for the operators, and nobody audits us at the bench."
- **Would miss:** nothing.
MD

cat > notes/win-loss.md <<'MD'
# Win/loss log

Every deal that reached a decision between January and November 2026. Kept by Teodor from the CRM and the closing calls.

| # | Account | Sector | Staff | Used before | Also evaluated | Result | Reason given |
|---|---|---|---|---|---|---|---|
| 1 | Halvorsen Precision | Medical device, contract machining | 120 | Spreadsheet and Outlook reminders | Veritrak (quote only) | Won | Audit findings; wanted the block at the bench |
| 2 | Marrow & Pike Medical | Medical device, moulding | 80 | Spreadsheet | None | Won | Major finding in a customer audit |
| 3 | Tolland Devices | Medical device, contract assembly | 240 | Spreadsheet and paper log | CalLedger | Won | "CalLedger doesn't stop anyone using the gauge" |
| 4 | Sennet Surgical Components | Medical device, machining | 60 | Spreadsheet | None | Won | Could not trace which parts a bad caliper had measured |
| 5 | Arbour Orthopaedic Tooling | Medical device, machining | 150 | Spreadsheet | None | Won | ISO 13485 recertification coming up |
| 6 | Castellan Dental Parts | Medical device, machining | 95 | Spreadsheet | CalLedger | Won | Block at the bench |
| 7 | Wexcombe Medical Plastics | Medical device, moulding | 210 | Spreadsheet | None | Won | Audit finding on an overdue gauge |
| 8 | Rilstone Micro | Medical device, micro-machining | 70 | Spreadsheet | None | Won | A device maker asked for proof of gauge control |
| 9 | Fenwater Brewing | Brewery | 45 | Spreadsheet | None | Won at 40% discount | Trade-show offer; uses reminders only |
| 10 | Quarrington Implants | Medical device, implants | 280 | Spreadsheet | Veritrak | Lost to Veritrak | Wanted document control and CAPA in the same system |
| 11 | Dunmore Axle & Gear | Automotive parts | 300 | ERP calibration module | None | Cancelled after five months | "Our ERP does due dates well enough" |
| 12 | Petherick Aero Fasteners | Aerospace fasteners | 130 | CalLedger | CalLedger (renewal) | Lost to CalLedger | Price; already installed |
| 13 | Lowick Foods | Food plant | 400 | Spreadsheet | None | No decision | "Not a priority this year" |
| 14 | Bascombe Castings | Foundry | 85 | Stickers on the gauges, nothing else | None | No decision | No audit pressure |

Notes:
- Sales cycle for the medical device wins: 19 to 41 days. None asked for a discount.
- Six of the eight medical device wins started within three months of an audit finding or ahead of a scheduled audit.
- Deal 5 (Arbour) came from a referral by Halvorsen.
MD

cat > notes/features.md <<'MD'
# Gaugewright feature list (product, December 2026)

**Register and schedule**
1. Instrument register: one record per instrument with ID, location, owner, interval and status.
2. Due-date calendar with email reminders to the owner and the quality lead.
3. CSV import from an existing spreadsheet, with column mapping.
4. Barcode label printing for instruments.
5. Multi-site: one register across several plants.

**Shop floor**
6. Bench scan: the operator scans the instrument's barcode and the job traveler before measuring. If the instrument is overdue, out of tolerance or quarantined, the scan is refused and the job cannot record a measurement with it. Works on a phone, a tablet or a handheld scanner.
7. Where-used report: every job an instrument was scanned against between two dates. Used when an instrument comes back from the lab out of tolerance.
8. Quarantine: one tap takes an instrument out of use everywhere.

**Records and audits**
9. Certificate storage: the calibration lab's PDF attached to each calibration event.
10. Audit packet export: one PDF per instrument with its history, certificates and every refused scan.
11. Calibration lab portal: the lab uploads certificates directly.
12. Electronic signatures on calibration events.

**Platform**
13. Single sign-on.
14. API and webhooks.
15. Mobile app (iOS and Android).
16. Role-based permissions.

**Beta and planned**
17. Smart Intervals (beta): a model that suggests a longer or shorter calibration interval for each instrument from its history. Switched on by 0 of 34 customers.
18. Gauge R&R studies (planned for the second quarter of 2027).
MD

cat > notes/competitors.md <<'MD'
# Competitor notes

Compiled by Teodor from public documentation, pricing pages and what customers told us. Last checked 2 December 2026.

## Veritrak QMS

- A full quality management suite: document control, CAPA, training records, supplier quality, and a calibration module.
- From about £30,000 a year. Rollout of four to six months with a consultant.
- Calibration module: instrument list, due dates, email reminders, certificate attachments.
- No scanning at the bench and no link between an instrument and the job it is used on. Nothing stops an overdue instrument being used. Confirmed in their public documentation and by Quarrington Implants, who saw the demo.
- Sells to companies of 500 staff and up. Mostly sold to the head of quality as a whole-system replacement.

## CalLedger

- Standalone calibration tracking. £1,200 a year.
- Instrument list, due dates, email reminders, label printing, certificate attachments.
- No link to jobs or travelers and no block. Confirmed by Tolland Devices, who trialled it, and by their help centre.
- Popular with small general machine shops.

## ERP calibration modules

- Most ERP systems for manufacturers include a list of instruments with due dates. No certificates workflow, no shop-floor check.

## How buyers search (our search console, last 90 days)

| Query | Clicks to our site |
|---|---|
| calibration tracking software | 212 |
| calibration management software ISO 13485 | 148 |
| gauge calibration spreadsheet template | 131 |
| calibration software medical device | 77 |
| quality intelligence platform | 0 |
| AI quality platform | 0 |
MD
