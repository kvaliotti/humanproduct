#!/usr/bin/env bash
cat > sales-notes.md <<'MD'
# Slatewood: sales notes for December

Slatewood is project planning boards for teams.

## Plans

- **Free:** up to 5 seats and 10 projects.
- **Team:** $12 per seat a month, up to 20 projects, no SSO.
- **Business:** $30 per seat a month, unlimited projects, SSO, audit log. Any account can buy Business by card in the app. Sales handles annual contracts, security reviews and rollouts to more teams.

## Capacity

One account executive, Mara. She has time to work five accounts properly this month.

## The ask from the head of sales

"Give Mara the five biggest logos on the list. Big companies, big contracts."

## What happened before

- In Q3, sales called the 15 largest accounts by headcount. 1 upgraded to Business.
- The 10 Business upgrades that sales closed in the last 12 months: 8 had 10 or more active users across 2 or more teams in the month before, and were at 18 or more of their 20 projects. Their headcount ranged from 40 to 3,000.
- 31 accounts with fewer than 15 employees upgraded to Business in the last 12 months. All 31 did it by card in the app. None spoke to sales.

## About the export

`accounts.csv` is last night's export of accounts on Free and Team with any activity in the last 90 days, plus one Business account for comparison. There is one row per workspace.

- `active_users_30d`: users who did something in the last 30 days.
- `teams_active`: teams inside that workspace with 3 or more active users.
- `active_users_change_4w`: change in weekly active users over the last four weeks.
- `pricing_page_views_30d`: views of the in-app plan comparison page.
- `security_or_sso_question_30d`: what the account asked support about, if anything.
- `signal_from`: the role of the person behind the pricing views or the question.
MD

cat > accounts.csv <<'CSV'
account_id,account,domain,employees,plan,paid_seats,active_users_30d,teams_active,active_users_change_4w,projects_used,project_limit,pricing_page_views_30d,security_or_sso_question_30d,signal_from,days_since_admin_login
1004,Halvorsen Group,halvorsen.example,9000,Team,30,2,0,-60%,3,20,0,,,71
1011,Quillon Media,quillonmedia.example,60,Team,10,6,1,0%,8,20,0,,,5
1017,Northgate Logistics,northgate-logistics.example,1100,Team,9,9,1,+10%,14,20,0,,,3
1023,Stannard Telecom,stannard.example,12000,Free,3,0,0,-100%,2,10,0,,,96
1029,Fennick Robotics,fennick.example,320,Team,22,21,3,+40%,20,20,4,asked whether SSO is available,IT admin,1
1034,Pipkin Studio,pipkin.example,7,Team,6,6,1,0%,20,20,6,,owner,1
1038,Ashby Foods,ashbyfoods.example,450,Team,8,5,1,-5%,6,20,0,,,9
1042,Brackwater Energy,brackwater.example,4200,Team,25,4,1,-35%,5,20,0,,,48
1047,Oyster Bay Health,oysterbayhealth.example,85,Team,16,16,2,+25%,20,20,2,sent a security questionnaire,operations director,1
1051,Meridian Mutual,meridianmutual.example,6500,Free,5,1,0,-50%,1,10,0,,,39
1056,Rookhope Capital,rookhope.example,55,Team,12,7,2,+5%,11,20,0,,,4
1060,Calder & Voss Architects,caldervoss.example,140,Team,18,17,3,+15%,18,20,5,,workspace admin,2
1065,Larchmont Schools,larchmont.example,700,Free,5,4,1,0%,9,10,1,,,6
1069,Ivel Pharma,ivelpharma.example,3100,Team,10,3,1,-20%,4,20,0,,,27
1073,North Gate Logistics Ltd,northgate-logistics.example,1100,Team,14,14,1,+30%,19,20,3,asked about the audit log,finance systems lead,2
1078,Dunmore Bikes,dunmorebikes.example,12,Team,8,8,1,0%,19,20,2,,owner,2
1082,Tamsin Freight,tamsinfreight.example,2400,Team,12,12,2,+50%,20,20,1,asked about the audit log,workspace admin,4
1086,Wexcombe Insurance,wexcombe.example,1800,Team,15,9,1,0%,9,20,0,,,7
1091,Verrin Labs,verrinlabs.example,200,Business,40,36,4,+10%,61,,0,,,1
CSV
