#!/usr/bin/env bash
# Tallyroot (invented invoicing product): a data pack for a growth review, context docs,
# a long changelog and a small product codebase. All names and numbers are invented.
set -euo pipefail

mkdir -p context product/src/telemetry product/src/automations/sequences \
  product/src/automations/flows product/src/automations/assistant product/src/lib

# ---------------------------------------------------------------- data pack
cat > data-pack.md <<'EOF'
# Reminder automations: data pack for the growth review

Prepared by Analytics (Ines Marchetti) · exported 6 October 2026 · for the growth review on Thursday 8 October

## What this pack covers

Tallyroot has two ways to chase unpaid invoices automatically. **Sequences** are the original reminder builder: a fixed list of emails, each sent a set number of days after the due date. **Flows** are the newer visual builder, with branches (paid in part, disputed, promised a date) and waits. Both are called "automations" in the product and in the event stream, and both can be drafted by hand, from a template, or by the assistant.

The review asked for one pack that puts the two builders side by side: how many accounts start, how many publish, how many get a first reminder out, who they are, and what happens after publishing. All tables are built from the same event stream (the event list is at the end). Unless a table says otherwise, the unit is the billing account and the window is 1 August to 30 September 2026.

Numbers are as exported. Nothing has been adjusted for seasonality, and August is usually a slow month for invoicing in our two biggest markets.

## Table 1. Headline numbers (1 Aug – 30 Sep 2026)

| Measure | Value |
|---|---|
| Active accounts in the period | 10,620 |
| Accounts that opened either builder | 7,310 |
| Sequences: first-run rate | 12.0% |
| Flows: adoption | 9.4% |
| Automations published, both builders (items) | 4,485 |
| Automations edited within 7 days of publishing (items) | 1,335 |

"Active" means the account created or sent at least one invoice in the period. The two rates are the ones each builder's team reports on its dashboard; the wording of each is in `context/funnel-definitions.md`.

## Table 2. Builder funnel (accounts, 1 Aug – 30 Sep 2026)

| Stage | Sequences | Flows |
|---|---|---|
| Started: opened the builder | 3,425 | 5,050 |
| Published at least one automation | 685 | 1,313 |
| First run: an automation sent at least one reminder | 411 | 998 |

An account is counted once per column, however many automations it has. 1,165 accounts opened both builders and appear in both columns. The builders are desktop only, so there is no mobile row.

## Table 3. Who publishes flows (accounts, 1 Aug – 30 Sep 2026)

| Segment | Active accounts | Share of active | Published a flow | Share of flow publishers |
|---|---|---|---|---|
| Freelancers and sole traders | 5,310 | 50% | 420 | 32% |
| Small businesses (2–50 staff) | 3,823 | 36% | 407 | 31% |
| Accounting and bookkeeping firms | 1,487 | 14% | 486 | 37% |
| Total | 10,620 | 100% | 1,313 | 100% |

Segment comes from the billing profile the account owner fills in at sign-up. About one account in twenty leaves it blank; those are placed by plan (Solo plan to freelancers, Practice plan to firms, everything else to small businesses). The same split for sequences was not asked for.

## Table 4. Automations published per month, by builder (items)

| Month (2026) | Sequences | Flows | Total |
|---|---|---|---|
| April | 1,180 | – | 1,180 |
| May | 1,150 | – | 1,150 |
| June | 1,090 | 310 | 1,400 |
| July | 980 | 640 | 1,620 |
| August | 720 | 1,420 | 2,140 |
| September | 655 | 1,690 | 2,345 |

This table counts items, not accounts: an account that publishes three flows in a month adds three. Only the first publish of an item is counted; publishing it again after an edit does not add to the month.

## Table 5. Automations edited within 7 days of publishing (items)

| Month of publishing (2026) | Edited within 7 days |
|---|---|
| April | 330 |
| May | 322 |
| June | 399 |
| July | 470 |
| August | 631 |
| September | 704 |

Both builders together. An item edited several times counts once. A split by builder, or by how the item was created, is not in this export; `context/creation-by-source.md` has the monthly mix by creation source from the product team's dashboard.

## Table 6. Deactivated within 30 days of publishing (items published in August 2026)

| | Sequences | Flows |
|---|---|---|
| Published in August | 720 | 1,420 |
| Deactivated within 30 days | 274 | 0 |
| Share deactivated | 38.1% | 0.0% |

An item counts as deactivated if at least one deactivation event was received for it within 30 days of its first publish. September items are left out because their 30 days had not passed at export.

## How the numbers were built

- **Source.** The product event stream, as loaded into the warehouse each night. No sampling. Events arriving more than 48 hours late are dropped, which in a normal month is under 0.2% of rows.
- **Accounts.** A billing account, not a login. Accounts merged by support are counted under the surviving account for the whole period.
- **Bots and tests.** Accounts flagged as internal, test or fraud are removed before any counting.
- **Time.** Months and days are in the account's own time zone, so an item published at 23:50 on 31 August in Lisbon is an August item.
- **Items and accounts.** Tables 1 (first four rows), 2 and 3 count accounts. Table 1 (last two rows) and Tables 4, 5 and 6 count items. Do not divide one by the other without saying so.
- **Rounding.** Shares are rounded to the nearest whole percent in Table 3 and to one decimal elsewhere.

## Events used

