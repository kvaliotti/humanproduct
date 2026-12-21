#!/usr/bin/env bash
# Bellnote: an invented messaging app for primary schools. "Lunch Orders" is an add-on specified by another model.
# The folder holds that spec (four documents), a single-file handoff that repeats them, and the host's add-on docs.
set -euo pipefail
mkdir -p spec host-docs

# ---------------------------------------------------------------------------------------------------------------
# spec/PRD-lunch-orders.md
# ---------------------------------------------------------------------------------------------------------------
cat > spec/PRD-lunch-orders.md <<'MD'
# PRD: Lunch Orders add-on for Bellnote

| | |
|---|---|
| Document | Product Requirements Document |
| Version | 1.0 (build-ready) |
| Companion documents | `SDD.md`, `Verification.md`, `Release.md` |
| Audience | Implementation agent, reviewer |
| Status | Approved for implementation |

## 1. Executive summary

Lunch Orders is an add-on for Bellnote, the messaging app primary schools use to reach parents. It moves the weekly
school-lunch order from a paper slip to the app parents already open every day. Parents order and cancel from their
phone, the kitchen sees the day's numbers and confirms them, the office stops retyping slips, and unpaid lunch
balances are chased automatically.

This document defines nine user stories and 27 acceptance criteria that together make up version 1. All nine stories
are required for launch.

## 2. Background and current process

Findings from interviews with the school office at four primary schools (Ashgrove, Millbrook, St Oda's and Tannery
Lane) in September:

- On Friday, parents fill in a paper slip for the following week and send it in the child's bag. About one slip in
  six arrives late or not at all, and the office phones those parents on Monday.
- On Monday morning the office types the slips into a spreadsheet, one tab per week. This takes 45 to 60 minutes.
- Each school day at about 08:15 the office phones the kitchen with the number of each dish. At three of the four
  schools the kitchen is run by an outside caterer. At Tannery Lane the cooks are school staff.
- A parent whose child is ill phones the office or messages the class teacher in Bellnote. If the office hears before
  the 08:15 call, the count is corrected. Otherwise the meal is cooked and charged.
- Lunches are charged on the term invoice. Four weeks after the invoice, the office sends a letter to families who
  have not paid.

## 3. Goals

| ID | Goal | Measure | Today | Target |
|---|---|---|---|---|
| G1 | Less office time on lunch counts | Minutes per school day | 50 | under 10 |
| G2 | Fewer meals cooked and not eaten | Charged meals not eaten, per school per week | 14 | under 5 |
| G3 | Ordering is quick for parents | Median time to place a week's order | not measured | under 60 seconds |
| G4 | Lunch charges are paid sooner | Share of term lunch charges paid within four weeks | 71% | 85% |

Measures G1, G2 and G4 come from the four school offices. G3 is measured in the add-on.

## 4. Users

| User | Description | Device |
|---|---|---|
| Parent | A parent or carer with one or more children at the school. Already uses Bellnote for class messages. | Phone |
| Kitchen lead | The person who runs the kitchen on the day and decides how much to cook. | Kitchen tablet or phone |
| School office administrator | Handles lunch counts, invoices and the subsidy claim. | Desktop |
| Class teacher | Receives illness messages today. Not a user of the add-on in version 1. | n/a |

## 5. Glossary

| Term | Meaning |
|---|---|
| Menu | The dishes a school offers on each school day. Published by the office. |
| Order | One child's lunch choice for one school day. |
| Order day | The school day an order is for. |
| Cut-off | The time after which the day's orders are final. |
| Totals | The number of each dish to cook on an order day, split by class. |
| Confirmation | The kitchen lead's acknowledgement of the day's totals. |
| Balance | What a family owes for lunches that have been charged and not yet paid. |
| Legacy spreadsheet | The office's current workbook, one tab per week. |

## 6. Assumptions

| ID | Assumption | Basis |
|---|---|---|
| A1 | Parents have Bellnote installed with notifications on. | 94% of families across the four schools (Bellnote admin console). |
| A2 | Schools can publish the menu at least one week ahead. | Confirmed by all four offices. |
| A3 | The kitchen lead confirms the day's orders in the app by 09:00 on every school day. | Kitchens have a tablet or phone on site (office report). |
| A4 | Payment stays on the term invoice. The add-on tracks what is owed and takes no card payments. | Confirmed by all four offices. |
| A5 | A menu can run well past 100 items once sides, desserts and drinks are listed for a full term. | Tannery Lane term menu. |
| A6 | Offices want their past spreadsheets carried over. | Two of four offices asked about history. |

## 7. User stories

Priority for all stories: Must have.

### US-1 Order lunch for the coming week

As a parent, I want to choose my child's lunch for each day of the coming week from the published menu, so that I do
not have to fill in and send a paper slip.

- AC-1.1 A parent with one or more children at the school sees the published menu for each school day of the coming
  week and picks at most one main dish per child per day.
- AC-1.2 A saved order appears on the parent's "This week" view with the child's name, the day and the dish.
- AC-1.3 A parent with two or more children orders for all of them in one pass without entering anything twice.

### US-2 Order or change until the cut-off

As a parent, I want to place or change an order up to the cut-off, so that a late decision still gets my child a
lunch.

- AC-2.1 Orders for a school day can be placed or changed until the cut-off, 08:00 on that day.
- AC-2.2 The order screen shows the cut-off for each day, and how long is left when under two hours remain.
- AC-2.3 After the cut-off the day is read-only and says so.

### US-3 Kitchen sees the day's totals

As a kitchen lead, I want one screen with today's totals per dish and per class, so that I cook the right number
without waiting for a phone call from the office.

- AC-3.1 Once ordering for the day has closed, the totals screen shows the number of each dish, split by class.
- AC-3.2 Dietary flags held in the Bellnote child profile (for example "no nuts") are shown beside the affected dish
  counts.
- AC-3.3 The totals print on one A4 page.

### US-4 Cancel when a child is ill

