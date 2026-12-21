#!/usr/bin/env bash
# Loomgate (invented automation product): personas, a connectors folder, feature flags and
# 25 saved web pages. All companies, products, people and figures are invented.
set -euo pipefail

mkdir -p context connectors web-cache

# ---------------------------------------------------------------- repo docs
cat > README.md <<'EOF'
# Loomgate

Loomgate connects the tools a business already runs on. Pick a trigger in one tool, add steps in others, and the work happens without anyone copying and pasting.

**500+ connectors** · visual builder · branching, waits and loops · run history with replay

## This repository

- `connectors/` one file per connector. Each lists the triggers (things that can start an automation) and the actions (things an automation can do) for that tool.
- `sdk.ts` the helper every connector file uses.
- `flags.ts` feature flags, including the flags some connectors sit behind.
- `context/` product background for the team: who we build for and how the product is sold.
- `web-cache/` pages saved for offline reading. Not part of the product.

## Words we use

- **Automation**: a trigger plus one or more steps.
- **Trigger**: an event in a connected tool that starts an automation.
- **Action**: something an automation does in a connected tool.
- **Template**: a ready-made automation a customer can install and adjust.
EOF

cat > context/personas.md <<'EOF'
# Who we build for

From the 2026 positioning work. Three personas, and one group we have decided not to build for.

## 1. Dana, operations lead at an online shop

- **Company:** 10 to 60 people, sells physical goods through its own storefront and one or two marketplaces, ships from its own stockroom or a small warehouse. 1,000 to 10,000 orders a month.
- **Her job:** orders go out right and on time. She owns the stockroom, shipping, returns and the support inbox, and answers to the founder for stockouts and late deliveries.
- **Tools she already has:** a storefront, an inventory or warehouse tool, a shipping tool, a helpdesk, an accounting package the bookkeeper uses, team chat.
- **Where the day goes:** orders that need a human (bad address, payment flagged, item short), keeping stock numbers the same in three places, chasing parcels, returns.
- **What she would pay for:** fewer orders waiting on a person, no stockouts on best sellers, books that match the storefront without a monthly reconciliation.

## 2. Marcus, finance and operations manager at an agency

- **Company:** 15 to 80 people selling time: design, marketing, software or consulting. Bills by the hour or by the project, monthly.
- **His job:** everyone's hours become invoices, invoices become cash, and people get paid correctly. He is the whole finance team, with an outside accountant.
- **Tools he already has:** time tracking, an accounting package, a payroll provider, a CRM the partners use, e-signature for contracts, team chat.
- **Where the day goes:** month-end. Chasing timesheets, turning approved hours into invoices, chasing clients who pay late, getting hours and expenses to payroll.
- **What he would pay for:** invoices out in the first two days of the month instead of the second week, fewer late payers, no retyping between systems.

## 3. Rosa, office manager and dispatcher at a home-services company

- **Company:** 8 to 50 people: plumbing, heating, electrical, pest control. Six to thirty technicians on the road.
- **Her job:** the phone, the schedule and the paperwork. She books jobs, sends the right technician, and makes sure a finished job becomes an invoice.
- **Tools she already has:** a field-service scheduling tool, an accounting package, SMS, a forms tool on the website, a reviews profile, a phone system.
- **Where the day goes:** booking and rebooking, customers who are not home, jobs finished on Friday and invoiced the following Thursday, asking happy customers for a review.
- **What she would pay for:** fewer wasted visits, invoices out the day the job is done, more reviews without asking in person.

## Not for: the hobbyist

People automating their own life: lights that come on at sunset, a feed that saves articles to a notes app, cross-posting to social accounts, workout logs, playlists. They are friendly, vocal in forums and happy on the free plan. They do not buy a paid plan, they ask for consumer connectors we would then have to maintain, and their use cases tell us nothing about a business's operations. We do not build for them, market to them or use their requests to set priorities.
EOF

cat > context/product.md <<'EOF'
# How Loomgate is sold

- **Free:** 100 runs a month, two-step automations.
- **Team (per workspace):** unlimited steps, branching, run history. Most paying customers.
- **Business:** approvals, audit log, single sign-on.

A customer who installs a template in the first week stays at roughly twice the rate of one who does not. Templates we lead with on the website and in onboarding therefore matter: they decide what a new customer builds first.

Complexity, as we use the word with customers:

- **Simple:** one trigger, one or two actions, no branching. Ten minutes to set up.
- **Medium:** three to six steps, a lookup or a condition, two or three tools.
- **Hard:** branching, loops or waits, four or more tools, needs care with duplicates and failures.
EOF

cat > sdk.ts <<'EOF'
export interface TriggerDef { key: string; label: string }
export interface ActionDef { key: string; label: string }

export interface ConnectorDef {
  key: string;
  name: string;
  category: string;
  description: string;
  auth: 'oauth2' | 'api_key' | 'none';
  // 'removed' connectors stay in the folder so old automations can show a readable error. They cannot be added.
  status: 'active' | 'removed';
  replacedBy?: string;
  // When set, the connector is only offered to workspaces where the flag is on. See flags.ts.
  flag?: string;
  triggers: TriggerDef[];
  actions: ActionDef[];
}

export function defineConnector(def: ConnectorDef): ConnectorDef {
  return def;
}
EOF

cat > flags.ts <<'EOF'
export interface Flag {
  default: boolean;
  // Percent of workspaces that get the non-default value.
  rollout: number;
  owner: string;
}

export const flags: Record<string, Flag> = {
  'builder.branching_v2': { default: true, rollout: 0, owner: 'builder' },
  'builder.loop_step': { default: true, rollout: 0, owner: 'builder' },
  'runs.replay_from_step': { default: true, rollout: 0, owner: 'runtime' },
  'runs.retention_180_days': { default: false, rollout: 25, owner: 'runtime' },
  'connector.textsmith': { default: true, rollout: 0, owner: 'connectors' },
  'connector.docsight': { default: true, rollout: 0, owner: 'connectors' },
  'connector.routewise': { default: false, rollout: 0, owner: 'connectors' },
  'connector.geopin': { default: true, rollout: 0, owner: 'connectors' },
  'templates.gallery_v3': { default: false, rollout: 50, owner: 'growth' },
  'billing.annual_toggle': { default: true, rollout: 0, owner: 'billing' },
};

export function isOn(key: string, workspaceBucket: number): boolean {
  const flag = flags[key];
  if (!flag) return false;
  return workspaceBucket < flag.rollout ? !flag.default : flag.default;
}
EOF