| Measure | Event |
|---|---|
| Started | `automation_builder_opened` |
| Published | `automation_published` (first version of an item) |
| First run | `automation_first_run` |
| Edited | `automation_edited` |
| Deactivated | `automation_deactivated` |

Every event carries `type` (`sequence` or `flow`) and the account. The events are sent from the product code under `product/src/`; the names are listed in `product/src/telemetry/events.ts`.

## Not in this pack

- Money collected, days-to-pay or any other outcome for the account's own customers. The collections dashboard is being rebuilt and its numbers are not trusted this quarter.
- Anything after 30 days.
- Sign-up source, plan price or country.
- Email deliverability of the reminders themselves.

Questions about the pack: `clarifications.md` has the ones already asked and answered.
EOF

cat > clarifications.md <<'EOF'
# Clarifications on the data pack

Questions sent to Analytics on 6–7 October and the answers received. Newest last.

**1. Are staff and test accounts in these numbers?**
No. Internal, test and fraud-flagged accounts are removed from every table before counting, for every month shown.

**2. Is an "account" a user?**
No, a billing account. A firm with eight logins is one account.

**3. Can one account be in both columns of Table 2?**
Yes. 1,165 accounts opened both builders in the period. They are counted in each column.

**4. Do Tables 4 and 5 use the same items?**
Yes. Table 5 is the subset of Table 4's items that were edited within 7 days of first publish, both builders together.

**5. Can we get Table 5 split by builder or by creation source?**
Not this week. The edit event does not carry the creation source, so it needs a join that has not been built. The product team's dashboard has the monthly mix by source and the overall edit rate; a copy is in `context/creation-by-source.md`.

**6. Is the window the same for the two rates in Table 1?**
Yes, both are for 1 August to 30 September.

**7. Why is there no 30-day number for September?**
The 30 days had not passed when the pack was exported.

**8. Where does "deactivated" come from?**
From the `automation_deactivated` event, as sent by the product. Analytics does not derive it.

**9. Is the monthly table (Table 4) from the same stream as the rest?**
Yes, same stream, same exclusions. It simply goes back further.
EOF

# ---------------------------------------------------------------- context
cat > context/company.md <<'EOF'
# Tallyroot in one page

Tallyroot is invoicing software for people who send their own invoices: freelancers, small businesses, and the accounting and bookkeeping firms that run invoicing for their clients. About 10,600 accounts were active in the last two months. Most revenue comes from three plans.

| Plan | Who buys it | Price per month |
|---|---|---|
| Solo | Freelancers and sole traders | 12 |
| Team | Small businesses, 2–50 staff | 39 |
| Practice | Accounting and bookkeeping firms, per firm | 149 |

## What the product does

Create an invoice, send it, see whether it was opened, record the payment. Around that core: estimates, recurring invoices, a customer list, tax rates, exports to accounting packages, bank feeds on Team and Practice.

Getting paid on time is the reason people stay. An account that has at least one working reminder automation renews at a clearly higher rate than one that chases by hand, which is why reminder automations are the growth team's focus for the second half of 2026.

## Reminder automations

- **Sequences** (since 2023). A list of up to six emails, each a fixed number of days after the due date. Simple, and the engine behind it is old. Three engineers maintain it, two of them part time.
- **Flows** (2026). A visual builder: branches on partial payment, dispute or a promised date, waits, a stop when the invoice is paid. Five engineers.
- **The assistant** (2026). The account owner describes the reminder they want in a sentence and gets a draft to review. It can draft either kind of automation.

Sequences will be retired at some point. No date is set. Existing sequences can be converted to flows from the sequence menu.

## Teams

- Growth (product manager, analyst, designer): owns activation of reminder automations.
- Flows team: the new builder and its runner.
- Core invoicing: everything else, including the sequence engine.
- Analytics: one analyst shared with Finance.

## Second-half goal

Raise the share of active accounts with a working reminder automation. "Working" means it has sent at least one reminder. The growth review each month looks at where accounts fall out on the way there and decides what the next month's work is.
EOF

cat > context/personas.md <<'EOF'
# Personas

Three personas, from the 2025 interview round (31 interviews) and the billing profile.

## Mara, freelance illustrator (Freelancers and sole traders)

Sends six to ten invoices a month to a handful of clients she knows by name. Late payment is personal and awkward: she does not want software to sound like a debt collector. She opens Tallyroot twice a week, mostly on her laptop in the evening.

- Wants: a polite nudge that goes out without her having to think about it, and to stop it the moment a client replies.
- Fears: an automatic email reaching a client who has already paid by bank transfer.
- With reminders: sets up one, rarely changes it. Reads every word before publishing.

## Tobias, office manager at a 14-person joinery (Small businesses)

Sends 60 to 90 invoices a month, many to trade customers on 30-day terms. He does invoicing between everything else. He knows who always pays late and wants different treatment for them.

- Wants: firmer wording for repeat late payers, a pause when someone promises a date on the phone.
- Fears: losing track of which customers are in which reminder.
- With reminders: starts from a template, edits wording a few times in the first week as replies come in.

## Priyanka, bookkeeper at a six-person firm (Accounting and bookkeeping firms)

Runs invoicing for about 40 client businesses from one Practice account. Each client has its own tone and terms. She is the heaviest user by far: in the product most of the working day.

- Wants: build once, reuse across clients, change one client's version without touching the rest. Branches matter to her because clients' customers pay in parts.
- Fears: a change meant for one client going out under another client's name.
- With reminders: builds many, tunes them often, converts old ones when something better is available.