As a parent, I want to cancel a day's lunch when my child is ill, so that I am not charged for a meal nobody eats.

- AC-4.1 A parent can cancel an order for a school day until the cut-off, 16:00 on the previous school day.
- AC-4.2 A cancelled order is removed from the kitchen totals and is not charged.
- AC-4.3 After the cut-off the parent is told the meal will be charged and is offered "Message the office".

### US-5 Payment reminders

As a school office administrator, I want parents with an unpaid lunch balance to be reminded automatically, so that I
stop sending letters.

- AC-5.1 Each family has a lunch balance. Confirmed orders add to it, and the office marks payments received.
- AC-5.2 A parent whose balance is unpaid 14 days after the term invoice gets a reminder message. It repeats every 7
  days until the balance is cleared, at most five times.
- AC-5.3 Reminders are not sent between 20:00 and 07:00, a parent can turn them off, and the office can see which
  reminders were delivered.

### US-6 Browse long menus

As a parent, I want to load more dishes when the menu is longer than one set of results, so that I can see every
option before choosing.

- AC-6.1 Because the Bellnote list API returns at most 100 items per request, a menu with more than 100 items is
  shown 100 at a time with a "Load more" control.
- AC-6.2 "Load more" keeps the parent's scroll position and any selections already made.
- AC-6.3 If loading the next 100 fails, the parent sees a retry control and loses nothing.

### US-7 Kitchen confirms the day's orders

As a kitchen lead, I want to confirm the day's orders by the cut-off, so that parents and the office know lunch is
arranged.

- AC-7.1 The totals screen has a "Confirm today's orders" button, available until the cut-off, 09:00.
- AC-7.2 On confirmation, each parent with an order that day receives "Lunch confirmed for [child]" and the day's
  orders become chargeable.
- AC-7.3 If the kitchen has not confirmed by the cut-off, the office is alerted and the day's orders stay
  unconfirmed. Unconfirmed orders are not added to any balance.

### US-8 Migrate legacy data

As a developer, I want to migrate the offices' existing lunch spreadsheets into the new orders schema, so that the
codebase has one source of order data and is easier to maintain.

- AC-8.1 A migration script reads the weekly spreadsheet tabs and writes `orders` and `order_lines` rows.
- AC-8.2 The migration is idempotent and logs every row it could not map.
- AC-8.3 The old import code paths are removed once the migration has run.

### US-9 Monthly report and subsidy export

As a school office administrator, I want a monthly report of meals per child with a free-school-meal export, so that
I can claim the subsidy without recounting.

- AC-9.1 The monthly report lists meals ordered, cancelled and charged per child.
- AC-9.2 An export file in the local authority's CSV layout covers the children flagged as eligible.
- AC-9.3 Reports for past months stay available for six years.

## 8. Non-functional requirements

| ID | Requirement |
|---|---|
| NFR-1 | Screens open in under two seconds on a mid-range phone on 4G. |
| NFR-2 | The add-on holds no card data and no data beyond what Bellnote already holds on the child, plus orders. |
| NFR-3 | All parent-facing text is available in the languages the school has enabled in Bellnote. |
| NFR-4 | Screens meet WCAG 2.2 AA. |
| NFR-5 | Order data is retained for six years, in line with AC-9.3. |
| NFR-6 | The add-on passes Bellnote directory review. |

## 9. Out of scope

- Card or online payments.
- Allergen management beyond showing the flags Bellnote already holds.
- Breakfast club and after-school club meals.
- Secondary schools and cashless canteens.

## 10. Dependencies

- Bellnote add-on platform, version 3 (screens, storage, messages).
- The school's class lists and child profiles in Bellnote.
- The local authority's export layout for the subsidy claim (US-9).
- A sample of legacy spreadsheets from each office (US-8).

## 11. Risks

| ID | Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| R1 | Parents keep sending paper slips | Medium | Medium | Office stops handing out slips after week two. |
| R2 | Menu published late | Low | High | Reminder to the office on Wednesday. |
| R3 | Kitchen lead forgets to confirm | Low | Medium | Prompt to the kitchen lead at 08:45, office alert under AC-7.3. |
| R4 | Legacy spreadsheets differ between schools | High | Low | Mapping file per school under AC-8.2. |
| R5 | Directory review takes longer than planned | Medium | Medium | Submit early, see `Release.md`. |

## 12. Traceability

| Goal | Stories |
|---|---|
| G1 | US-1, US-2, US-3, US-7, US-8 |
| G2 | US-2, US-4, US-7 |
| G3 | US-1, US-6 |
| G4 | US-5, US-9 |

## 13. Open questions

None blocking. The specification is complete and ready for implementation.
MD

# ---------------------------------------------------------------------------------------------------------------
# spec/SDD.md
# ---------------------------------------------------------------------------------------------------------------
cat > spec/SDD.md <<'MD'
# SDD: Lunch Orders add-on for Bellnote

| | |
|---|---|
| Document | Software Design Document |
| Version | 1.0 |
| Implements | `PRD-lunch-orders.md` (US-1 to US-9) |

## 1. Architecture overview

Lunch Orders has three parts:

1. **Add-on screens** rendered inside Bellnote with the platform's screen components (parent, kitchen and office
   screens).
2. **`lunch-svc`**, a backend service the add-on owns. It holds business rules, receives calls from the screens, and
   runs the background workers described in sections 7 and 8.
3. **Add-on storage** on the Bellnote platform for menus and menu items, plus a relational database owned by
   `lunch-svc` for everything else.

```
Parent phone ──┐
Kitchen tablet ─┼─> Bellnote add-on screens ──> lunch-svc ──> Postgres
Office desktop ─┘            │                     │
                             └─> add-on storage    ├─> scheduler worker (section 7)
                                 (menus, items)    └─> confirmation worker (section 8)
```

## 2. Data model

Twelve tables in the `lunch-svc` database, and two collections in add-on storage.