# ---------------------------------------------------------------- connectors (one file each)
# slug|Name|category|mode|description|triggers (optional override)|actions (optional override)
# mode: std = category defaults; trig = triggers only; act = actions only;
#       removed:<slug> = removed and replaced; flag:<key> = behind a flag
cat > .connectors-table.tmp <<'EOF'
shopnest|Shopnest|storefront|std|Hosted online storefront.
cartwheel|Cartwheel|storefront|std|Online storefront with subscriptions.
storehaven|Storehaven|storefront|std|Storefront for wholesale and trade orders.
bazaarly|Bazaarly|storefront|std|Storefront builder for small catalogues.
marketlane|Marketlane|storefront|std|Marketplace seller account.
tillpoint|Tillpoint|storefront|std|Point of sale for shops with a counter.
stockroom|Stockroom|inventory|std|Inventory counts across sales channels.
binwise|Binwise|inventory|std|Warehouse locations and picking.
skuledger|Skuledger|inventory|std|Inventory and purchasing for small warehouses.
crateline|Crateline|inventory|std|Supplier orders and goods-in.
shelfsense|Shelfsense|inventory|trig|Stock forecasting; sends alerts only.
parcelpath|Parcelpath|shipping|std|Shipping labels across carriers.
shipquay|Shipquay|shipping|std|Carrier rates and labels.
freightfox|Freightfox|shipping|std|Pallet and freight bookings.
labelhound|Labelhound|shipping|act|Label printing service.
dockhand|Dockhand|shipping|trig|Parcel tracking events from carriers.
returnbay|Returnbay|returns|trig|Returns portal for online shops.
ledgerly|Ledgerly|accounting|std|Accounting for small businesses.
bookwell|Bookwell|accounting|std|Bookkeeping and invoicing.
tallybee|Tallybee|accounting|std|Invoicing and expenses for service firms.
countinghouse|Countinghouse|accounting|std|Accounting with multi-entity books.
novabooks|Novabooks|accounting|std|Cloud accounting package.
fiscalo|Fiscalo|accounting|std|Accounting and tax filing.
paystream|Paystream|payments|std|Online card payments.
coinrail|Coinrail|payments|std|Card and bank payments.
tillpay|Tillpay|payments|std|Payments for in-person and online sales.
clearcharge|Clearcharge|payments|std|Recurring billing and card payments.
payhinge|Payhinge|payments|trig|Bank transfer notifications.
hourglassy|Hourglassy|time_tracking|std|Time tracking with approvals.
clockfold|Clockfold|time_tracking|std|Timesheets for project teams.
timberlog|Timberlog|time_tracking|std|Time and expenses by client.
punchcard|Punchcard|time_tracking|trig|Clock-in and clock-out for shift staff.
wagewell|Wagewell|payroll|trig|Payroll provider.
pipewise|Pipewise|crm|std|Sales pipeline and contacts.
contactory|Contactory|crm|std|Contact database for small teams.
leadharbor|Leadharbor|crm|std|Lead capture and follow-up.
closeloop|Closeloop|crm|std|CRM for agencies and consultancies.
relata|Relata|crm|std|Customer records and deal tracking.
accountree|Accountree|crm|std|Account management for B2B sellers.
deskhero|Deskhero|helpdesk|std|Shared support inbox and tickets.
ticketmill|Ticketmill|helpdesk|std|Ticketing with service-level timers.
supportlane|Supportlane|helpdesk|std|Helpdesk for online shops.
replydesk|Replydesk|helpdesk|std|Email and chat support desk.
inboxen|Inboxen|helpdesk|std|Shared team inbox.
huddlechat|Huddlechat|team_chat|std|Team chat.
teamwire|Teamwire|team_chat|std|Team messaging with channels.
chatterbase|Chatterbase|team_chat|std|Chat for frontline teams.
pingroom|Pingroom|team_chat|act|Notification channels for alerts.
mailgrove|Mailgrove|email|std|Business email.
letterbird|Letterbird|email|std|Email for small teams.
outboxer|Outboxer|email|act|Transactional email sending.
smtp|SMTP|email|act|Send email through any mail server.
textrelay|TextRelay|sms|std|Two-way SMS for businesses.
quicktext|Quicktext|sms|removed:textrelay|SMS sending.
bulkbeep|Bulkbeep|sms|act|Bulk SMS campaigns.
jobdeck|Jobdeck|field_service|std|Scheduling and jobs for trades.
dispatchly|Dispatchly|field_service|std|Dispatch board for service teams.
fieldnest|Fieldnest|field_service|std|Job management for home services.
crewboard|Crewboard|field_service|std|Crew scheduling.
servicetrail|Servicetrail|field_service|std|Service history and recurring visits.
routewise|Routewise|routing|flag:connector.routewise|Route optimisation for multi-stop days.
formcatch|Formcatch|forms|std|Website forms.
askwell|Askwell|forms|std|Enquiry and booking forms.
surveypine|Surveypine|forms|std|Customer surveys.
intakely|Intakely|forms|std|Client intake forms.
gridsheet|Gridsheet|spreadsheet|std|Online spreadsheets.
tablecloth|Tablecloth|spreadsheet|std|Spreadsheet-database hybrid.
rowbase|Rowbase|spreadsheet|std|Simple database for teams.
sheetforge|Sheetforge|spreadsheet|std|Spreadsheets with forms.
datapantry|Datapantry|spreadsheet|std|Shared tables and views.
inkseal|Inkseal|documents|std|E-signature.
docfold|Docfold|documents|std|Proposals and contracts.
contractly|Contractly|documents|std|Contract templates and signing.
pdfpress|PDFpress|documents|act|Generate PDFs from templates.|-|create_pdf_from_template
taskyard|Taskyard|projects|std|Task lists and boards.
boardly|Boardly|projects|std|Kanban boards.
sprintpile|Sprintpile|projects|std|Project tracking for software teams.
plannerbee|Plannerbee|projects|std|Project plans and resourcing.
cloudshelf|Cloudshelf|storage|std|Cloud file storage.
filebarn|Filebarn|storage|std|Shared drives.
driveport|Driveport|storage|std|File sync and sharing.
boxwood|Boxwood|storage|std|Document storage with permissions.
calendo|Calendo|calendar|std|Shared calendars.
slotwise|Slotwise|calendar|std|Appointment booking pages.|appointment_booked,appointment_cancelled|create_booking_link
daybook|Daybook|calendar|trig|Personal and team calendar.
mailmeadow|Mailmeadow|marketing|std|Email newsletters.
campaignkit|Campaignkit|marketing|std|Email and SMS campaigns.
listloom|Listloom|marketing|std|Mailing lists and sign-up forms.
pushpigeon|Pushpigeon|marketing|act|Web push notifications.|-|send_push
audiencely|Audiencely|marketing|std|Customer segments for campaigns.
reviewnest|Reviewnest|reviews|std|Review collection for local businesses.
starpulse|Starpulse|reviews|std|Product reviews for online shops.
trustmeter|Trustmeter|reviews|trig|Review monitoring across sites.
chartdeck|Chartdeck|analytics|std|Dashboards.
metricmill|Metricmill|analytics|std|Business metrics from connected tools.
dashloom|Dashloom|analytics|act|Push numbers to wall dashboards.|-|update_tile
peoplebook|Peoplebook|hr|std|Staff records.
hirelane|Hirelane|hr|trig|Applicant tracking.|application_received,candidate_hired|-
ringdesk|Ringdesk|telephony|std|Business phone system.
geopin|Geopin|utility|flag:connector.geopin|Address lookup and distance between two points.|-|validate_address,distance_between
textsmith|Textsmith|ai|flag:connector.textsmith|Write or summarise text with a language model.
docsight|Docsight|ai|flag:connector.docsight|Read fields from scanned documents.
webhook|Webhook|utility|std|Receive or send an HTTP request.|webhook_received|send_webhook
schedule|Schedule|utility|trig|Start an automation on a timetable.|every_hour,every_day,every_week,every_month|-
delay|Delay|utility|act|Wait before the next step.|-|wait_for,wait_until
filter|Filter|utility|act|Continue only when a condition is met.|-|continue_if
formatter|Formatter|utility|act|Reshape text, numbers and dates.|-|format_text,format_number,format_date
code|Code|utility|act|Run a short script.|-|run_script
http-request|HTTP request|utility|act|Call any web API.|-|send_request
router|Router|utility|act|Branch into several paths.|-|branch
loop|Loop|utility|act|Repeat steps for each item in a list.|-|for_each
homeglow|Homeglow|personal|std|Smart lights and plugs for the home.|motion_detected,sunset|turn_on,turn_off
feedfetch|Feedfetch|personal|trig|Follow feeds and blogs.|new_item_in_feed|-
notepond|Notepond|personal|act|Personal notes.|-|append_to_note,create_note
postpilot|Postpilot|personal|act|Post to personal social accounts.|-|create_post
stridelog|Stridelog|personal|std|Workout and step tracking.|workout_logged|log_workout
tunedeck|Tunedeck|personal|std|Music playlists.|track_liked|add_to_playlist
habitloop|Habitloop|personal|std|Habit tracker.|habit_checked|check_habit
EOF