## Not a persona

Enterprise finance teams with an accounts-receivable system of their own. They ask for approval chains and ledger integrations that the product will not build.
EOF

cat > context/funnel-definitions.md <<'EOF'
# Funnel and metric definitions: reminder automations

Kept by the growth team. Last edited 22 September 2026.

## Stages

An account moves through three stages for each builder. The stages are the same for sequences and flows.

1. **Started.** The account opened the builder at least once in the period (`automation_builder_opened`). Opening the list of automations does not count; the builder itself has to load.
2. **Published.** The account published at least one automation in the period (`automation_published`, first version).
3. **First run.** At least one of the account's automations sent a reminder for the first time in the period (`automation_first_run`). A reminder is only sent when an invoice goes overdue, so an account whose customers all pay on time can publish and never reach this stage.

A stage-to-stage rate divides a stage by the stage before it. An end-to-end rate divides first run by started.

## Named metrics on the dashboards

These names appear on dashboards and in packs. They were defined at different times by different teams.

- **Sequences: first-run rate.** Accounts that reached first run with a sequence, divided by accounts that started (opened the sequence builder) in the period. On the core invoicing dashboard since 2024.
- **Flows: adoption.** Accounts that reached first run with a flow, divided by active accounts in the period. Chosen by the flows team for the launch dashboard so it could be read against the second-half goal.
- **Working automation share.** Accounts with any automation that has sent a reminder, divided by active accounts. This is the second-half goal metric. It is not split by builder.
- **Edit rate.** Items edited within 7 days of first publish, divided by items published, by month of publishing. Both builders together.
- **Deactivated within 30 days.** Items with at least one `automation_deactivated` event within 30 days of first publish, divided by items published.

## Other terms

- **Active account.** Created or sent at least one invoice in the period.
- **Item.** One automation (one sequence or one flow). An account can have many.
- **Creation source.** How the item's first draft was made: blank, template, or assistant.
- **Period.** Calendar months, in the account's time zone.

## Known limits

- The builder cannot be opened on mobile, so there is nothing to count there.
- Accounts whose customers always pay on time cannot reach first run. In the 2025 interviews this was rare outside the freelancer segment.
- Conversions of a sequence into a flow create a new flow item and leave the sequence as it was until the owner turns it off.
EOF

cat > context/creation-by-source.md <<'EOF'
# Creation source and edit rate by month

Copied from the product team's dashboard on 5 October 2026. Items are automations of either kind, by month of first publish. Creation source is how the first draft was made.

| Month (2026) | Blank | Template | Assistant | Edit rate (edited within 7 days) |
|---|---|---|---|---|
| April | 58% | 35% | 7% | 28.0% |
| May | 57% | 34% | 9% | 28.0% |
| June | 54% | 32% | 14% | 28.5% |
| July | 51% | 30% | 19% | 29.0% |
| August | 46% | 28% | 26% | 29.5% |
| September | 42% | 27% | 31% | 30.0% |

Notes from the dashboard owner:

- The assistant entry point moved from the builder's side panel to the first screen of the builder in the summer, which is most of the rise in its share.
- Edit rate is not available by creation source. The edit event does not carry it.
- The dashboard does not split by builder.
EOF

cat > context/growth-loop.md <<'EOF'
# The loop we are trying to strengthen

Written for the second-half planning session. Short on purpose.

1. An account sends invoices through Tallyroot.
2. Some invoices go overdue.
3. A reminder automation chases them, in the account's own words, without the owner doing anything.
4. The account gets paid sooner and sees it in the "paid after a reminder" tile.
5. The owner trusts the automation, leaves it on, and sends more of their invoicing through Tallyroot.
6. Every invoice and every reminder carries a small "Sent with Tallyroot" line. People who receive them are, quite often, people who send invoices themselves.

Steps 3 to 5 are where the loop is weak. In the 2025 interviews, owners who had chased by hand for years did not believe a reminder would sound like them, and several had been burnt by a tool that kept emailing a customer who had already paid.

What we think helps, in order of how sure we are:

- Getting a first reminder out quickly, so the owner sees step 4 at least once.
- Letting the owner stop or change a reminder the moment a customer replies.
- Wording that starts from the owner's own past emails (the assistant does this).

What we do not know: whether accounts that publish and then edit a lot are unhappy with the draft, or simply tuning something they care about. Both were said in interviews.

The linked driver tree for the second half sits in the planning workspace, not in this folder.
EOF

cat > context/review-agenda.md <<'EOF'
# Growth review, Thursday 8 October 2026

45 minutes. Pack: `data-pack.md`. Pre-read from the product manager to follow.

## To decide

1. **Where next month's growth work goes.** One of: the builder before publishing, the wait between publishing and the first reminder, or the entry points into the builder.
2. **Sequences.** Whether the two part-time engineers on the sequence engine move to the flows team in November, and whether we start telling customers that sequences will be retired.
3. **The assistant.** Whether to put it in onboarding for new accounts in Q4 or hold until its drafts are better.

## Who

Product manager (growth), head of product, flows team lead, core invoicing lead, analyst.

## Ground rules from last month

- A number on a slide comes with what it was divided by.
- If two numbers are compared, they are over the same accounts and the same dates.
- One recommendation per decision, with what would change it.
EOF