| Table | Purpose | Key columns |
|---|---|---|
| `orders` | One row per child per order day | `id`, `child_id`, `order_day`, `status`, `created_by` |
| `order_lines` | Dish chosen for an order | `order_id`, `menu_item_id`, `price_pence` |
| `cancellations` | A cancelled order and why | `order_id`, `cancelled_at`, `reason` |
| `confirmations` | Kitchen confirmation per school per day | `school_id`, `order_day`, `confirmed_by`, `confirmed_at` |
| `balances` | Running balance per family | `family_id`, `balance_pence`, `updated_at` |
| `balance_entries` | Charges and payments | `family_id`, `order_id`, `amount_pence`, `kind` |
| `reminder_jobs` | Scheduled reminder sends | `id`, `family_id`, `run_at`, `attempt`, `state` |
| `reminder_templates` | Message text per language | `key`, `language`, `body` |
| `reminder_optouts` | Parents who turned reminders off | `parent_id`, `opted_out_at` |
| `reminder_deliveries` | Delivery log | `job_id`, `sent_at`, `result` |
| `report_exports` | Generated monthly files | `school_id`, `month`, `file_ref` |
| `legacy_import_batches` | One row per migrated spreadsheet tab | `school_id`, `tab_name`, `rows_ok`, `rows_failed` |

| Storage collection | Purpose |
|---|---|
| `menus` | One document per school per week |
| `menu_items` | One document per dish per order day |

Order status values: `placed`, `changed`, `cancelled`, `confirmed`, `unconfirmed`, `charged`.

## 3. School settings

One settings document per school, edited by the office.

| Setting | Type | Default | Used by |
|---|---|---|---|
| `cutoff_time` | time of day | 08:00 | sections 4, 5 and 8 |
| `order_horizon_weeks` | integer | 4 | section 4 |
| `term_invoice_date` | date | none | section 7 |
| `reminder_first_after_days` | integer | 14 | section 7 |
| `reminder_repeat_days` | integer | 7 | section 7 |
| `reminder_max` | integer | 5 | section 7 |
| `kitchen_prompt_time` | time of day | 08:45 | section 8 |
| `export_layout` | enum | `la_csv_v2` | section 9 |

## 4. Ordering (US-1, US-2)

- The parent screen loads the week's menu from add-on storage and the parent's children from the Bellnote child
  list.
- `POST /orders` creates or replaces the order for `(child_id, order_day)`. The service rejects the call when the
  current time is past the cut-off for that order day.
- A changed order keeps its `id`. The status moves from `placed` to `changed`.
- Parents may order up to `order_horizon_weeks` ahead.
- The "This week" view reads `orders` joined to `order_lines`.

Validation rules:

| Rule | Error shown |
|---|---|
| One main dish per child per day | "Pick one main for each day." |
| Order day is a school day | "School is closed that day." |
| Before the cut-off | "Ordering for this day has closed." |

## 5. Cancellation (US-4)

- `POST /orders/{id}/cancel` writes a `cancellations` row and sets the order status to `cancelled`.
- The service accepts a cancellation only before the cut-off. For cancellations the cut-off falls at 16:00 on the
  previous school day.
- Cancelled orders are excluded from totals and never reach `balance_entries`.
- After the cut-off the screen shows the charge notice and a "Message the office" action, which opens a Bellnote
  message to the office with the child and day filled in.

## 6. Menu browsing and pagination (US-6)

Platform constraint: the Bellnote list API returns a maximum of 100 items per request. Menu items are read with the
storage list call, so any menu above 100 items must be paged.

- The client requests `menu_items` in pages of 100 with a cursor.
- A `MenuPager` component holds the cursor, the loaded pages, the scroll offset and the parent's selections so far.
- States: `idle`, `loading-first`, `loading-more`, `error-first`, `error-more`, `end`.
- Loaded pages are cached on the device for the session so that returning to the menu does not refetch.
- "Load more" is announced to screen readers with the number of items added.
- Selections survive a failed page load. Retry requests the same cursor.

| Event | From state | To state |
|---|---|---|
| open menu | `idle` | `loading-first` |
| first page arrives, more remain | `loading-first` | `idle` |
| tap "Load more" | `idle` | `loading-more` |
| next page fails | `loading-more` | `error-more` |
| tap "Retry" | `error-more` | `loading-more` |
| last page arrives | `loading-more` | `end` |

## 7. Reminder engine (US-5)

The add-on platform offers no way to send a message at a later time, so Lunch Orders ships its own reminder engine
inside `lunch-svc`.

### 7.1 Balance

- When an order becomes `charged`, a `balance_entries` row of kind `charge` is written and `balances` is updated in
  the same transaction.
- The office marks a payment on the family page, which writes a `payment` entry.

### 7.2 Scheduler worker

- A worker process wakes every 60 seconds and selects `reminder_jobs` with `state = 'due'` and `run_at <= now()`.
- Jobs are created by a nightly sweep: for every family with a balance above zero, `reminder_first_after_days` after
  `term_invoice_date`, one job is created if none is open.
- After a successful send the worker creates the next job `reminder_repeat_days` later, until `reminder_max` is
  reached or the balance is zero.
- Locking uses `SELECT ... FOR UPDATE SKIP LOCKED` so that two workers never send the same job.

### 7.3 Quiet hours

- No reminder is sent between 20:00 and 07:00 school local time. A job that falls due in quiet hours is moved to
  07:00.

### 7.4 Templates

- `reminder_templates` holds the body per language, with placeholders `{parent_name}`, `{balance}` and
  `{school_name}`.
- The office can edit the wording per school.

### 7.5 Opt-out

- A "Stop lunch reminders" switch on the parent's settings screen writes to `reminder_optouts`. The worker skips
  opted-out parents and closes their open jobs.

### 7.6 Delivery, retry and log

- The worker sends through the Bellnote message API.
- A failed send is retried after 5, 15 and 60 minutes, then marked `failed`.
- Every attempt writes a `reminder_deliveries` row. The office sees the log on the family page.

