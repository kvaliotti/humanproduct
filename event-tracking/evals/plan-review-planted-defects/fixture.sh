#!/usr/bin/env bash
set -e
mkdir -p docs

cat > docs/tracking-plan.md <<'MD'
# Cairnly tracking plan

Cairnly is a shared support inbox for small online shops. Agents answer customer tickets that arrive by email, chat or the contact form. Analytics tool: Mixpanel. Last full edit: September 2026. 30 events.

## What we use the data for

1. **Activation.** Share of new workspaces that connect an inbox and send a first reply within 7 days of signing up.
2. **Team adoption.** Teammates invited per workspace, by role.
3. **Speed.** Time from ticket created to first reply and to resolution; reopen rate; by channel and by tag.
4. **Duplicates.** How many tickets get merged.
5. **Automation.** Share of tickets answered with a macro or an auto reply; SLA breaches per week.
6. **Satisfaction.** CSAT response rate and score.
7. **Revenue.** Upgrades, downgrades and cancellations by plan; whether the upgrade banner leads to upgrades.
8. **Views.** Which ticket views (open, pending, resolved, mine) agents work from.
9. **Reports.** Which reports get opened.

## Events

### Account and workspace

| Event | Fires when | Properties | Added |
|---|---|---|---|
| Signup Completed | Account creation succeeds (web app). | signup_method, utm_source | 2024-02 |
| Account Created | A new account is created successfully. Added for the iOS app; the web app has sent it too since 2025-06. | method, source | 2025-03 |
| Workspace Created | The owner finishes the workspace setup step. | workspace_id, team_size_bucket | 2024-02 |
| Teammate Invited | An invite email is sent to a teammate. | role, invite_method | 2024-02 |
| Inbox Connected | First successful sync after connecting an email inbox, chat widget or contact form. | channel | 2024-03 |

### Tickets

| Event | Fires when | Properties | Added |
|---|---|---|---|
| Ticket Created | A ticket is created from an incoming message (server). | ticket_id, channel, priority, customer_email | 2024-02 |
| Ticket Assigned | A ticket gets an assignee, set by an agent or by a routing rule. | ticket_id, assigned_by (agent / rule) | 2024-02 |
| Ticket Reply Sent | An agent sends a reply to the customer. | ticket_id, channel, is_first_reply, used_macro | 2024-02 |
| Ticket Resolved | An agent marks the ticket resolved, or a rule does. | ticket_id, resolved_by (agent / rule), time_to_resolve_seconds | 2024-02 |
| Ticket Closed | The system closes a ticket 7 days after it was resolved, if the customer has not written again. A closed ticket cannot be reopened; a new message starts a new ticket. | ticket_id | 2024-06 |
| Ticket Reopened | The customer replies to a resolved ticket that is not yet closed. | ticket_id, days_since_resolved | 2024-06 |
| ticket_merged | An agent merges two tickets into one. | ticket_id, merged_into_id | 2025-01 |
| tagAdded | A tag is added to a ticket. | ticketId, tag | 2025-04 |

### Automation

| Event | Fires when | Properties | Added |
|---|---|---|---|
| Macro Created | An agent saves a new macro. | macro_id | 2024-05 |
| Macro Used | An agent inserts a macro into a reply. | macro_id, ticket_id | 2024-05 |
| Auto Reply Sent | The system sends an automatic reply (out of hours, or from a rule). | ticket_id, rule_id | 2024-09 |
| sla_breached | The first-reply SLA timer runs out before any reply is sent (server). | ticket_id, sla_minutes | 2025-01 |

### Satisfaction

| Event | Fires when | Properties | Added |
|---|---|---|---|
| CSAT Survey Sent | The system emails the survey after a ticket is resolved. | ticket_id | 2024-09 |
| CSAT Response Received | The customer submits a rating. | ticket_id, rating (1 to 5), has_comment | 2024-09 |

### Billing

| Event | Fires when | Properties | Added |
|---|---|---|---|
| Plan Upgraded | The payment processor confirms a move to a higher plan (server). | from_plan, to_plan, seats | 2024-02 |
| Plan Downgraded | The payment processor confirms a move to a lower plan (server). | from_plan, to_plan, seats | 2024-02 |
| Subscription Cancelled | The subscription ends (server). | plan, cancel_reason | 2024-02 |
| upgradeBannerClicked | An agent clicks the upgrade banner in the app header. | plan | 2025-04 |

### Navigation and interface

| Event | Fires when | Properties | Added |
|---|---|---|---|
| Filter Open Clicked | An agent clicks the "Open" view button above the ticket list. | none | 2024-11 |
| Filter Pending Clicked | An agent clicks the "Pending" view button above the ticket list. | none | 2024-11 |
| Filter Resolved Clicked | An agent clicks the "Resolved" view button above the ticket list. | none | 2024-11 |
| Filter Mine Clicked | An agent clicks the "Mine" view button above the ticket list. | none | 2024-11 |
| Report Viewed | An agent opens a report. | report_type (volume / response_time / csat) | 2024-10 |
| Sidebar Collapsed | An agent collapses or expands the left sidebar. | is_collapsed | 2025-08 |
| Theme Changed | An agent switches between the light and dark theme. | theme | 2025-08 |
MD