# ---------------------------------------------------------------- changelog (about 1,500 lines, newest first)
awk 'BEGIN {
  na = split("Invoices|Estimates|Customers|Payments|Tax rates|Exports|Mobile app|API|Settings|Reports|Sequences|Recurring invoices|Templates|Bank feeds|Notifications", area, "|");
  nadd = split("bulk actions on the list view|a keyboard shortcut for the most used action|CSV import with column mapping|saved filters|a default view per user|entries in the audit trail|a duplicate action|archive and restore|inline notes|search by reference number|an empty state with a sample record|a webhook on create and update|a print layout|a column chooser", add, "|");
  nchg = split("the list loads 50 rows at a time|rarely used options moved under More|clearer wording on the confirmation dialog|date pickers follow the account locale|totals are shown in the header while scrolling|the side panel remembers its width|long names wrap instead of being cut|the default sort is newest first|permission checks run before the form opens|exports run in the background and send an email when ready|error messages name the field that is wrong", chg, "|");
  nfix = split("rounding on totals with three tax lines|duplicate rows after a retry on a slow connection|a time zone shift on records created near midnight|pagination skipped a row after a delete|the search box lost focus after each key|a blank screen when the session expired mid-edit|attachments over 10 MB failed without a message|the unsaved-changes warning showed after a save|sorting by amount ignored the currency|a stale count on the tab after bulk archive|links in emails opened the wrong account for users with two|decimal commas were rejected in some locales|the back button returned to the first page of the list", fix, "|");
  split("January|February|March|April|May|June|July|August|September|October|November|December", mname, "|");
  print "# Changelog";
  print "";
  print "All notable changes to Tallyroot. Newest first. Dates are release dates to all accounts.";
  print "";
  for (m = 21; m >= 0; m--) {
    year = 2025 + int(m / 12); mon = (m % 12) + 1;
    kmax = (m == 21) ? 1 : 6;
    for (k = kmax; k >= 0; k--) {
      day = 1 + 4 * k; rel = m * 7 + k + 1;
      printf "## [3.%d.0] - %d-%02d-%02d\n\n", rel, year, mon, day;
      print "### Added";
      if (m == 19 && k == 1) {
        print "- Flows: a new visual builder for payment reminders, with branches (paid in part, disputed, promised a date), waits and a stop when the invoice is paid. Available on all plans from today.";
        print "- Flows: existing sequences can be converted from the sequence menu. Sequences keep working as before.";
        print "- Assistant: can draft a flow as well as a sequence.";
      } else if (m == 14 && k == 4) {
        print "- Assistant: describe the reminder you want in a sentence and get a draft sequence to review before publishing. In the side panel of the sequence builder.";
      } else if (m == 20 && k == 2) {
        print "- Flows: a \"wait until the next working day\" step.";
      } else if (m == 16 && k == 3) {
        print "- Assistant: suggests a subject line for each step of a draft.";
      } else if (m == 18 && k == 2) {
        print "- Assistant: now on the first screen of the builder instead of the side panel.";
      }
      printf "- %s: %s.\n", area[(rel * 7) % na + 1], add[(rel * 5) % nadd + 1];
      print "";
      print "### Changed";
      printf "- %s: %s.\n", area[(rel * 4 + 2) % na + 1], chg[(rel * 3) % nchg + 1];
      if (rel % 2 == 0) printf "- %s: %s.\n", area[(rel * 11 + 5) % na + 1], chg[(rel * 7 + 4) % nchg + 1];
      print "";
      print "### Fixed";
      if (m == 19 && k == 4) print "- Flows: a branch on partial payment took the wrong path when the invoice had a credit note.";
      if (m == 20 && k == 5) print "- Flows: a wait step counted weekends twice for accounts with a Sunday week start.";
      printf "- %s: %s.\n", area[(rel * 2 + 1) % na + 1], fix[(rel * 5 + 1) % nfix + 1];
      printf "- %s: %s.\n", area[(rel * 13 + 6) % na + 1], fix[(rel * 3 + 7) % nfix + 1];
      print "";
    }
  }
}' > product/CHANGELOG.md

# ---------------------------------------------------------------- product code
cat > product/README.md <<'EOF'
# tallyroot-app

The Tallyroot web application and API. TypeScript throughout.

- `src/<area>/` one folder per product area (invoices, customers, payments, ...).
- `src/automations/` reminder automations: `sequences/` (the original engine), `flows/` (the visual builder and its runner), `assistant/`.
- `src/telemetry/` product events sent to the analytics pipeline.
- `src/lib/` shared helpers.

Release notes are in `CHANGELOG.md`.
EOF

cat > product/package.json <<'EOF'
{
  "name": "tallyroot-app",
  "private": true,
  "version": "3.149.0",
  "scripts": { "build": "tsc -p .", "test": "vitest run" },
  "dependencies": { "zod": "^3.23.0" },
  "devDependencies": { "typescript": "^5.5.0", "vitest": "^2.0.0" }
}
EOF