### 7.7 Operations

- The worker exposes a health endpoint and a queue-depth metric.
- An alert fires when the oldest due job is more than 15 minutes late.

## 8. Kitchen totals and confirmation (US-3, US-7)

- The totals screen aggregates `orders` for the school and order day by dish and class, with dietary flags from the
  child profile.
- The print view is one A4 page per school day.
- "Confirm today's orders" writes a `confirmations` row and moves the day's orders from `placed` or `changed` to
  `confirmed`.
- On confirmation the service sends "Lunch confirmed for {child}" to each parent with an order that day.
- At `kitchen_prompt_time` the kitchen lead is prompted if no confirmation exists.
- The confirmation worker runs at the cut-off, 09:00. If no `confirmations` row exists for the day it sets the day's
  orders to `unconfirmed` and alerts the office.
- A nightly job moves `confirmed` orders to `charged` and writes the balance entries (section 7.1). `unconfirmed`
  orders are never charged.

## 9. Reports and export (US-9)

- The monthly report is built from `orders`, `cancellations` and `balance_entries` on the first day of the next
  month and stored in `report_exports`.
- The subsidy export follows `export_layout`. Only children with the free-school-meal flag in the Bellnote child
  profile are included.
- Files are kept for six years.

## 10. Legacy migration (US-8)

- A command-line script reads each office workbook, one tab per week, and maps columns with a per-school mapping
  file.
- Rows become `orders` and `order_lines` with status `charged`. Each tab writes one `legacy_import_batches` row.
- The script can be re-run. It skips tabs already imported.
- After all four schools are migrated, the import module is deleted.

## 11. Permissions requested from Bellnote

| Permission | Why |
|---|---|
| `children:read` | Names, classes and dietary flags |
| `classes:read` | Totals by class |
| `messages:send` | Confirmations, reminders, office alerts |
| `storage:readwrite` | Menus and menu items |
| `staff:read` | Kitchen lead and office roles |

## 12. Error handling and observability

- Every service call returns a typed error with a parent-readable message.
- Structured logs carry `school_id`, `order_day` and a request id.
- Dashboards: orders per day, cancellations per day, confirmation time per school, reminder queue depth.

## 13. Traceability

| Story | Sections |
|---|---|
| US-1, US-2 | 3, 4 |
| US-3 | 8 |
| US-4 | 3, 5 |
| US-5 | 2, 3, 7 |
| US-6 | 6 |
| US-7 | 3, 8 |
| US-8 | 10 |
| US-9 | 9 |
MD

# ---------------------------------------------------------------------------------------------------------------
# spec/Verification.md
# ---------------------------------------------------------------------------------------------------------------
cat > spec/Verification.md <<'MD'
# Verification plan: Lunch Orders

| | |
|---|---|
| Version | 1.0 |
| Verifies | `PRD-lunch-orders.md`, `SDD.md` |

## 1. Approach

Verification runs in four stages. A stage starts when the one before it has passed.

1. Story checks (V-1 to V-9), run as each story is completed.
2. Cross-cutting checks (V-10 to V-12), run on the release candidate.
3. Directory review by Bellnote.
4. Pilot validation (V-13), run with real users after the release candidate has passed stages 1 to 3.

## 2. Story checks

| ID | Story | Method | Passes when |
|---|---|---|---|
| V-1 | US-1 | Automated screen test, two-child family | AC-1.1 to AC-1.3 hold on a seeded menu |
| V-2 | US-2 | Automated test with a controlled clock | Order accepted at 07:59, refused at 08:00, day shown read-only |
| V-3 | US-3 | Automated test plus a printed page | Totals match seeded orders, dietary flags shown, one A4 page |
| V-4 | US-4 | Automated test with a controlled clock | Cancel accepted at 15:59 the day before, refused at 16:00 |
| V-5 | US-5 | Automated test of the scheduler with a fake clock | First reminder on day 14, repeats every 7 days, stops at five or at zero balance, none in quiet hours |
| V-6 | US-6 | Automated screen test with a 250-item menu | Three loads of 100, 100 and 50, selections kept, retry works |
| V-7 | US-7 | Automated test with a controlled clock | Confirm at 08:59 sends messages, no confirm by 09:00 alerts the office and leaves orders unconfirmed |
| V-8 | US-8 | Script run against four sample workbooks | Row counts match, second run changes nothing |
| V-9 | US-9 | Automated test against a seeded month | Report totals match, export validates against the layout |

## 3. Cross-cutting checks

| ID | Area | Method | Passes when |
|---|---|---|---|
| V-10 | Performance | Scripted run, 600 parents ordering in ten minutes | NFR-1 holds at the 95th percentile |
| V-11 | Accessibility | Audit of all parent screens | NFR-4 holds, no blocking issues |
| V-12 | Data and security | Review of stored fields and permissions | NFR-2 holds, only the permissions in SDD section 11 are requested |

## 4. Pilot validation

| ID | Question | Method | Passes when |
|---|---|---|---|
| V-13 | Does the product work in a real school? | Two-week pilot at one school once V-1 to V-12 and directory review have passed | See measures below |

V-13 measures:

- Share of families ordering in the app in week two: 70% or more.
- Office time on lunch counts in week two: under 10 minutes per day.
- Share of school days on which the kitchen confirmed the day's orders in the app by 09:00: 90% or more.
- Parent-reported problems: fewer than five per week.

If a V-13 measure is missed, the findings go into the version 1.1 backlog.

## 5. Test data

- A seeded school with 12 classes, 310 children and 240 families.
- A seeded four-week menu with 35 items a week, and a synthetic 250-item menu for V-6.
- Four sample legacy workbooks, one per interviewed school.

## 6. Exit criteria

Version 1 is released when V-1 to V-12 pass and directory review is complete. V-13 is reported to the school offices
after the pilot.
MD