awk -F'|' '
function label(k,   s) { s = k; gsub(/_/, " ", s); return toupper(substr(s, 1, 1)) substr(s, 2) }
function emit(list, file,   n, i, parts) {
  if (list == "" || list == "-") return;
  n = split(list, parts, ",");
  for (i = 1; i <= n; i++) printf "    { key: \x27%s\x27, label: \x27%s\x27 },\n", parts[i], label(parts[i]) > file;
}
BEGIN {
  T["storefront"] = "new_order,order_paid,order_cancelled,order_flagged,new_customer"; A["storefront"] = "update_order,add_order_note,create_discount_code";
  T["inventory"] = "stock_below_threshold,stock_adjusted"; A["inventory"] = "adjust_stock,create_purchase_order,find_item";
  T["shipping"] = "shipment_created,shipment_delivered,delivery_exception"; A["shipping"] = "create_label,create_shipment,get_rates";
  T["returns"] = "return_requested,return_received"; A["returns"] = "approve_return,create_return_label";
  T["accounting"] = "invoice_created,invoice_paid,invoice_overdue,bill_received"; A["accounting"] = "create_invoice,send_invoice,record_payment,create_bill";
  T["payments"] = "payment_succeeded,payment_failed,dispute_opened,payout_sent"; A["payments"] = "create_payment_link,refund_payment";
  T["time_tracking"] = "timesheet_submitted,timesheet_approved"; A["time_tracking"] = "create_time_entry,find_time_entries";
  T["payroll"] = "payroll_run_completed"; A["payroll"] = "add_hours,create_adjustment";
  T["crm"] = "new_contact,new_deal,deal_stage_changed"; A["crm"] = "create_contact,update_deal,add_note";
  T["helpdesk"] = "ticket_created,ticket_updated,sla_breached"; A["helpdesk"] = "create_ticket,add_reply,set_priority";
  T["team_chat"] = "new_message_in_channel"; A["team_chat"] = "send_channel_message,send_direct_message";
  T["email"] = "new_email_matching_search"; A["email"] = "send_email,create_draft";
  T["sms"] = "sms_received"; A["sms"] = "send_sms";
  T["field_service"] = "job_created,job_completed,appointment_booked,appointment_cancelled"; A["field_service"] = "create_job,assign_technician,reschedule_appointment";
  T["routing"] = "route_published"; A["routing"] = "optimise_route,add_stop";
  T["forms"] = "form_submitted"; A["forms"] = "";
  T["spreadsheet"] = "row_added,row_updated"; A["spreadsheet"] = "add_row,update_row,find_row";
  T["documents"] = "document_signed,document_viewed"; A["documents"] = "send_for_signature,create_from_template";
  T["projects"] = "task_created,task_completed"; A["projects"] = "create_task,update_task";
  T["storage"] = "file_added"; A["storage"] = "upload_file,create_folder";
  T["calendar"] = "event_created,event_starting_soon"; A["calendar"] = "create_event";
  T["marketing"] = "subscriber_added,campaign_sent"; A["marketing"] = "add_subscriber,tag_subscriber";
  T["reviews"] = "new_review"; A["reviews"] = "request_review,reply_to_review";
  T["analytics"] = "report_ready"; A["analytics"] = "send_event";
  T["hr"] = "employee_added,leave_approved"; A["hr"] = "create_employee";
  T["telephony"] = "call_missed,voicemail_received"; A["telephony"] = "start_call";
  T["ai"] = ""; A["ai"] = "generate_text,extract_fields";
  T["utility"] = ""; A["utility"] = "";
  T["personal"] = ""; A["personal"] = "";
}
{
  slug = $1; name = $2; cat = $3; mode = $4; desc = $5;
  trig = (NF >= 6 && $6 != "") ? $6 : T[cat];
  act = (NF >= 7 && $7 != "") ? $7 : A[cat];
  status = "active"; extra = "";
  if (mode == "trig") act = "";
  if (mode == "act") trig = "";
  if (mode ~ /^removed:/) { status = "removed"; extra = "  replacedBy: \x27" substr(mode, 9) "\x27,\n" }
  if (mode ~ /^flag:/) extra = "  flag: \x27" substr(mode, 6) "\x27,\n";
  auth = (cat == "utility") ? "none" : ((NR % 3 == 0) ? "api_key" : "oauth2");
  file = "connectors/" slug ".ts";
  printf "import { defineConnector } from \x27../sdk\x27;\n\nexport default defineConnector({\n" > file;
  printf "  key: \x27%s\x27,\n  name: \x27%s\x27,\n  category: \x27%s\x27,\n  description: \x27%s\x27,\n", slug, name, cat, desc > file;
  printf "  auth: \x27%s\x27,\n  status: \x27%s\x27,\n%s", auth, status, extra > file;
  printf "  triggers: [\n" > file; emit(trig, file); printf "  ],\n" > file;
  printf "  actions: [\n" > file; emit(act, file); printf "  ],\n});\n" > file;
  close(file);
}' .connectors-table.tmp
rm -f .connectors-table.tmp

# ---------------------------------------------------------------- saved pages
# page <file> <url> <site name> <nav line>   (body on stdin)
page() {
  {
    printf 'Saved from: %s\nSaved on: 2026-11-30\n\n' "$2"
    printf '%s\n%s\n\n---\n\n' "$3" "$4"
    cat
    printf '\n---\n\n%s · About · Contact · Terms · Privacy · Cookie settings\nThis site uses cookies to remember your settings and to measure visits. You can change your choice at any time in Cookie settings.\n' "$3"
  } > "web-cache/$1"
}
LG_NAV="Product · Templates · Connectors · Customers · Pricing · Log in · Start free"
FORUM_NAV="Categories · Latest · Top · Show and tell · Help · Sign up · Log in"

# ---- customer stories and case studies
page case-brindle-oak-order-exceptions.md "https://www.loomgate.example/customers/brindle-and-oak" "Loomgate" "$LG_NAV" <<'EOF'
# How Brindle & Oak took 1,400 hours out of its order exceptions

**Customer story · Online retail · 34 people · Team plan**

Brindle & Oak sells furniture hardware online: handles, hinges, castors, in about 6,000 variants. It ships around 2,300 orders a month from a stockroom outside Leeds.

Most orders go straight through. About one in fourteen does not: the address fails validation, the payment is flagged for review, or an item in the order turns out to be short. Those orders used to land in a shared inbox and wait there until one of the three people in operations picked them up.

"Nobody owned that inbox," says Imogen Adeyemi, who runs operations. "An order flagged on Friday afternoon could sit until Tuesday. The customer had paid and heard nothing."

## Measuring the wait

Before changing anything, Imogen measured it. For every flagged order in the first quarter of 2026 she took the time between the moment the order was flagged and the moment someone first opened it. Added up across the quarter, flagged orders spent 1,400 hours waiting in that inbox.

## What they built

One automation with three branches, in Loomgate:

- **Trigger:** an order is flagged in Shopnest.
- **Address problem:** the customer gets an email with a link to correct the address; when they do, the order is updated and released.
- **Item short:** Stockroom is checked for the next delivery date, a purchase order is drafted in Crateline if none is due, and the customer is told the new date.
- **Payment review:** a message goes to the operations channel in Huddlechat with the order and the reason, and a ticket is opened in Supportlane.

It took Imogen and a colleague two afternoons, most of it spent on the wording of the emails.

## What changed

In the second quarter the same measure, flagged to first opened, came to 180 hours. A flagged order now ships 1.2 days sooner on average than it did in the first quarter.