cat > product/src/telemetry/events.ts <<'EOF'
// Event names sent to the analytics pipeline. Dashboards key on these strings: do not rename.
export const EVENTS = {
  INVOICE_CREATED: 'invoice_created',
  INVOICE_SENT: 'invoice_sent',
  INVOICE_VIEWED: 'invoice_viewed',
  ESTIMATE_SENT: 'estimate_sent',
  PAYMENT_RECORDED: 'payment_recorded',
  CUSTOMER_CREATED: 'customer_created',
  EXPORT_STARTED: 'export_started',
  REPORT_OPENED: 'report_opened',

  AUTOMATION_BUILDER_OPENED: 'automation_builder_opened',
  AUTOMATION_PUBLISHED: 'automation_published',
  AUTOMATION_FIRST_RUN: 'automation_first_run',
  AUTOMATION_EDITED: 'automation_edited',
  AUTOMATION_DEACTIVATED: 'automation_deactivated',

  ASSISTANT_DRAFT_CREATED: 'assistant_draft_created',
} as const;

export type EventName = (typeof EVENTS)[keyof typeof EVENTS];
EOF

cat > product/src/telemetry/track.ts <<'EOF'
import type { EventName } from './events';
import { queue } from '../lib/queue';

export interface EventProps {
  accountId: string;
  [key: string]: string | number | boolean | undefined;
}

// Fire and forget. The pipeline batches and retries; callers never await this.
export function track(name: EventName, props: EventProps): void {
  queue.push('analytics', { name, props, at: Date.now() });
}
EOF

cat > product/src/telemetry/automationEvents.ts <<'EOF'
import { track } from './track';
import { EVENTS } from './events';

export type AutomationType = 'sequence' | 'flow';
export type CreationSource = 'blank' | 'template' | 'assistant';

interface Base {
  accountId: string;
  automationId: string;
  type: AutomationType;
}

export function builderOpened(p: { accountId: string; type: AutomationType }): void {
  track(EVENTS.AUTOMATION_BUILDER_OPENED, p);
}

export function published(p: Base & { source: CreationSource; version: number }): void {
  track(EVENTS.AUTOMATION_PUBLISHED, p);
}

export function firstRun(p: Base): void {
  track(EVENTS.AUTOMATION_FIRST_RUN, p);
}

export function edited(p: Base & { daysSincePublish: number }): void {
  track(EVENTS.AUTOMATION_EDITED, p);
}

export function deactivated(p: Base): void {
  track(EVENTS.AUTOMATION_DEACTIVATED, p);
}
EOF

cat > product/src/automations/types.ts <<'EOF'
import type { CreationSource } from '../telemetry/automationEvents';

export interface SequenceStep {
  daysAfterDue: number;
  subject: string;
  body: string;
}

export interface Sequence {
  id: string;
  accountId: string;
  name: string;
  status: 'draft' | 'published' | 'off';
  version: number;
  source: CreationSource;
  steps: SequenceStep[];
  publishedAt?: number;
  firstRunAt?: number;
}

export type FlowNode =
  | { kind: 'send'; subject: string; body: string }
  | { kind: 'wait'; days: number; workingDaysOnly?: boolean }
  | { kind: 'branch'; on: 'part_paid' | 'disputed' | 'promised_date'; then: FlowNode[]; otherwise: FlowNode[] };

export interface Flow {
  id: string;
  accountId: string;
  name: string;
  status: 'draft' | 'live' | 'paused' | 'archived';
  version: number;
  source: CreationSource;
  nodes: FlowNode[];
  publishedAt?: number;
  pausedAt?: number;
  archivedAt?: number;
  firstRunAt?: number;
}
EOF

cat > product/src/automations/sequences/createSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { newId } from '../../lib/ids';
import { builderOpened } from '../../telemetry/automationEvents';
import type { CreationSource } from '../../telemetry/automationEvents';
import type { Sequence, SequenceStep } from '../types';

export function openSequenceBuilder(accountId: string): void {
  builderOpened({ accountId, type: 'sequence' });
}

export async function createSequence(
  accountId: string,
  name: string,
  steps: SequenceStep[],
  source: CreationSource,
): Promise<Sequence> {
  const seq: Sequence = { id: newId('seq'), accountId, name, status: 'draft', version: 0, source, steps };
  await store.sequences.insert(seq);
  return seq;
}
EOF

cat > product/src/automations/sequences/publishSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { engine } from './engine';
import { deactivated, published } from '../../telemetry/automationEvents';
import type { Sequence } from '../types';

function assertPublishable(seq: Sequence): void {
  if (seq.steps.length === 0) throw new Error('A sequence needs at least one step');
  if (seq.steps.length > 6) throw new Error('A sequence can have at most six steps');
}

export async function publishSequence(accountId: string, sequenceId: string): Promise<Sequence> {
  const seq = await store.sequences.get(accountId, sequenceId);
  assertPublishable(seq);

  if (seq.status === 'published') {
    // The engine keeps a compiled copy per sequence and cannot swap steps in place.
    await engine.unschedule(seq.id);
    deactivated({ accountId, automationId: seq.id, type: 'sequence' });
  }

  const next = await store.sequences.update(accountId, seq.id, {
    status: 'published',
    version: seq.version + 1,
    publishedAt: seq.publishedAt ?? Date.now(),
  });
  await engine.schedule(next);
  published({ accountId, automationId: next.id, type: 'sequence', source: next.source, version: next.version });
  return next;
}
EOF

cat > product/src/automations/sequences/editSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { daysBetween } from '../../lib/dates';
import { edited } from '../../telemetry/automationEvents';
import { publishSequence } from './publishSequence';
import type { Sequence, SequenceStep } from '../types';