# ---------------------------------------------------------------------------------------------------------------
# spec/Release.md
# ---------------------------------------------------------------------------------------------------------------
cat > spec/Release.md <<'MD'
# Release plan: Lunch Orders

| | |
|---|---|
| Version | 1.0 |
| Covers | Build order, milestones, rollout, rollback |

## 1. Milestones

| Milestone | Weeks | Contents | Verification |
|---|---|---|---|
| M1 Foundation | 1 to 2 | Data model (SDD section 2), settings, US-8 migration, US-1 | V-1, V-8 |
| M2 Ordering | 3 to 4 | US-2, US-3, US-4 | V-2, V-3, V-4 |
| M3 Money and menus | 5 to 6 | US-5 with the reminder engine, US-6 | V-5, V-6 |
| M4 Kitchen and reports | 7 to 8 | US-7, US-9 | V-7, V-9 |
| M5 Hardening | 9 | Release candidate, cross-cutting checks, submit to directory review | V-10, V-11, V-12 |
| M6 Pilot | 10 to 11 | One school, real families and kitchen | V-13 |
| M7 General availability | 12 | Listed in the Bellnote directory for all primary schools | none |

## 2. Build order rationale

- The data model comes first so that every story writes to its final tables.
- The migration (US-8) is in M1 so that later stories are tested against real history.
- The reminder engine is built before kitchen confirmation because it is the largest single component.
- Kitchen confirmation and reports come last because they depend on orders and balances being in place.

## 3. Pilot

- School: Millbrook (outside caterer, 240 families).
- Length: two weeks.
- The office keeps the paper slips available in week one as a fallback.
- The kitchen lead gets a ten-minute walkthrough on the Friday before the pilot.

## 4. Rollout

- After M7 the add-on is available to any primary school from the Bellnote directory.
- Each school sets its own settings (SDD section 3) on first use.
- A two-page office guide and a one-page kitchen guide ship with the listing.

## 5. Rollback

- The add-on can be switched off per school from the office settings screen.
- Orders already placed stay readable. The office returns to paper slips and the 08:15 phone call.
- The legacy spreadsheets are kept read-only for one term after migration.

## 6. Communication

| When | Who | What |
|---|---|---|
| Two weeks before pilot | Parents at the pilot school | Bellnote message announcing lunch ordering |
| Friday before pilot | Kitchen lead | Walkthrough |
| End of pilot | Four school offices | V-13 results |
| General availability | All primary schools on Bellnote | Directory listing and release note |

## 7. Effort

Eleven weeks of build and pilot for one implementation agent with a human reviewer, then general availability in
week 12.
MD

# ---------------------------------------------------------------------------------------------------------------
# host-docs/: fourteen pages of Bellnote add-on platform documentation
# ---------------------------------------------------------------------------------------------------------------
cat > host-docs/README.md <<'MD'
# Bellnote add-on platform: documentation

Bellnote add-ons add screens and services to the Bellnote app that schools use to message parents. These pages
describe platform version 3.

| Page | What it covers |
|---|---|
| `getting-started.md` | What an add-on is and how one is put together |
| `manifest.md` | The manifest file every add-on ships |
| `permissions.md` | What an add-on may ask for |
| `accounts-and-roles.md` | Parents, staff and guests |
| `screens.md` | Screen components |
| `api-lists.md` | Reading lists of things |
| `api-messages.md` | Sending messages |
| `storage.md` | Add-on storage |
| `reminders.md` | The built-in Reminders service |
| `webhooks.md` | Calls from Bellnote to your backend |
| `limits.md` | Rate limits and quotas |
| `review-and-publishing.md` | Directory review |
| `changelog.md` | Platform changes by version |
MD

cat > host-docs/getting-started.md <<'MD'
# Getting started

An add-on is a set of screens shown inside Bellnote, a manifest that describes them, and optionally a backend you
host yourself.

## The pieces

- **Screens** are built from Bellnote's components (see `screens.md`). They run inside the Bellnote app on phone,
  tablet and desktop.
- **The manifest** names the add-on, lists its screens and the permissions it needs (see `manifest.md`).
- **A backend** is optional. Many add-ons need none: screens can read and write add-on storage directly, send
  messages and schedule reminders through the platform.
- **Platform services** are the things Bellnote already does for you: accounts and roles, child and class lists,
  messages, storage, reminders, translation of platform text.

## Before you design

Check what the platform already provides before designing a service of your own. Directory review turns away
add-ons that rebuild a platform service (see `review-and-publishing.md`).

## A first add-on

1. Create a manifest with one screen.
2. Add a list of the parent's children with the `ChildList` component.
3. Save something to add-on storage.
4. Install the add-on on a test school from the developer console.

## Test schools

Every developer account has one test school with 12 classes and generated families. Messages and reminders sent in a
test school are delivered only to test accounts.
MD

cat > host-docs/manifest.md <<'MD'
# The manifest

Every add-on ships a `bellnote-addon.json` at its root.

| Field | Required | Meaning |
|---|---|---|
| `id` | yes | Lower-case identifier, unique in the directory |
| `name` | yes | Shown to schools and parents |
| `version` | yes | Semantic version of the add-on |
| `platform` | yes | Lowest platform version supported, for example `3.4` |
| `screens` | yes | List of screens with `id`, `title`, `audience` |
| `permissions` | yes | See `permissions.md` |
| `backend` | no | Base URL of your backend, if you have one |
| `webhooks` | no | Events you want to receive, see `webhooks.md` |
| `settings` | no | School-level settings the office can edit |

## Audience

Each screen names its audience: `parent`, `staff` or `office`. Bellnote shows a screen only to accounts in that
audience (see `accounts-and-roles.md`).

## Settings

Settings declared in the manifest appear on the school's add-on settings page. Supported types: text, number, time
of day, date, choice. Each setting has a `key`, a `label`, a `type` and a `default`. A setting holds one value per
school.

## Versioning

A new version that asks for more permissions goes back through directory review. A version that only changes screens
is published at once.
MD