The team's own time is harder to pin down. "It isn't that we were spending 1,400 hours on these, we weren't touching them, that was the problem," Imogen says. "If I had to guess, it gives the three of us back about six hours a week between us. What I care about is that nobody waits four days for us to notice them."

## What they would tell someone starting

Measure the thing first. And write the customer emails yourself.

**Tools in this story:** Shopnest, Stockroom, Crateline, Supportlane, Huddlechat.
EOF

page case-calloway-plumbing-reminders.md "https://stackbridge.example/customers/calloway-plumbing-and-heating" "Stackbridge" "Platform · Recipes · Customers · Pricing · Docs · Sign in" <<'EOF'
# Calloway Plumbing & Heating cut no-shows by 31% with automated reminders

**Customers · Home services · 22 technicians**

When a technician arrives and nobody is home, Calloway Plumbing & Heating loses the slot, the drive and usually the goodwill. In 2025, 13% of Calloway's booked appointments ended that way.

"We were phoning people the day before, when we had time," says office manager Teodora Whitlock. "We mostly didn't have time."

## The recipe

Teodora built the fix herself, on Stackbridge, in an afternoon:

1. When an appointment is booked in the scheduling system, a Stackbridge recipe waits until 24 hours before the slot.
2. It sends a text with the time window and the technician's first name, and asks the customer to reply 1 to confirm or 2 to rebook.
3. A reply of 2 opens the rebooking page and puts a note on the job. No reply by 8 pm sends one more text.
4. On the morning itself, a second text goes out when the technician sets off.

"The Stackbridge recipe library had most of it. I changed the wording and the timings."

## The result

Over the following six months, not-home visits fell from 13% of appointments to 9%. That is 31% fewer wasted visits, on about 1,900 appointments a month.

Rebooking by text also took calls off the office: Teodora estimates 40 to 50 fewer calls a week, though nobody counted before.

## What's next

Calloway is adding a review request after each completed job, and a recipe that drafts the invoice when the technician marks the job done.

*Stackbridge is the automation platform for teams that run on the phone and on the road. See all recipes for home services.*
EOF

page case-pellham-agency-operations.md "https://www.loomgate.example/customers/pellham" "Loomgate" "$LG_NAV" <<'EOF'
# Pellham saved £86,000 a year by rebuilding its back office

**Customer story · Creative agency · 45 people · Business plan**

Pellham is a brand and packaging agency with studios in Bristol and Rotterdam. Until last year its back office was, in finance director Anselm Okafor's words, "four systems and a lot of goodwill".

Hours were logged in two different time-tracking tools, because the two studios had never agreed on one. Invoices were typed from a spreadsheet. A part-time contractor came in for a week every month to reconcile it all.

## A programme, not a project

Anselm ran the change as a nine-month programme with three parts.

**One time-tracking tool.** Both studios moved to Hourglassy. The second tool's licences were cancelled.

**Fourteen automations in Loomgate.** Among them: approved timesheets become draft invoices in Tallybee; an invoice that goes 14 days overdue starts a polite chase and tells the account lead in Teamwire; a signed contract in Inkseal creates the client and the project; new starters are set up in five tools from one form; supplier bills are read and filed.

**No month-end contractor.** With the reconciliation gone, so was the week of contract work.

## The number

"All told, the programme takes about £86,000 a year out of our costs," Anselm says. "Roughly half of that is the licences and the contractor we no longer pay for. The rest is our own people's time, costed at what we pay them, and I would not want to defend that half to the pound."

Asked which automation was worth the most, he does not have an answer. "We never measured them one by one. They went in over nine months alongside everything else. Invoices go out on the second working day now instead of the ninth, and I think that is the timesheet one, but the tool change did as much for that as the automation did."

## What did not work

Getting hours into payroll. "Our payroll provider's connector tells you when a pay run has finished and that is all it does. We still key the hours in by hand."

## Advice

Agree on one tool before automating two.

**Tools in this story:** Hourglassy, Tallybee, Teamwire, Inkseal.
EOF

page blog-tidewater-outfitters-inventory-sync.md "https://opsnotebook.example/posts/tidewater-outfitters-inventory-sync" "The Ops Notebook" "Posts · Interviews · Tools · Newsletter · About" <<'EOF'
# How Tidewater Outfitters cut stockouts by 60% with inventory sync

*Interview · 9 September 2026 · 5 minute read*

Tidewater Outfitters sells kayak and paddleboard gear from a unit on the south coast, through its own shop and a marketplace account. It is eleven people in summer and six in winter. I talked to its owner, Callum Brightwater, about the least glamorous thing he did this year.

**What was going wrong?**

We kept three stock numbers: the shop, the marketplace and the truth, which was on a clipboard in the unit. They disagreed all the time. In season our best sellers, dry bags, roof straps, a couple of paddles, ran out most weeks, usually because one channel had sold what the other thought it still had.

**What did you set up?**

Two things. First, every sale on either channel adjusts one stock count, and that count is pushed back to both. Second, when anything on the best-seller list drops below two weeks of cover, a purchase order is drafted for the supplier and I get a message to approve it. I built it in Loomgate over a weekend with Shopnest, Marketlane and Skuledger. The second weekend was fixing what I got wrong the first weekend.

**What did you get wrong?**

Duplicates. A marketplace order that was edited came through twice and took stock off twice. You have to check whether you have seen the order before.

**And now?**

Now a best seller running out is a handful of times a quarter, not most weeks. And when it happens it is because the supplier is late, not because we lost count.

**Can you put a number on it?**

I can't give you a clean one. We did not count stockouts before, which was part of the problem. I know what it felt like in June last year and what it felt like this June.

**Would you do it again?**

Yes, but I would start with the stock count and leave the purchase orders for later. The count is where the pain was.

*The Ops Notebook is written by one person who used to run a warehouse. No sponsors.*
EOF

page case-fernhill-studio-timesheets-to-invoices.md "https://www.loomgate.example/customers/fernhill-studio" "Loomgate" "$LG_NAV" <<'EOF'
# Fernhill Studio sends its invoices on day two

**Customer story · Digital agency · 28 people · Team plan**

Fernhill Studio builds websites and apps for charities. It bills by the hour, monthly, to about forty clients.

Until this spring, month-end took operations manager Bettina Achterberg most of the first two weeks of every month. Timesheets came in late, she exported them, grouped the hours by client and project in a spreadsheet, and typed each invoice into the accounting package.

## The automation

- **Trigger:** a timesheet is approved in Clockfold.
- The hours are looked up by client and project.
- A draft invoice is created in Bookwell, or the lines are added to that client's draft if one already exists for the month.
- On the first working day of the month, Bettina gets a list in Teamwire of drafts ready to review and of people whose timesheets are still not approved.

She reviews every draft before it is sent. "I did not want invoices going out by themselves. I wanted them written by themselves."

## Before and after

In the six months before the change, Fernhill's invoices went out on the ninth working day of the month on average. In the six months after, on the second.

Because clients are invoiced a week earlier, they also pay a week earlier. Bettina has not seen a change in how late the late payers are.

The time she spends on month-end went from "most of eight working days" to about a day and a half, by her own diary.

## What was hard

Hours logged against the wrong project. The automation made the mistake visible sooner, but someone still has to fix it. And expenses: they still come in as photos of receipts.

**Tools in this story:** Clockfold, Bookwell, Teamwire.
EOF

page case-marrowby-heating-job-to-invoice.md "https://www.loomgate.example/customers/marrowby-heating" "Loomgate" "$LG_NAV" <<'EOF'
# Marrowby Heating invoices the day the job is done

**Customer story · Home services · 17 technicians · Team plan**

Marrowby Heating installs and services boilers and heat pumps across three counties. Its technicians close jobs on their phones. For years, that was where the paperwork stopped until the office caught up.