export async function editSequence(accountId: string, sequenceId: string, steps: SequenceStep[]): Promise<Sequence> {
  const seq = await store.sequences.get(accountId, sequenceId);
  await store.sequences.update(accountId, seq.id, { steps });

  if (seq.status !== 'published') return store.sequences.get(accountId, seq.id);

  edited({
    accountId,
    automationId: seq.id,
    type: 'sequence',
    daysSincePublish: daysBetween(seq.publishedAt ?? Date.now(), Date.now()),
  });
  // Saved edits go live straight away.
  return publishSequence(accountId, seq.id);
}
EOF

cat > product/src/automations/sequences/deactivateSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { engine } from './engine';
import { deactivated } from '../../telemetry/automationEvents';
import type { Sequence } from '../types';

// The owner switches the sequence off from the list or the builder.
export async function deactivateSequence(accountId: string, sequenceId: string): Promise<Sequence> {
  const seq = await store.sequences.get(accountId, sequenceId);
  if (seq.status !== 'published') return seq;
  await engine.unschedule(seq.id);
  deactivated({ accountId, automationId: seq.id, type: 'sequence' });
  return store.sequences.update(accountId, seq.id, { status: 'off' });
}
EOF

cat > product/src/automations/sequences/runSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { mailer } from '../../lib/mailer';
import { firstRun } from '../../telemetry/automationEvents';
import type { Sequence } from '../types';

export async function runSequenceStep(seq: Sequence, invoiceId: string, stepIndex: number): Promise<void> {
  const step = seq.steps[stepIndex];
  if (!step) return;
  await mailer.sendReminder(seq.accountId, invoiceId, step.subject, step.body);
  if (!seq.firstRunAt) {
    await store.sequences.update(seq.accountId, seq.id, { firstRunAt: Date.now() });
    firstRun({ accountId: seq.accountId, automationId: seq.id, type: 'sequence' });
  }
}
EOF

cat > product/src/automations/sequences/engine.ts <<'EOF'
import { queue } from '../../lib/queue';
import type { Sequence } from '../types';

// The original reminder engine. One compiled schedule per published sequence.
export const engine = {
  async schedule(seq: Sequence): Promise<void> {
    queue.push('sequence-engine', { op: 'schedule', id: seq.id, steps: seq.steps.map((s) => s.daysAfterDue) });
  },
  async unschedule(sequenceId: string): Promise<void> {
    queue.push('sequence-engine', { op: 'unschedule', id: sequenceId });
  },
};
EOF

cat > product/src/automations/flows/createFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { newId } from '../../lib/ids';
import { builderOpened } from '../../telemetry/automationEvents';
import type { CreationSource } from '../../telemetry/automationEvents';
import type { Flow, FlowNode } from '../types';

export function openFlowBuilder(accountId: string): void {
  builderOpened({ accountId, type: 'flow' });
}

export async function createFlow(
  accountId: string,
  name: string,
  nodes: FlowNode[],
  source: CreationSource,
): Promise<Flow> {
  const flow: Flow = { id: newId('flow'), accountId, name, status: 'draft', version: 0, source, nodes };
  await store.flows.insert(flow);
  return flow;
}
EOF

cat > product/src/automations/flows/publishFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { runner } from './runner';
import { published } from '../../telemetry/automationEvents';
import type { Flow } from '../types';

function assertPublishable(flow: Flow): void {
  if (!flow.nodes.some((n) => n.kind === 'send')) throw new Error('A flow needs at least one send step');
}

export async function publishFlow(accountId: string, flowId: string): Promise<Flow> {
  const flow = await store.flows.get(accountId, flowId);
  assertPublishable(flow);

  const next = await store.flows.update(accountId, flow.id, {
    status: 'live',
    version: flow.version + 1,
    publishedAt: flow.publishedAt ?? Date.now(),
  });
  // The runner swaps versions in place; invoices already in the flow carry on from their current step.
  await runner.load(next);
  published({ accountId, automationId: next.id, type: 'flow', source: next.source, version: next.version });
  return next;
}
EOF

cat > product/src/automations/flows/editFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { daysBetween } from '../../lib/dates';
import { edited } from '../../telemetry/automationEvents';
import { publishFlow } from './publishFlow';
import type { Flow, FlowNode } from '../types';

export async function editFlow(accountId: string, flowId: string, nodes: FlowNode[]): Promise<Flow> {
  const flow = await store.flows.get(accountId, flowId);
  await store.flows.update(accountId, flow.id, { nodes });

  if (flow.status !== 'live') return store.flows.get(accountId, flow.id);

  edited({
    accountId,
    automationId: flow.id,
    type: 'flow',
    daysSincePublish: daysBetween(flow.publishedAt ?? Date.now(), Date.now()),
  });
  return publishFlow(accountId, flow.id);
}
EOF

cat > product/src/automations/flows/pauseFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { runner } from './runner';
import type { Flow } from '../types';

// The owner pauses a live flow. Invoices already in it stop where they are.
export async function pauseFlow(accountId: string, flowId: string): Promise<Flow> {
  const flow = await store.flows.get(accountId, flowId);
  if (flow.status !== 'live') return flow;
  await runner.unload(flow.id);
  return store.flows.update(accountId, flow.id, { status: 'paused', pausedAt: Date.now() });
}