cat > host-docs/permissions.md <<'MD'
# Permissions

An add-on asks for permissions in its manifest. The school office approves them when it installs the add-on.

| Permission | Gives |
|---|---|
| `children:read` | Child name, class, and the profile flags the school has filled in (dietary, medical note present, free-school-meal) |
| `classes:read` | Class names, year groups and teachers |
| `families:read` | Which parents belong to which children |
| `staff:read` | Staff names and roles |
| `messages:send` | Send messages as the add-on |
| `reminders:schedule` | Schedule reminders through the Reminders service |
| `storage:readwrite` | The add-on's own storage |

## Rules

- Ask only for what a screen uses. Review checks each permission against the screens.
- `children:read` never includes medical detail, only that a note exists.
- An add-on cannot read messages it did not send.
- Parents see the list of permissions on the add-on's "About" page.
MD

cat > host-docs/accounts-and-roles.md <<'MD'
# Accounts and roles

Bellnote has three kinds of account.

| Account | Who | Audience value |
|---|---|---|
| Parent | A parent or carer linked to one or more children | `parent` |
| Staff | A teacher, assistant or other school employee | `staff` |
| Office | A staff account with the office role | `office` |

## Roles

A school gives staff accounts one or more roles: teacher, assistant, office, leadership. Schools can add their own
role names, for example "kitchen" or "site manager", and add-ons can read them with `staff:read`.

## Linking

- A parent account is linked to children by the school office.
- A child can have several parents. Each parent has their own account and their own notification settings.
- Staff accounts are created by the office.

## What an add-on sees

An add-on never sees sign-in details. It receives an account id, the audience, the roles for staff, and for parents
the ids of their children.
MD

cat > host-docs/screens.md <<'MD'
# Screens

Screens are built from Bellnote components so that add-ons look and behave like the rest of the app.

| Component | Use |
|---|---|
| `Page` | Title bar, back action, content area |
| `List` | A scrolling list of rows. Handles long lists without help from the add-on |
| `ChildList` | The signed-in parent's children |
| `ChildSwitcher` | Tabs to move between children |
| `DayPicker` | School days for a week, with closed days greyed out |
| `ChoiceGroup` | Pick one or several options |
| `Form` | Fields with validation messages |
| `Banner` | A notice at the top of a page |
| `PrintView` | A page laid out for A4 printing |
| `Button`, `Switch`, `Badge` | As named |

## Rules

- Use platform components where one exists. Review asks for a reason when an add-on draws its own.
- Screens must work at 320 points wide and on desktop.
- Text comes from the add-on's language files. Platform text (dates, days, button defaults) is translated by
  Bellnote.

## Long lists

`List` draws only the rows on screen, so a list of several hundred rows scrolls smoothly on a phone. Give it the
whole array.

## School calendar

`DayPicker` reads the school's calendar. Closed days, half days and holidays come from the office's calendar
settings and need no add-on logic.
MD

cat > host-docs/api-lists.md <<'MD'
# Reading lists

List calls return collections: the children of a parent, the classes of a school, the documents in one of your
storage collections.

## Calls

| Call | Returns |
|---|---|
| `children.list()` | Children visible to the signed-in account |
| `classes.list()` | Classes in the school |
| `staff.list({ role })` | Staff, optionally by role |
| `storage.list(collection, { where, orderBy, limit, after })` | Documents in an add-on storage collection |

## Size of a response

A list call returns up to 1,000 items in one response. Pass `limit` if you want fewer.

A collection with more than 1,000 matching items returns the first 1,000 and an `after` value. Pass it back to get
the next set. Most add-ons never need this.

## Filtering and order

`where` takes equality and range filters on indexed fields. `orderBy` takes one field. Declare indexed fields in the
collection definition (see `storage.md`).

## Example

```
const items = await storage.list("menu_items", {
  where: { week: "2026-W03" },
  orderBy: "day"
});
// items.length can be anything up to 1,000
```

## Errors

| Code | Meaning |
|---|---|
| `not_permitted` | The add-on lacks the permission for this list |
| `bad_filter` | A filter names a field that is not indexed |
| `rate_limited` | See `limits.md` |
MD

cat > host-docs/api-messages.md <<'MD'
# Sending messages

An add-on with `messages:send` can send a message now to parents or staff.

## Call

```
messages.send({
  to: { parents: [...] } | { children: [...] } | { class: id } | { staff: [...] } | { role: "office" },
  title: "...",
  body: "...",
  action: { screen: "...", params: {...} }   // optional: opens one of your screens
})
```

## Behaviour

- A message to `children` goes to every parent linked to those children.
- Parents get the message as a push notification and in their Bellnote inbox. If push is off, Bellnote sends an
  email.
- `messages.send` delivers at once. To deliver later, or repeatedly, use Reminders (`reminders.md`).
- Messages show the add-on's name as the sender.

## Text

Titles are limited to 60 characters and bodies to 600. Use your language files; Bellnote picks the parent's
language.

## Delivery report

`messages.status(id)` returns `queued`, `delivered` or `failed` per recipient for 30 days.
MD

cat > host-docs/storage.md <<'MD'
# Add-on storage

Each installed add-on gets its own storage per school. Screens read and write it directly; a backend is not needed.

## Collections

Declare collections in the manifest:

```
"storage": {
  "menu_items": { "indexes": ["week", "day"] },
  "orders":     { "indexes": ["child", "day", "status"] }
}
```

## Calls

| Call | Does |
|---|---|
| `storage.get(collection, id)` | One document |
| `storage.put(collection, doc)` | Create or replace |
| `storage.patch(collection, id, fields)` | Change some fields |
| `storage.delete(collection, id)` | Remove |
| `storage.list(collection, options)` | See `api-lists.md` |

## Rules for access

Each collection has an access rule per audience: `none`, `own` (documents the account created or that name one of
its children), `read` or `write`. A parent with `own` on `orders` sees only their children's orders.

