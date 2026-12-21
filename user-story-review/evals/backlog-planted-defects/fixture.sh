#!/usr/bin/env bash
# Wrenchline: an invented job-scheduling product for appliance-repair companies. One milestone, twenty stories.
cat > backlog-invoice-on-site.md <<'MD'
# Wrenchline, Milestone 3: Invoice on site

Sprint planning: Thursday. Stories below are in rough build order, not priority order.

## Why this milestone

Wrenchline is job scheduling for appliance-repair companies with 2 to 10 technicians. Our customers get paid late
because their invoices go out late. In 9 of 12 customer interviews in October, the owner named late invoices as the
biggest cash-flow problem in the business.

## What happens today

A technician finishes a job, writes the parts and hours on a paper job slip, and hands the week's slips to the
office on Friday. The office admin (one part-time person in most companies) types each slip into Wrenchline on the
desktop and sends the invoice. Technicians do not open the invoice screens at all today: the phone app only shows
them their jobs for the day.

## Objective, and how we will know

Invoices go out on the day of the job.

- Median time from "job marked complete" to "invoice sent": 4.2 days today, under 1 day after.
- Share of invoices sent on the day of the job: 18% today, 60% after.

Both are measured from the jobs and invoices tables, for 5 pilot companies, over the first four weeks after release.

## Who

- **Technician.** On site with an Android phone, often in a basement or utility room with no signal. Wants to be done
  and on the way to the next job.
- **Office admin.** On the desktop, part-time. Checks what went out and corrects mistakes.
- **Owner.** Wants to know which finished jobs have not been invoiced yet.

## Constraints

- Android only in this milestone.
- It has to work with no signal.
- Prices come from the company's existing price list. Tax comes from the existing tax module.
- Fixed date: we demo this at the trade fair on 12 March.

## Stories

**US-01** As a technician finishing a job, I want to turn the completed job into an invoice on my phone, with the
customer and address already filled in, so that I can send it before I leave the site.

**US-02** As a technician, I want to add the parts I used by searching my company's price list, so that the invoice
has the right prices without me phoning the office.

**US-03** As a technician, I want the labour line filled in from the job's start and stop times, so that I don't work
out the hours by hand.

**US-04** As a user, I want a dashboard so that I can see insights and work more efficiently.

**US-05** As a technician, I want the customer to sign the invoice on my phone screen, so that there is no dispute
later about what was done.

**US-06** As a technician, I want to send the invoice to the customer's email from my phone before I leave, so that
the customer has it the same day.

**US-07** As a developer, I want to migrate the invoices table to the new schema with a line_items JSON column, so
that the code is easier to maintain.

**US-08** As a technician working in a basement with no signal, I want to finish and send the invoice anyway and have
it go out by itself when my phone is back online, so that I don't have to remember it later.

**US-09** Office admin sees every invoice sent from the field today in one list, with the ones that failed to send
at the top, and can resend from there.

**US-10** As an office admin, I want to correct an invoice a technician sent (wrong part, wrong hours) and send the
corrected version to the customer, so that a mistake doesn't need a phone call to the technician.

**US-11** As a technician, I want the invoice history screen to load in under one second, so that invoices go out on
the day of the job.

**US-12** As an owner, I want to see how many of this week's completed jobs have been invoiced and which ones have
not, so that I can chase the technicians who are behind.

**US-13** As a technician, I want to attach a photo of the finished repair to the invoice, so that the customer can
see what was done.

**US-14** As an owner, I want Wrenchline to sync with my accounting software (Ledgerly, Tallybook and Countwise),
in both directions, covering invoices, payments, customers, tax rates and credit notes, so that my books are always
up to date.

**US-15** As a technician, I want to record that the customer paid on the spot, in cash or by card, so that the
office doesn't chase an invoice that is already paid.

**US-16** As a technician, I want to apply a discount to an invoice, so that I can keep a customer happy when a job
overran.

**US-17** As an owner, I want a reminder email to go automatically to customers whose invoice is still unpaid after
7 days, so that I don't have to chase them by phone.

**US-18** As a technician, I want to start an invoice from one of my company's saved job templates (for example
"boiler service"), with the usual parts and labour already on it, so that a standard job takes me a few taps.

**US-19** As an office admin, I want invoices sent from phones to continue the same number sequence as invoices sent
from the desktop, so that our accountant sees no gaps and no duplicates.

**US-20** As a technician using this for the first time, I want the app to walk me through my first invoice once, so
that I don't need the office to train me.
MD