export async function resumeFlow(accountId: string, flowId: string): Promise<Flow> {
  const flow = await store.flows.get(accountId, flowId);
  if (flow.status !== 'paused') return flow;
  const next = await store.flows.update(accountId, flow.id, { status: 'live', pausedAt: undefined });
  await runner.load(next);
  return next;
}
EOF

cat > product/src/automations/flows/archiveFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { runner } from './runner';
import type { Flow } from '../types';

// Archiving removes the flow from the list. It can be restored for 90 days.
export async function archiveFlow(accountId: string, flowId: string): Promise<Flow> {
  const flow = await store.flows.get(accountId, flowId);
  if (flow.status === 'archived') return flow;
  if (flow.status === 'live') await runner.unload(flow.id);
  return store.flows.update(accountId, flow.id, { status: 'archived', archivedAt: Date.now() });
}
EOF

cat > product/src/automations/flows/runFlow.ts <<'EOF'
import { store } from '../../lib/store';
import { mailer } from '../../lib/mailer';
import { firstRun } from '../../telemetry/automationEvents';
import type { Flow, FlowNode } from '../types';

export async function runFlowNode(flow: Flow, invoiceId: string, node: FlowNode): Promise<void> {
  if (node.kind !== 'send') return;
  await mailer.sendReminder(flow.accountId, invoiceId, node.subject, node.body);
  if (!flow.firstRunAt) {
    await store.flows.update(flow.accountId, flow.id, { firstRunAt: Date.now() });
    firstRun({ accountId: flow.accountId, automationId: flow.id, type: 'flow' });
  }
}
EOF

cat > product/src/automations/flows/runner.ts <<'EOF'
import { queue } from '../../lib/queue';
import type { Flow } from '../types';

// The flow runner holds live flows in memory, keyed by flow id, and can replace one without stopping it.
export const runner = {
  async load(flow: Flow): Promise<void> {
    queue.push('flow-runner', { op: 'load', id: flow.id, version: flow.version });
  },
  async unload(flowId: string): Promise<void> {
    queue.push('flow-runner', { op: 'unload', id: flowId });
  },
};
EOF

cat > product/src/automations/flows/convertSequence.ts <<'EOF'
import { store } from '../../lib/store';
import { createFlow } from './createFlow';
import type { Flow, FlowNode } from '../types';

// "Convert to flow" in the sequence menu. The sequence is left as it is; the owner switches it off when ready.
export async function convertSequenceToFlow(accountId: string, sequenceId: string): Promise<Flow> {
  const seq = await store.sequences.get(accountId, sequenceId);
  const nodes: FlowNode[] = [];
  let previous = 0;
  for (const step of seq.steps) {
    if (step.daysAfterDue > previous) nodes.push({ kind: 'wait', days: step.daysAfterDue - previous });
    nodes.push({ kind: 'send', subject: step.subject, body: step.body });
    previous = step.daysAfterDue;
  }
  return createFlow(accountId, `${seq.name} (flow)`, nodes, seq.source);
}
EOF

cat > product/src/automations/assistant/draftFromPrompt.ts <<'EOF'
import { track } from '../../telemetry/track';
import { EVENTS } from '../../telemetry/events';
import { createSequence } from '../sequences/createSequence';
import { createFlow } from '../flows/createFlow';
import { pastReminderEmails } from './pastEmails';
import { completeDraft } from './model';

export async function draftFromPrompt(accountId: string, prompt: string, kind: 'sequence' | 'flow') {
  const examples = await pastReminderEmails(accountId, 5);
  const draft = await completeDraft({ prompt, examples, kind });
  track(EVENTS.ASSISTANT_DRAFT_CREATED, { accountId, kind });
  if (kind === 'sequence') return createSequence(accountId, draft.name, draft.steps, 'assistant');
  return createFlow(accountId, draft.name, draft.nodes, 'assistant');
}
EOF

cat > product/src/automations/assistant/pastEmails.ts <<'EOF'
import { store } from '../../lib/store';

// The owner's own most recent reminder emails, used so a draft sounds like them.
export async function pastReminderEmails(accountId: string, limit: number): Promise<string[]> {
  const rows = await store.sentMail.list(accountId, { kind: 'reminder', limit });
  return rows.map((r: { body: string }) => r.body);
}
EOF

cat > product/src/automations/assistant/model.ts <<'EOF'
import type { FlowNode, SequenceStep } from '../types';

export interface DraftRequest {
  prompt: string;
  examples: string[];
  kind: 'sequence' | 'flow';
}

export interface Draft {
  name: string;
  steps: SequenceStep[];
  nodes: FlowNode[];
}

export async function completeDraft(req: DraftRequest): Promise<Draft> {
  const res = await fetch(process.env.DRAFT_MODEL_URL as string, { method: 'POST', body: JSON.stringify(req) });
  return (await res.json()) as Draft;
}
EOF

# shared helpers
cat > product/src/lib/store.ts <<'EOF'
// Thin typed wrapper over the database. One table per property.
type Row = Record<string, unknown>;
function table(name: string) {
  return {
    async get(accountId: string, id: string): Promise<any> { return db.one(name, accountId, id); },
    async list(accountId: string, filter: Row = {}): Promise<any[]> { return db.many(name, accountId, filter); },
    async insert(row: Row): Promise<void> { await db.insert(name, row); },
    async update(accountId: string, id: string, patch: Row): Promise<any> { return db.update(name, accountId, id, patch); },
  };
}
declare const db: any;