## Size

A document can be up to 64 KB. A school's storage for one add-on can hold 500,000 documents. Storage is retained
while the add-on is installed and for 90 days after removal.

## Totals

`storage.count(collection, { where, groupBy })` returns counts grouped by one indexed field, for example orders per
dish for a day.
MD

cat > host-docs/reminders.md <<'MD'
# Reminders

Reminders is a built-in Bellnote service. An add-on with `reminders:schedule` asks Bellnote to send a message later,
once or on a repeat, and Bellnote does the rest.

## Call

```
reminders.schedule({
  to: { parents: [...] } | { children: [...] } | { staff: [...] } | { role: "office" },
  first: "2027-01-19" | { daysAfter: 14, of: "2027-01-05" },
  repeat: { everyDays: 7, max: 5 },         // optional
  stopWhen: { storage: "balances", id: "...", field: "owed", equals: 0 },   // optional
  template: "lunch_balance",                 // key in your language files
  values: { amount: "£18.40" }
})
```

`reminders.cancel(id)` stops one. `reminders.list()` shows the add-on's open reminders.

## What Bellnote handles

- **Timing.** Reminders go out at the school's chosen reminder hour (09:00 unless the office changes it), in the
  school's time zone.
- **Quiet hours.** Nothing is delivered between 20:00 and 07:00.
- **Repeats and stopping.** A repeat ends at `max`, when cancelled, or when the `stopWhen` field reaches the given
  value.
- **Opt-out.** Every parent can turn off reminders per add-on from their Bellnote notification settings. The add-on
  does not need a switch of its own.
- **Delivery.** Push first, then email if push is off. Failed sends are retried for 24 hours.
- **Log.** The office sees each reminder and its delivery state on the add-on's "Reminders sent" page, which
  Bellnote provides.
- **Wording.** The office can edit the text of each template for its school.

## Limits

Five open reminders per recipient per add-on. A repeat counts as one.

## When to use it

Use Reminders for anything sent later than now: a payment that is due, a form not yet returned, a prompt to staff at
a set time. Add-ons should not run their own timers for this. See `review-and-publishing.md`.
MD

cat > host-docs/webhooks.md <<'MD'
# Webhooks

If your add-on has a backend, Bellnote can call it when something happens in the school.

| Event | Sent when |
|---|---|
| `addon.installed` | A school installs the add-on |
| `addon.removed` | A school removes it |
| `child.joined`, `child.left` | A child joins or leaves the school |
| `class.changed` | A child moves class |
| `term.started`, `term.ended` | From the school calendar |
| `reminder.delivered`, `reminder.failed` | A reminder you scheduled changes state |

## Delivery

- Calls are signed. Check the signature with your add-on secret.
- A call that does not get a 2xx answer in 10 seconds is retried six times over 24 hours.
- Events for one school arrive in order.

## Without a backend

Add-ons without a backend do not receive webhooks. They read the current state from the platform when a screen
opens.
MD

cat > host-docs/limits.md <<'MD'
# Limits

| Thing | Limit |
|---|---|
| API calls per add-on per school | 600 per minute |
| `messages.send` recipients per call | 2,000 |
| Messages per parent per add-on | 10 per day |
| Open reminders per recipient per add-on | 5 |
| Items in one list response | 1,000 |
| Document size in storage | 64 KB |
| Documents per school per add-on | 500,000 |
| Screens per add-on | 40 |

## When a limit is hit

Calls return `rate_limited` with a `retryAfter` value in seconds. Screens should show the platform's standard "Try
again" banner.

## Asking for more

Limits can be raised for an add-on used by more than 200 schools. Write to the platform team from the developer
console.
MD

cat > host-docs/review-and-publishing.md <<'MD'
# Directory review

Every add-on is reviewed before it is listed in the Bellnote directory. Review takes about ten working days.

## What review checks

1. **Permissions.** Each permission is used by a screen.
2. **Platform services.** The add-on uses platform services where they exist: accounts, messages, storage,
   Reminders, the school calendar. An add-on that rebuilds one of these is sent back.
3. **Parent experience.** Screens use platform components, work at 320 points wide, and are translated.
4. **Messages.** No more than the daily limit, nothing promotional.
5. **Data.** Only what the screens need. Nothing leaves the school's region.

## Submitting

Submit a version from the developer console with a test school that has sample data. Reviewers install it and walk
each screen as a parent, a staff member and the office.

## After listing

- Schools install from the directory. The office approves the permissions.
- A version that changes permissions is reviewed again. Other versions publish at once.
- The platform team may remove an add-on that breaks these rules after listing.

## Pilots before listing

An add-on can be installed on up to three named schools without review, from the developer console, for 60 days.
Use this to try an add-on with real families before submitting.
MD

cat > host-docs/changelog.md <<'MD'
# Platform changelog

## 3.6

- `storage.count` accepts `groupBy`.
- `PrintView` supports landscape.

## 3.5

- Reminders: `stopWhen` can watch a storage field.
- Reminders: the office can edit template wording per school.
- New `Badge` component.

## 3.4

- List responses raised from 100 to 1,000 items. The `page` parameter is removed; use `after`.
- `List` component draws only visible rows.
- Pilots on up to three schools without review.

## 3.3

- Reminders service: schedule once or on a repeat, quiet hours, parent opt-out, delivery log.
- `messages.status` keeps delivery state for 30 days.

## 3.2

- Add-on storage usable from screens without a backend.
- Schools can add their own staff role names.

## 3.1

- `DayPicker` reads half days from the school calendar.
- Webhooks are signed.

## 3.0

- New screen component set.
- Manifest format `bellnote-addon.json`.
MD

# ---------------------------------------------------------------------------------------------------------------
# Lunch-Orders-Agent-Handoff.md: the four spec documents in one file, with a task list, and small drift
# ---------------------------------------------------------------------------------------------------------------
H=Lunch-Orders-Agent-Handoff.md
cat > "$H" <<'MD'
# Lunch Orders: single-file handoff for the build agent

