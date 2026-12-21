#!/usr/bin/env bash
set -e
mkdir -p docs

cat > docs/payment-reminders.md <<'MD'
# Automatic payment reminders

Status: in build, ships in March. Owner: Dana Whitlock (product).

## Background

Ostrel is invoicing software for freelancers and small studios (1 to 15 people). A workspace sends invoices to its clients. Each invoice has a due date and a "Pay now" link.

Late payment is the top complaint in every customer survey we run. Today the only help we give is a **Send reminder** button on the invoice page, shipped in 2024. The owner clicks it and the client gets a nudge email. Most people forget to click it. The button stays after this launch.

## What ships

Reminders that go out on a schedule, with nobody clicking anything.

- **Turned on per workspace.** Settings → Reminders. The owner switches reminders on and picks a schedule. The default schedule is four steps: 3 days before the due date, on the due date, 7 days overdue, 14 days overdue.
- **Tone per step.** Friendly, neutral or firm.
- **Skip per invoice.** A toggle on the invoice: "Don't send reminders for this one." People use it for clients they would rather phone.
- **Stops by itself.** No more reminders once the invoice is paid or voided.
- **Pro only.** Starter workspaces can open Settings → Reminders, but they see an upgrade prompt instead of the switch.

A nightly job works out which reminders are due and sends them. Each reminder email carries the same Pay now link as the invoice.

## How an invoice becomes paid

There are two ways, and they look very different in our data.

1. The client pays through the Pay now link (card or bank debit, through our payment processor). The processor calls us back and the invoice flips to Paid within seconds.
2. The client pays outside Ostrel (bank transfer, cheque, cash). The owner marks the invoice paid by hand when they notice the money, often days later. About half of all invoices are closed this way.

## What data exists today

- **Product analytics.** Page views, plus two events: invoice created and invoice sent. Nothing about reminders, payments or settings.
- **Billing.** Subscriptions run through the payment processor. A nightly sync writes the `billing_subscriptions` table in the warehouse: workspace, current plan, MRR, and one row for every plan change with its date, the old plan and the new plan. Finance already builds the monthly revenue report from this table.
- **Email.** Our email provider can report delivery, bounces and opens, but we don't store any of it yet.
- **Support.** Tickets are tagged by topic in the helpdesk.
MD

cat > docs/stakeholder-questions.md <<'MD'
# Questions for the reminders launch

Collected at the kickoff on 12 January. I asked everyone the same two things: what do you want to know, and what will you do differently once you know it.

## Dana Whitlock, product manager for reminders

1. **Is the new feature getting invoices paid faster?**
   What I'd do: if there is no difference after a quarter, we stop adding to it and rethink the default schedule.
2. **What share of Pro workspaces switch reminders on in their first 30 days on Pro, and where do the rest stop?**
   What I'd do: decide whether reminders get their own step in onboarding.
3. **Which step of the schedule is most often the last one before the invoice gets paid?**
   What I'd do: change the default schedule.
4. **How often do people skip reminders for a single invoice?**
   What I'd do: if it is common, build per-client rules instead of the per-invoice toggle.

## Mirek Halvorsen, head of growth

5. **How many workspaces move from Starter to Pro each month, and how much MRR does that add?**
   What I'd do: it goes in the monthly board update, and it sets next quarter's growth target.
6. **Of the Starter workspaces that see the upgrade prompt on the reminders settings page, how many upgrade within 14 days?**
   What I'd do: keep the prompt as it is, or test a 14-day trial of reminders instead.
7. **How many reminder emails have we sent in total since launch?**
   What I'd do: nothing in particular. It would be a nice big number for the screen in the office and the all-hands slide.

## Ilse Brandt, support lead

8. **Why do some owners switch reminders off again after a week or two?**
   What I'd do: fix whatever is putting them off, and brief the support team on what to say.
9. **How often does a client get a reminder for an invoice they had already paid outside Ostrel?**
   What I'd do: these turn into angry tickets. If it is frequent, we add a "check before sending" option.
MD