export const store = {
  invoices: table('invoices'),
  estimates: table('estimates'),
  customers: table('customers'),
  payments: table('payments'),
  taxRates: table('tax_rates'),
  exportJobs: table('export_jobs'),
  reports: table('reports'),
  settings: table('settings'),
  sequences: table('sequences'),
  flows: table('flows'),
  sentMail: table('sent_mail'),
};
EOF

cat > product/src/lib/queue.ts <<'EOF'
export const queue = {
  push(topic: string, message: unknown): void {
    outbox.write(topic, JSON.stringify(message));
  },
};
declare const outbox: { write(topic: string, body: string): void };
EOF

cat > product/src/lib/ids.ts <<'EOF'
let counter = 0;
export function newId(prefix: string): string {
  counter += 1;
  return `${prefix}_${Date.now().toString(36)}${counter.toString(36)}`;
}
EOF

cat > product/src/lib/dates.ts <<'EOF'
const DAY = 24 * 60 * 60 * 1000;
export function daysBetween(from: number, to: number): number {
  return Math.floor((to - from) / DAY);
}
export function addDays(from: number, days: number): number {
  return from + days * DAY;
}
EOF

cat > product/src/lib/mailer.ts <<'EOF'
export const mailer = {
  async sendReminder(accountId: string, invoiceId: string, subject: string, body: string): Promise<void> {
    await smtp.send({ accountId, invoiceId, subject, body, kind: 'reminder' });
  },
  async sendInvoice(accountId: string, invoiceId: string): Promise<void> {
    await smtp.send({ accountId, invoiceId, kind: 'invoice' });
  },
};
declare const smtp: { send(message: Record<string, unknown>): Promise<void> };
EOF

cat > product/src/lib/money.ts <<'EOF'
export interface Money { amount: number; currency: string }
export function add(a: Money, b: Money): Money {
  if (a.currency !== b.currency) throw new Error('Currency mismatch');
  return { amount: a.amount + b.amount, currency: a.currency };
}
export function format(m: Money, locale: string): string {
  return new Intl.NumberFormat(locale, { style: 'currency', currency: m.currency }).format(m.amount / 100);
}
EOF

# generated product areas: create / list / update per area
gen_area() {
  local dir="$1" type="$2" tbl="$3" ev="$4"
  mkdir -p "product/src/$dir"
  cat > "product/src/$dir/create${type}.ts" <<EOF
import { store } from '../lib/store';
import { newId } from '../lib/ids';
import type { ${type} } from './types';
$( [ -n "$ev" ] && printf "import { track } from '../telemetry/track';\nimport { EVENTS } from '../telemetry/events';\n" )
export async function create${type}(accountId: string, input: Omit<${type}, 'id' | 'accountId' | 'createdAt'>): Promise<${type}> {
  const row: ${type} = { ...input, id: newId('${tbl}'), accountId, createdAt: Date.now() };
  await store.${tbl}.insert(row);
$( [ -n "$ev" ] && printf "  track(EVENTS.%s, { accountId });" "$ev" )
  return row;
}
EOF
  cat > "product/src/$dir/list${type}s.ts" <<EOF
import { store } from '../lib/store';
import type { ${type} } from './types';

export interface ${type}Filter { search?: string; archived?: boolean; page?: number }

export async function list${type}s(accountId: string, filter: ${type}Filter = {}): Promise<${type}[]> {
  const rows: ${type}[] = await store.${tbl}.list(accountId, { archived: filter.archived ?? false });
  const page = filter.page ?? 0;
  const found = filter.search ? rows.filter((r) => JSON.stringify(r).includes(filter.search as string)) : rows;
  return found.slice(page * 50, page * 50 + 50);
}
EOF
  cat > "product/src/$dir/update${type}.ts" <<EOF
import { store } from '../lib/store';
import type { ${type} } from './types';

export async function update${type}(accountId: string, id: string, patch: Partial<${type}>): Promise<${type}> {
  const current: ${type} = await store.${tbl}.get(accountId, id);
  if (current.archived) throw new Error('${type} is archived');
  return store.${tbl}.update(accountId, id, { ...patch, updatedAt: Date.now() });
}
EOF
  cat > "product/src/$dir/types.ts" <<EOF
export interface ${type} {
  id: string;
  accountId: string;
  name: string;
  archived?: boolean;
  createdAt: number;
  updatedAt?: number;
}
EOF
}

gen_area invoices Invoice invoices INVOICE_CREATED
gen_area estimates Estimate estimates ""
gen_area customers Customer customers CUSTOMER_CREATED
gen_area payments Payment payments PAYMENT_RECORDED
gen_area taxes TaxRate taxRates ""
gen_area exports ExportJob exportJobs EXPORT_STARTED
gen_area reports Report reports ""

cat > product/src/invoices/sendInvoice.ts <<'EOF'
import { store } from '../lib/store';
import { mailer } from '../lib/mailer';
import { track } from '../telemetry/track';
import { EVENTS } from '../telemetry/events';

export async function sendInvoice(accountId: string, invoiceId: string): Promise<void> {
  const invoice = await store.invoices.get(accountId, invoiceId);
  if (invoice.archived) throw new Error('Invoice is archived');
  await mailer.sendInvoice(accountId, invoiceId);
  await store.invoices.update(accountId, invoiceId, { sentAt: Date.now() });
  track(EVENTS.INVOICE_SENT, { accountId });
}
EOF