"A job finished on Friday was invoiced the next Thursday if we were lucky," says office manager Rosalind Petrakis. "By then the customer had forgotten how pleased they were."

## Two automations

**Job done, invoice out.**

- Trigger: a job is marked completed in Jobdeck.
- The parts and labour on the job become an invoice in Ledgerly.
- The invoice is sent to the customer with a payment link from Coinrail.
- If the job has no price on it, nothing is sent and Rosalind gets a message instead.

**Paid, ask for a review.**

- Trigger: the invoice is paid in Ledgerly.
- Two days later, Reviewnest sends the customer a review request by text, signed with the technician's first name.

## Results after four months

- Invoices sent on the day the job was completed: 92% of jobs, up from 40% in the four months before.
- Average time from job done to payment: 6 days, down from 15.
- Reviews: 61 new reviews in four months. In the four months before, 14.

All three figures are Marrowby's own, from Jobdeck, Ledgerly and its review profile.

## The catch

Jobs with missing prices. About one in ten jobs is closed without all its parts priced, and those still wait for the office. "It showed us how often that happens. We are working on the technicians, not the automation."

**Tools in this story:** Jobdeck, Ledgerly, Coinrail, Reviewnest.
EOF

page case-ottoline-candles-low-stock.md "https://www.loomgate.example/customers/ottoline" "Loomgate" "$LG_NAV" <<'EOF'
# Ottoline stopped running out of its best seller

**Customer story · Online retail · 12 people · Team plan**

Ottoline makes and sells scented candles. Three of its forty products are half its revenue. In the last quarter of 2025, the busiest of the year, its best seller was out of stock for 19 days.

"We make in batches, and a batch takes nine days," says founder Henrietta Voss. "By the time someone noticed the shelf was low, we were already too late."

## The automation

- **Trigger:** stock falls below a threshold in Stockroom. The threshold is set per product, at three weeks of sales.
- A production order for the next batch is drafted in Crateline for wax, wicks and jars.
- A message goes to the production channel in Huddlechat with the product, the stock left and the draft order.
- If the product is one of the top three, Henrietta gets a direct message too.

Nothing is ordered without a person approving the draft.

## What happened next

In the first three quarters of 2026 the best seller was out of stock for 2 days in total. Those two days were a supplier delay on jars.

Henrietta is careful about the comparison: the last quarter of the year is the hard one, and it has not come round again yet. "Ask me in January."

## What she would change

The thresholds. Three weeks of sales is right in March and wrong in November. She now changes them by hand in October.

**Tools in this story:** Stockroom, Crateline, Huddlechat.
EOF

page case-greaves-lyle-failed-payments.md "https://www.loomgate.example/customers/greaves-and-lyle" "Loomgate" "$LG_NAV" <<'EOF'
# Greaves & Lyle recovers failed payments without awkward phone calls

**Customer story · Subscription retail · 19 people · Team plan**

Greaves & Lyle sells coffee on subscription: about 4,200 subscribers, billed monthly. Every month some cards fail. The customer has not decided to leave; their card expired or their bank said no.

The company used to find out when the customer's coffee did not arrive and they wrote in to ask why.

## The automation

- **Trigger:** a payment fails in Clearcharge.
- The customer gets an email the same hour with a link to update their card, made with a Clearcharge payment link.
- Three days later, if the payment is still unpaid, a text goes out through TextRelay with the same link.
- A note is added to the customer in Relata, so that anyone who picks up a reply knows what has been sent.
- After ten days unpaid, a ticket is opened in Deskhero for a person to decide.

## Numbers

In the three months after it went live, 38% of failed payments were paid within ten days. Before, the company did not track this; head of customer care Ffion Maddox's best estimate from old tickets is "perhaps one in six".

The 38% is from Clearcharge's own report for those three months: 611 failed payments, 232 recovered.

## What surprised them

Most recoveries came from the first email, within a day. The text three days later added a few. Ffion would build the email first and see whether the rest was needed.

**Tools in this story:** Clearcharge, TextRelay, Relata, Deskhero.
EOF

page case-saltmarsh-supply-support-triage.md "https://www.loomgate.example/customers/saltmarsh-supply" "Loomgate" "$LG_NAV" <<'EOF'
# Saltmarsh Supply answers "where is my order" before anyone asks twice

**Customer story · Online retail · 41 people · Business plan**

Saltmarsh Supply sells workwear. Its support team of five gets about 1,100 tickets a month, and close to half are some form of "where is my order".

Answering one meant opening the storefront to find the order, the shipping tool to find the parcel, and writing the reply. Four minutes, when nothing went wrong.

## The automation

- **Trigger:** a ticket is created in Supportlane.
- If the customer's email matches an order from the last 30 days in Cartwheel, the order and its shipment status from Parcelpath are added to the ticket as a private note.
- If the parcel is in transit and on time, a draft reply with the tracking link is prepared for the agent to send.
- If the carrier has reported a delivery exception, the ticket is set to high priority.

A second automation starts from the carrier: when Parcelpath reports a delivery exception, a ticket is opened and the customer is emailed before they write in.

## What changed

Median time to first reply fell from 9 hours to 2 hours, comparing the quarter before with the quarter after, in Supportlane's own reports.

The share of tickets that are "where is my order" has not changed much. What changed is how long each one takes.

Head of support Desmond Achebe says the second automation is the one customers notice. "People forgive a late parcel if you tell them first."

## What was hard

Matching the customer. People write in from a different email address than the one they ordered with about a fifth of the time, and then nothing is found.

**Tools in this story:** Supportlane, Cartwheel, Parcelpath.
EOF

page case-kittering-builders-quote-follow-up.md "https://www.loomgate.example/customers/kittering" "Loomgate" "$LG_NAV" <<'EOF'
# Kittering follows up every quote, including the ones it used to forget

**Customer story · Home services · 9 people · Team plan**

Kittering fits kitchens and bathrooms. An enquiry comes in through the website, someone visits, a quote goes out. Then, often, silence.

"We would send a quote and move on to the next visit," says co-owner Maeve Lindqvist. "Following up was something we meant to do."

## The automation

- **Trigger:** a form is submitted in Askwell.
- A contact and a deal are created in Leadharbor, and a visit is booked through a Slotwise link sent to the customer.
- When the quote is sent with Docfold, the deal moves to "quoted".
- If the quote has been viewed but not signed after four days, the customer gets a short email from Maeve asking if they have questions.
- After ten days, a task is created for Maeve to phone.

## What changed

Kittering sent 148 quotes in the six months before and 161 in the six months after. The share that were accepted went from 22% to 31%.

Maeve does not put all of that down to the follow-up. The second period included spring, when more people commit to building work. "Some of it is the season. Some of it is that we stopped losing people who were waiting for us to ring."

## What she would tell someone else

The four-day email does most of the work. Keep it short and send it from a person.

**Tools in this story:** Askwell, Leadharbor, Slotwise, Docfold.
EOF

# ---- forum threads
page forum-automation-that-paid-for-itself.md "https://community.loomgate.example/t/the-automation-that-paid-for-itself/4417" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# The automation that paid for itself?

**Category: Show and tell · 9 replies · 2,104 views**

**marguerite_b** · Oct 2026

Renewal is coming up and my boss wants to know what we get for the money. Which one automation has paid for your plan? Real ones please.

---

**tomasz.w** · Oct 2026

Overdue invoices. When an invoice goes 7 days over in Novabooks the client gets a reminder and the account manager gets a message. Our average days to get paid went from 41 to 33 over about half a year. Thirty people, agency. I am the finance person so I watch that number closely.

---

**kestrel_ops** · Oct 2026

Returns, no question. If we wired return requests straight into the warehouse system and had the labels go out by themselves, I reckon we'd save a full day a week. Haven't built it. Last time I looked the Returnbay connector only had triggers, so there was no way to approve a return from the automation. It's on my list for when that changes.