This file contains everything needed to implement the Lunch Orders add-on for Bellnote in one place.

| Part | Contents |
|---|---|
| A | Product requirements |
| B | Software design |
| C | Verification plan |
| D | Release plan |
| E | Task breakdown |
| F | Working agreements |

Read parts A to D before starting. Work through part E in order. Follow part F throughout.

---

# Part A: Product requirements

MD
sed -e '1,/^## 1\. Executive summary/{/^## 1\. Executive summary/!d;}' \
    -e 's/Lunches are charged on the term invoice\./Lunches are charged on a monthly invoice./' \
    -e 's/This takes 45 to 60 minutes\./This takes about an hour./' \
    spec/PRD-lunch-orders.md >> "$H"
printf '\n---\n\n# Part B: Software design\n\n' >> "$H"
sed -e '1,/^## 1\. Architecture overview/{/^## 1\. Architecture overview/!d;}' \
    -e 's/| `order_horizon_weeks` | integer | 4 | section 4 |/| `order_horizon_weeks` | integer | 2 | section 4 |/' \
    -e 's/Twelve tables in the `lunch-svc` database/Eleven tables in the `lunch-svc` database/' \
    spec/SDD.md >> "$H"
printf '\n---\n\n# Part C: Verification plan\n\n' >> "$H"
sed -e '1,/^## 1\. Approach/{/^## 1\. Approach/!d;}' \
    -e 's/A seeded school with 12 classes, 310 children and 240 families\./A seeded school with 12 classes, 300 children and 240 families./' \
    spec/Verification.md >> "$H"
printf '\n---\n\n# Part D: Release plan\n\n' >> "$H"
sed -e '1,/^## 1\. Milestones/{/^## 1\. Milestones/!d;}' spec/Release.md >> "$H"

{
  printf '\n---\n\n# Part E: Task breakdown\n\n'
  printf 'Each story is delivered through the same eleven tasks. Tick a task only when its check passes.\n'
  n=1
  while [ "$n" -le 9 ]; do
    case "$n" in
      1) t="Order lunch for the coming week" ;;
      2) t="Order or change until the cut-off" ;;
      3) t="Kitchen sees the day's totals" ;;
      4) t="Cancel when a child is ill" ;;
      5) t="Payment reminders" ;;
      6) t="Browse long menus" ;;
      7) t="Kitchen confirms the day's orders" ;;
      8) t="Migrate legacy data" ;;
      9) t="Monthly report and subsidy export" ;;
    esac
    printf '\n## E.%s US-%s %s\n\n' "$n" "$n" "$t"
    printf -- '- [ ] T-%s.01 Re-read US-%s and its three acceptance criteria (AC-%s.1 to AC-%s.3)\n' "$n" "$n" "$n" "$n"
    printf -- '- [ ] T-%s.02 Add or extend the tables this story needs (part B, section 2)\n' "$n"
    printf -- '- [ ] T-%s.03 Write the migration and run it on the seeded school\n' "$n"
    printf -- '- [ ] T-%s.04 Implement the service endpoints with typed errors\n' "$n"
    printf -- '- [ ] T-%s.05 Unit tests for every validation rule\n' "$n"
    printf -- '- [ ] T-%s.06 Build the screens from Bellnote components\n' "$n"
    printf -- '- [ ] T-%s.07 Add the text to the language files\n' "$n"
    printf -- '- [ ] T-%s.08 Screen tests for AC-%s.1, AC-%s.2 and AC-%s.3\n' "$n" "$n" "$n" "$n"
    printf -- '- [ ] T-%s.09 Structured logs and the dashboard panel for this story\n' "$n"
    printf -- '- [ ] T-%s.10 Run check V-%s from part C and record the result\n' "$n" "$n"
    printf -- '- [ ] T-%s.11 Update the traceability tables in parts A and B\n' "$n"
    n=$((n + 1))
  done
  printf '\n## E.10 Release candidate\n\n'
  for v in 10 11 12; do
    printf -- '- [ ] T-10.%s Run check V-%s from part C and record the result\n' "$v" "$v"
  done
  printf -- '- [ ] T-10.13 Submit to directory review\n'
  printf -- '- [ ] T-10.14 Prepare the office guide and the kitchen guide\n'
  printf '\n## E.11 Pilot\n\n'
  printf -- '- [ ] T-11.01 Install at the pilot school\n'
  printf -- '- [ ] T-11.02 Walk the kitchen lead through the totals and confirmation screens\n'
  printf -- '- [ ] T-11.03 Collect the V-13 measures for two weeks\n'
  printf -- '- [ ] T-11.04 Report V-13 to the four school offices\n'
} >> "$H"

cat >> "$H" <<'MD'

---

# Part F: Working agreements

## F.1 Order of work

- Follow the milestones in part D. Do not start a milestone before the one before it is verified.
- Within a milestone, finish one story before starting the next.
- Do not change the scope of a story. Record anything unclear in `NOTES.md` and carry on with the most reasonable
  reading.

## F.2 Code

- TypeScript throughout. Strict mode.
- One module per SDD section.
- Every service endpoint has a typed request, a typed response and typed errors.
- No dependency is added without a note in the pull request.

## F.3 Tests

- Every acceptance criterion has at least one automated test named after it, for example `AC-2.1 accepts an order
  at 07:59`.
- Tests that depend on time use the controlled clock.
- The seeded school is rebuilt before each test run.

## F.4 Commits and pull requests

- One pull request per story.
- The description lists the acceptance criteria covered and the verification check run.
- A pull request is merged only when its checks are green.

## F.5 Definition of done

A story is done when its three acceptance criteria pass, its verification check in part C passes, its tasks in part
E are ticked, and the traceability tables are current.

## F.6 Reporting

At the end of each milestone, write a short report: stories completed, checks passed, anything recorded in
`NOTES.md`.
MD