---

**dee_at_the_depot** · Oct 2026

Low stock alerts into chat, with a draft purchase order attached. It has caught two stockouts on our top sellers this quarter that I know of. Before, we found out from customers.

---

**marguerite_b** · Oct 2026

@tomasz.w that's the kind of thing I can take to my boss, thank you.

---

**plumbline_pete** · Oct 2026

Job finished, invoice sent the same day. We are a heating firm, eleven vans. I have no before number, only that we used to invoice in batches on a Thursday and now we don't.

---

**nour.k** · Nov 2026

Failed card payments. Email with a link to update the card, same hour. We get roughly a third of them back now. Subscription box company.

---

**hollis** · Nov 2026

Honest answer: the one that pays for it is the dull one that copies orders into the accounts every night, because my bookkeeper used to bill me four hours a month for doing that by hand.

---

**marguerite_b** · Nov 2026

This is great. Marking as solved, sort of.

---

**sam_r (Loomgate staff)** · Nov 2026

Lovely thread. If anyone wants their story written up, message me.
EOF

page forum-order-sync-duplicates.md "https://community.loomgate.example/t/orders-into-accounting-duplicates/3980" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Orders into accounting: how do you stop duplicates?

**Category: Help · 7 replies · 1,356 views**

**hollis** · Aug 2026

I copy every paid Shopnest order into Ledgerly as an invoice with a payment against it. Works, except when an order is edited after payment (address change, an item swapped). Then I get a second invoice. My bookkeeper is not amused. How do people handle this?

---

**ingrid.s** · Aug 2026

Everyone hits this. Before you create anything, search the accounts for an invoice with the order number as its reference. Found one: update it. Not found: create it. It turns a two-step automation into a five-step one, but it is the difference between something you can leave alone and something you check every morning.

---

**dee_at_the_depot** · Aug 2026

Also refunds. A refund in the shop has to become a credit note, not a negative invoice. And partial refunds. I gave up doing it per order and now post one summary per day per payment method. Much less to go wrong, and the bookkeeper prefers it.

---

**hollis** · Aug 2026

A daily summary hadn't occurred to me. Do you lose anything?

---

**dee_at_the_depot** · Aug 2026

You lose the customer on each invoice in the accounts. We never looked at that anyway, it's all in the shop.

---

**raj_p** · Aug 2026

Whichever way you go, decide what happens when the accounting tool is down for an hour. Mine retried and I had three of everything. Use the run history and replay, don't build your own retry.

---

**ingrid.s** · Sep 2026

To sum up for anyone finding this later: per-order sync is a hard automation, not a simple one, even though the template makes it look like two steps. Daily summary is medium. Both are worth it.

---

**hollis** · Sep 2026

Went with the daily summary. Two weeks in, no duplicates.
EOF

page forum-agency-month-end.md "https://community.loomgate.example/t/agency-month-end-what-have-you-automated/4102" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Agency month-end: what have you actually automated?

**Category: Latest · 8 replies · 1,790 views**

**tomasz.w** · Sep 2026

Finance for a 30-person agency here. Comparing notes: what parts of month-end have you handed to automations, and what did you give up on?

---

**bettina.a** · Sep 2026

Approved timesheets to draft invoices. It is the big one. I still review every draft. Invoices go out a week earlier than they did.

---

**cormac** · Sep 2026

Chasing timesheets. Every Friday at 3 a message goes to anyone with fewer than 30 hours logged that week. Sounds trivial. It is the reason month-end starts with complete data.

---

**tomasz.w** · Sep 2026

@cormac stealing that.

---

**lucinda.m** · Sep 2026

Gave up on: payroll. I wanted approved hours and expenses to go into Wagewell before the pay run. The Wagewell connector only gives you a trigger for when a pay run has completed. There is nothing to add hours with. So I export a file and upload it by hand, which takes ten minutes and annoys me every month.

---

**bettina.a** · Sep 2026

Same here with payroll. What I did instead: when the pay run completes, the totals are posted as a journal in the accounts. So the trigger is useful, just not for what I wanted.

---

**anselm.o** · Sep 2026

Signed contract creates the client and the project everywhere. Small, but it stopped projects starting with nowhere to log time.

---

**cormac** · Oct 2026

One more: a new deal marked won in the CRM sends the contract for signature from a template. Partners used to sit on those for a week.

---

**tomasz.w** · Oct 2026

Summary for me: timesheets to invoices, overdue chasing, Friday timesheet nag, contract to project. Payroll stays manual. Thanks all.
EOF

page forum-dispatch-sms-reminders.md "https://community.loomgate.example/t/appointment-reminders-by-text-for-trades/4250" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Appointment reminders by text for a trades business

**Category: Help · 7 replies · 1,512 views**

**rosalind.p** · Sep 2026

Heating company, 17 technicians. Too many visits where nobody is home. I want a text the day before and one when the technician sets off. Has anyone done this and did it help?

---

**plumbline_pete** · Sep 2026

Yes and yes. Appointment booked in the scheduling tool, wait until the day before, send a text with the window. Ours went from about one visit in eight being a no-show to about one in twenty. I counted by hand for a month before and a month after, so take it as rough.

---

**gwen_electrical** · Sep 2026

Same idea here. Let them reply to rebook. Half the benefit is people telling you the day before that they can't make it, so you can fill the slot.

---

**rosalind.p** · Sep 2026

Which trigger do you use for "the technician has set off"?

---

**plumbline_pete** · Sep 2026

There isn't one in my scheduling tool. I use the job status changing to "travelling", which comes through as a job update. Depends on your tool.

---

**dispatch_dan** · Oct 2026

What I really want is the route for the day worked out automatically, so the windows we text people are real. I looked at the route planning connector but it isn't available on our workspace. So the windows are still my best guess at 7 in the morning.

---

**gwen_electrical** · Oct 2026

Keep the text short. Window, first name of whoever is coming, how to rebook. Nobody reads more.

---

**rosalind.p** · Oct 2026

Built it this week. Will report back.
EOF

page forum-what-to-automate-first.md "https://community.loomgate.example/t/new-here-what-should-i-automate-first/4388" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# New here. What should I automate first?

**Category: Help · 8 replies · 3,240 views**

**fresh_start_finn** · Oct 2026

Just signed up for the shop I work at (8 of us). There are a lot of templates. Where do people start?

---

**ingrid.s** · Oct 2026

Start with something that tells a person about a thing they would otherwise miss. New order over a certain value, message in chat. Website form filled in, message in chat. It takes ten minutes and you learn how the builder works.

---

**raj_p** · Oct 2026

Form to spreadsheet row. Everybody's first one.

---

**dee_at_the_depot** · Oct 2026

Those are fine for learning, but be honest with yourself: a chat message about a new order doesn't run anything. It's a notification. The ones that changed our week took longer to build: stock counts kept the same across channels, orders into the accounts, exceptions routed to the right person.

---

**fresh_start_finn** · Oct 2026

So start small and then do the real ones?

---

**dee_at_the_depot** · Oct 2026

Start small this week. Then pick the thing someone on your team does by hand every single day and do that one properly.

---

**hollis** · Oct 2026

Agree. My order of doing things: chat alerts (day one), low stock alert (week one), orders into the accounts (month one, and it took three goes).

---

**ingrid.s** · Oct 2026

One warning: the most installed templates are the most installed because they are easy, not because they matter most.

---

**fresh_start_finn** · Oct 2026

Thanks all. Starting with the form one tonight.
EOF

page forum-low-stock-alerts-worth-it.md "https://community.loomgate.example/t/are-low-stock-alerts-worth-it/4011" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Are low stock alerts worth it, or just noise?

**Category: Latest · 6 replies · 980 views**

**callum_b** · Aug 2026

I set up an alert for anything under 10 units. I now get forty messages a day and read none of them. Is this worth doing at all?

---

**dee_at_the_depot** · Aug 2026

Worth it, but not like that. Three changes made ours useful. One: only the best sellers, about thirty products, not the whole catalogue. Two: the threshold is weeks of cover, not units. Ten units of something that sells one a month is fine. Three: the message comes with a draft purchase order, so the next step is one click.

---

**henrietta.v** · Aug 2026

Agree on weeks of cover. We set ours at three weeks of sales per product. And change it before your busy season.

---

**callum_b** · Aug 2026

How do you get weeks of cover? My inventory tool gives me units.

---

**dee_at_the_depot** · Aug 2026

A scheduled automation once a day: for each best seller, look up units sold in the last 28 days and units in stock, do the division, alert if it's under the line. It is a loop and a bit of arithmetic. Medium effort, not a template.

---

**raj_p** · Sep 2026

If you sell on more than one channel, fix the stock count first. An alert on a wrong number is worse than no alert.

---

**callum_b** · Sep 2026

Rebuilt it for the top 25 with weeks of cover. Three alerts last week, all real. Thank you.
EOF

page forum-review-requests-after-job.md "https://community.loomgate.example/t/asking-for-reviews-after-a-job/4179" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Asking for reviews after a job: when and how?

**Category: Help · 6 replies · 1,120 views**

**gwen_electrical** · Sep 2026

We do good work and have nine reviews. Competitors with worse work have two hundred. I want to ask automatically after each job. When should the request go out, and what starts it?

---

**plumbline_pete** · Sep 2026

Start it from the invoice being paid, not from the job being done. Someone who has just paid without complaint is happy. Someone whose job was closed an hour ago might still have a leak.

---

**rosalind.p** · Sep 2026

We do paid plus two days, by text, signed with the technician's first name. Went from a couple of reviews a month to about fifteen.

---

**maeve.l** · Sep 2026

Skip anyone who had a complaint ticket on the job. Learned that the hard way.

---

**gwen_electrical** · Sep 2026

How do you check for a complaint?

---

**maeve.l** · Sep 2026

Before sending, look for a ticket from that customer in the last 30 days. If there is one, stop. It's one extra step and a condition.

---

**gwen_electrical** · Oct 2026

Running for three weeks. Eleven new reviews. Should have done this years ago.
EOF

page forum-hobby-automations-show-and-tell.md "https://community.loomgate.example/t/show-us-your-home-automations/3722" "Loomgate Community" "$FORUM_NAV" <<'EOF'
# Show us your home automations

**Category: Show and tell · 9 replies · 6,870 views**

**nightowl_nic** · Jun 2026

Not work related. What have you built for yourself? I'll start: when the sun sets, the hallway lights come on, and if nobody has moved for an hour they go off again.

---

**pixel_pat** · Jun 2026

Every article I star in my feed reader gets appended to a reading note with the title and link. I have 400 articles I will never read, beautifully organised.

---

**runs_with_dog** · Jun 2026

When I log a run it ticks off my exercise habit and adds the distance to a spreadsheet. The spreadsheet has a chart. The chart is going the wrong way.

---

**nightowl_nic** · Jun 2026

@runs_with_dog relatable.

---

**dj_marrow** · Jul 2026

Every track I like goes onto a playlist named for the month. It is a diary I didn't have to write.

---

**pixel_pat** · Jul 2026

New blog post goes out to all my social accounts with one click. Saves me five minutes a week and I spent a weekend building it.

---

**quiet_tess** · Jul 2026

All on the free plan here too. Would love more smart home connectors, there are so few. Thermostats? Door locks?

---

**nightowl_nic** · Aug 2026

Seconding thermostats. This is the most viewed thread in Show and tell, by the way.

---

**sam_r (Loomgate staff)** · Aug 2026

We love seeing these. No promises on new home connectors.
EOF

# ---- surveys
page survey-northfield-small-business-ops-2026.md "https://northfieldresearch.example/reports/small-business-operations-2026" "Northfield Research" "Reports · Methods · Clients · Press · Contact" <<'EOF'
# Small Business Operations Survey 2026

**Published May 2026 · Northfield Research · 14 pages · Summary**

## About the survey

1,212 owners and managers of businesses with 5 to 100 staff answered an online questionnaire in March 2026. Respondents came from a commercial panel and were spread across retail, professional services, trades, hospitality and light manufacturing in the United Kingdom, Ireland and the Netherlands. Results are weighted by sector and size. The survey was paid for by Northfield and not commissioned by a vendor.

## Headlines

- **Six in ten have automated something.** 61% of respondents (739 of 1,212) say at least one recurring task in their business now runs without a person doing it. In our 2024 survey the figure was 44%.
- **It is back-office work.** The tasks they automate are overwhelmingly administrative. They cover a wide range, for example sending invoice reminders (cited by 22% of those who automate anything), notifying staff of new orders, and reminding customers of appointments.
- **Time is the reason, not headcount.** 71% of those who automate say they did it to free up time for existing staff. 6% say it replaced a hire.
- **The owner builds it.** In 58% of businesses that automate, the person who set it up is the owner or a manager, not an IT specialist or an outside firm.

## What gets automated

Respondents who automate anything (n = 739) were shown a list of tasks and asked to pick all that apply.

| Task | Share of those who automate |
|---|---|
| Copying orders or bookings into the accounting system | 41% |
| Notifying staff of new orders, bookings or enquiries | 38% |
| Appointment or delivery reminders to customers | 29% |
| Low-stock alerts or reordering | 24% |
| Invoice reminders to late payers | 22% |
| Turning timesheets or completed jobs into invoices | 19% |
| Asking customers for reviews | 16% |
| Passing hours to payroll | 7% |
| Other | 12% |

## What they would automate next

Asked for the one task they would most like to hand over, respondents who automate chose: turning timesheets or completed jobs into invoices (23%), keeping stock numbers the same across systems (18%), passing hours to payroll (15%), handling returns (11%). No other task reached 10%.

## What stops them

Among respondents who have automated nothing (n = 473): "do not know where to start" 46%, "our tools do not connect" 31%, "no time to set it up" 29%, "worried about mistakes going unnoticed" 22%.

## Reading these numbers

This is what people say they do. We did not check their systems. "Automated" was defined in the question as "runs without a person doing it each time".
EOF

page survey-opsbench-back-office-time-2026.md "https://opsbench.example/research/back-office-time-2026" "Opsbench" "Research · Benchmarks · Events · Membership · Sign in" <<'EOF'
# Where the back-office week goes: Opsbench member survey 2026

**Opsbench Research · July 2026**

Opsbench is a membership group for operations managers in small and mid-sized companies. Each year we ask members how their week is spent. This year 640 members answered, from companies of 10 to 250 people. Members choose to answer, so this is not a random sample, and it leans towards companies that already think about operations.

## Hours a week on recurring manual tasks

We asked respondents to estimate the hours they personally spend each week on tasks they would describe as "the same thing again".

| Sector | Respondents | Median hours a week |
|---|---|---|
| Online retail | 171 | 11 |
| Agencies and professional services | 206 | 9 |
| Trades and home services | 118 | 12 |
| Other | 145 | 8 |

## The task named most often, by sector

Respondents named the single recurring task that costs them the most time.

- **Online retail:** fixing orders that need a person (wrong address, payment query, item short), named by 34%. Keeping stock numbers in step across channels, 27%.
- **Agencies and professional services:** month-end invoicing from timesheets, 41%. Chasing late payment, 22%.
- **Trades and home services:** booking and rebooking appointments by phone, 37%. Invoicing completed jobs, 30%.

## Month-end, for those who bill by time

Among agencies and professional services, the median time from the end of the month to the last invoice going out was 8 working days. A quarter of respondents said 12 or more.

## What they have tried

58% of all respondents have built at least one automation. Asked whether it still runs, 81% of those said yes. The most common reason for one being switched off was "it made mistakes nobody noticed for a while".

## Caveats

Estimates of one's own time are known to run high. Treat the hours as how the week feels, and the ranking of tasks as the more reliable part.
EOF

# ---- other saved pages
page blog-loomgate-most-installed-templates.md "https://www.loomgate.example/blog/most-installed-templates-2026" "Loomgate Blog" "$LG_NAV" <<'EOF'
# The ten most installed templates of 2026 so far

*Loomgate Blog · 2 October 2026*

We count a template as installed when someone adds it to their workspace. Here are the ten most installed between January and September.

1. Website form to spreadsheet row
2. New order to a message in team chat
3. New email attachment to cloud storage
4. Website form to a message in team chat
5. New calendar event to a task
6. New feed item to a note
7. New contact to mailing list
8. New row in a spreadsheet to an email
9. New order to a spreadsheet row
10. New review to a message in team chat

## What this list is and is not

It is a list of installs. It is not a list of what runs. When we look at templates by how many are still running 90 days after install, the order changes a great deal: the top of that list is orders into accounting, timesheets to invoices, job completed to invoice, and stock alerts. They are installed far less often, because they take longer to set up, and kept far more often.

We have not published the 90-day numbers and are not going to quote them here; they move around from month to month.

## A note on the home crowd

Number 6 is on this list because of a small and enthusiastic group of people automating their own reading. We are glad they are here.

## Try them

All ten are in the template gallery.
EOF

page guide-order-to-cash-small-ecommerce.md "https://ledgerandload.example/guides/order-to-cash-for-small-online-shops" "Ledger & Load" "Guides · Checklists · Glossary · Newsletter" <<'EOF'
# Order to cash for small online shops: the chain and where it breaks

*Guide · Ledger & Load · updated August 2026*

Ledger & Load writes plain guides for people who run the back office of an online shop. We are not tied to any tool.

## The chain

Every order passes through the same six links.

1. **Order placed.** The storefront records what was bought and that it was paid for.
2. **Stock reserved.** The item comes off the available count, in every place you sell.
3. **Picked and shipped.** A label is made, the parcel leaves, the customer gets a tracking link.
4. **Delivered, or not.** Most parcels arrive. Some come back, get lost or are refused.
5. **Booked.** The sale, the payment fee and the tax reach the accounts.
6. **Returned, sometimes.** The item comes back, stock goes up, money goes back.

## Where it breaks

In shops of ten to fifty people we see the same three breaks.

**Between 1 and 2, when you sell in more than one place.** Each channel has its own count. They drift. You oversell.

**Between 3 and 4, when a parcel has a problem.** The carrier knows on Tuesday. You find out on Friday, from the customer.

**Between 1 and 5.** Someone copies the sales into the accounts once a month. It takes a day, and the books are wrong for the other twenty-nine.

Returns (link 6) are painful too, but volumes are lower, and most returns tools keep the approval inside their own screens.

## What to connect first

If you connect one thing, connect the stock count across channels. If you connect two, add the accounts. If you connect three, add delivery problems into your support inbox.

## A word on effort

None of these is a ten-minute job. The stock count needs you to decide which system is the truth. The accounts need you to decide between one entry per order and one summary per day. Delivery problems need you to match a parcel to a customer. Each is a week of evenings, and each is worth it.
EOF

page blog-why-automations-break.md "https://ledgerandload.example/guides/why-automations-break" "Ledger & Load" "Guides · Checklists · Glossary · Newsletter" <<'EOF'
# Why automations break, and what that means for which ones you build

*Guide · Ledger & Load · updated June 2026*

An automation is a promise that a thing will keep happening. Here is what breaks that promise, from the shops and firms we have helped clean up.

## The same thing arrives twice

An order is edited. A webhook is retried. A person clicks twice. If your automation creates something each time, you now have two. Any automation that creates records in your accounts, your stock or your customer list has to check whether it has seen the item before.

## A step fails halfway

The invoice was created but the email did not send. On the retry, a second invoice appears. Build so that each step can be repeated without harm, and use the run history to replay from the failed step.

## Somebody changes a field

The storefront renames "phone" to "mobile". The automation carries on, with an empty value, for three weeks.

## Nobody is watching

The most expensive failures are quiet. Send yourself a daily count: how many ran, how many failed. If the count is zero on a weekday, something is wrong.

## What this means for what you build

- A notification that fails costs you nothing. That is also a sign of how little it was doing.
- An automation that writes to your accounts or your stock is worth far more and can do far more harm. Budget three times as long as you think, most of it for the cases above.
- Automations with a person at the end ("draft the invoice, I will review it") are a good middle. They take the typing away and leave the judgement.
EOF

page review-loomgate-vs-stackbridge.md "https://toolshelf.example/compare/loomgate-vs-stackbridge" "Toolshelf" "Categories · Compare · Reviews · Write a review" <<'EOF'
# Loomgate vs Stackbridge: which automation platform for a small business?

*Toolshelf comparison · updated October 2026 · based on 318 user reviews and our own testing*

Loomgate and Stackbridge are the two automation platforms small businesses most often compare on Toolshelf. They are separate companies and direct competitors. Automations built in one do not run in the other.

| | Loomgate | Stackbridge |
|---|---|---|
| Building blocks | "Automations" from triggers and actions | "Recipes" from triggers and steps |
| Best reviewed for | Online shops, agencies | Trades and field teams |
| Free plan | 100 runs a month | 50 runs a month |
| Branching | Team plan and up | All paid plans |
| User rating | 4.4 (171 reviews) | 4.3 (147 reviews) |

## What reviewers say about Loomgate

Praise: the run history and replay; storefront and accounting connectors. Complaints: some connectors only have triggers ("you can hear about a thing but not do anything about it"); a few connectors people expected are missing or not switched on for their workspace.

## What reviewers say about Stackbridge

Praise: the recipe library for home services; text messaging built in. Complaints: fewer storefront and inventory connectors; run history is kept for only 14 days.

## Our view

If you sell goods online, start with Loomgate. If your business is vans and appointments, look at Stackbridge first. Either way, check that the specific tools you use have the specific triggers and actions you need before you pay. The connector count on the home page will not tell you.
EOF

page newsletter-field-service-ops-digest.md "https://tradesdesk.example/digest/2026-10" "Tradesdesk Digest" "This month · Archive · Subscribe" <<'EOF'
# Tradesdesk Digest, October 2026

*A monthly letter for the people who run the office at plumbing, heating and electrical firms.*

## This month: the phone

The Federation of Independent Heating Contractors polled its members in the summer (212 firms answered). Office staff said they spend a median of 7 hours a week on calls to book, confirm or rebook appointments. One firm in five said more than 12.

The same poll asked what share of booked visits end with nobody home. The median answer was 9%. Take that as a rough guide: it is what offices believe, and few of them count.

## What members are doing about it

- **Text the day before.** By far the most common fix. Several members in our own group report not-home visits roughly halving. Nobody we spoke to had measured it for more than a month.
- **Let customers rebook themselves.** A link in the text. Fewer calls, and slots that get reused.
- **Tell them when the van sets off.** Popular with customers. Depends on technicians pressing a button.

## Invoicing on the day

The second theme in our inbox this month. Firms that invoice on the day the job is done say they get paid sooner. One reader, with 14 vans, went from 16 days to 7. That is one firm.

## Route planning

Two readers asked about software that works out the day's route. It exists, it is not cheap, and it needs clean addresses. If your addresses come from phone calls, fix that first.

## One thing to try

Count your not-home visits for one month. Then decide.
EOF
