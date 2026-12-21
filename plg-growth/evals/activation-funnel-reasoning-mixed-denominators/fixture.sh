#!/usr/bin/env bash
# "Quillform", an invented form builder with classic forms and a newer "AI interviews" type.
# A growth PM's working folder before a review: brief, the analyst's answers, context notes,
# one data file with nine tables, and the product changelog (about 2,500 lines).
set -euo pipefail
mkdir -p context

cat > brief.md <<'MD'
# Growth review, Thursday 29 October: AI interviews and logic rules

From: Tomasz (head of growth)
To: you
Time on the agenda: 20 minutes, the first 10 are yours

## Why this is on the agenda

AI interviews went out in June and the team feels good about them. Sign-ups are up, the launch post
did well, and support hears nice things. What I have not seen is whether people who try them end up
collecting answers the way they do with classic forms. Before we plan Q1 I want one person to have
looked at the numbers properly. That is you.

Logic rules is the second topic. It is old, it is powerful, and almost nobody uses it. Somebody
proposed an onboarding push for it. I would like to know whether that is worth a sprint.

## What I want from you

1. Is activation on AI interviews a problem? If it is, where in the path is it?
2. If we could spend Q1 on one part of that path (getting people to create one, getting them to
   publish, getting them a first completed interview), which one?
3. Logic rules: is the feature worth pushing, and where do people stop?
4. What you are sure of, what you are guessing, and what you would check first.

Ten minutes means three or four points. I will push on anything that sounds more certain than the
data allows, and so will Wanjiru from product analytics, who knows these tables better than either
of us.

## What you have

- `funnels-and-data.md`: the tables Dario pulled on 20 October. Nine of them.
- `clarifications.md`: Dario's answers to the questions you sent him.
- `context/`: the persona notes and the product overview.
- `CHANGELOG.md`: the public changelog, exported in full. Useful when you need to know what shipped
  when.

There is no time for another data pull before Thursday. If you need a number that is not in the
tables, say so in the review and we will get it afterwards.
MD

cat > clarifications.md <<'MD'
# Questions to Dario (data), with his answers

Sent 21 October, answered 22 October.

**1. Are the two funnels (tables 1 and 2) on the same population?**
Both are new users only: accounts created between 1 July and 30 September. Existing users are not in
either. I built table 2 from the AI interviews dashboard and table 1 from the old activation
dashboard, so the layout differs a little, but both are new users.

**2. What counts as "activated"?**
Classic: the user's form received its first response within 14 days of sign-up. AI interviews: the
user's interview had its first completed interview within 14 days of sign-up. A completed interview
is one where the respondent reached the closing message.

**3. Is "published" the same event for both types?**
Yes, `form_published`. For an AI interview the product calls it "going live", the event is the same.

**4. How is "edited after publish" (table 4) counted?**
A form counts if it has at least one `form_edited` event in the seven days after `form_published`.
Same event name for both form types. I did not filter on anything else.

**5. Are staff and test accounts excluded?**
From the new-user tables, yes (1, 2, 6 and 9): those come from the cleaned accounts table. The
monthly tables (3, 4 and 5) are straight from the events table and include every workspace that
fired the event.

**6. Table 7 and 8 are workspaces, not users?**
Yes. Logic rules are set per form and forms belong to workspaces. Table 7 starts from workspaces
that had at least one published form on 1 July.

**7. Can you split the publish step further, for example who opened the dialog and closed it?**
Table 6 has "opened publish dialog". I can't get inside the dialog this week. There are no events
for the individual fields in it.

**8. Why do some cells say n/a?**
The window had not closed for everyone in the cohort when I pulled the data on 20 October.

**9. Can I get any of this by plan or by company size?**
Not before Thursday. The plan table is being migrated and I do not trust the join.
MD

cat > context/personas.md <<'MD'
# Who uses Quillform

Three personas from the 2025 research round (24 interviews). Used for planning, not for targeting.

## The operations organiser

Runs sign-ups, order forms and internal requests for a small company or a club. Builds a form in ten
minutes from a template, shares the link the same day and wants the answers in a spreadsheet. Rarely
opens settings. The largest group by far, and the reason classic forms exist.

- Decides alone. Has the company card or does not need one.
- Leaves when a form looks unprofessional or a notification fails.

## The researcher

A product manager, designer or founder who wants to understand customers. Used to book calls and
take notes; now wants to hear from fifty people instead of five. AI interviews were built for this
person. Cares about what respondents are told and how their answers are stored, and often has to
show the interview to someone else before it goes out: a manager, a legal contact, the customer
success lead who owns the list.

- Often not the workspace owner. Often on a workspace somebody else pays for.
- Tries the interview on themselves and a colleague before sending it to customers.
- Leaves when the summary reads as generic.

## The process builder

Works in operations or revenue operations at a company of fifty people or more. Builds intake forms
that route requests to different teams. Uses logic rules, integrations and the API. Few in number,
high in plan value. Knows what a rule engine is and expects it to behave like one.

- Tests a rule with a fake response before trusting it.
- Leaves when routing fails silently.
MD

cat > context/product-overview.md <<'MD'
# Product overview

Quillform is a form builder. Free for three live forms and 100 responses a month; paid plans start at
$19 a month per workspace.

## Classic forms

Questions on a page or one at a time. Built from blank, from a template, by duplicating a form or by
importing one. Publishing gives a link and an embed code. A response is one submitted form.

## AI interviews

A newer form type. The author describes what they want to learn and lists topics. Each respondent
gets a short chat: the interviewer asks, follows up on vague answers and closes when the topics are
covered. The author gets every transcript and a summary across them. Built from a prompt, from a
template or by converting a classic form. The author can run a test interview on themselves before
going live.

## Logic rules

Rules on a classic form: show or skip a question, jump to a section, route the response to an inbox,
based on earlier answers. A rule is added in the logic panel, saved, switched on, and then runs
whenever a response matches it.

## Units

- A **user** is one person with a login. A **workspace** holds forms and is what pays.
- A user can open either builder from the "New" button on the home screen. Nothing steers them to
  one or the other.
MD

cat > funnels-and-data.md <<'MD'
# Funnels and data for the growth review

Pulled by Dario on 20 October 2026 from the product warehouse.

Definitions used below:

- **New user**: an account created in the period shown.
- **Activated**: first response (classic) or first completed interview (AI interview) within 14 days
  of sign-up.
- **Edited after publish**: the form has at least one `form_edited` event in the seven days after it
  was published.
- **Switched off**: the form was unpublished or closed within 30 days of being published.

## Table 1. Classic forms funnel, new users (signed up 1 Jul to 30 Sep 2026)

| Step | Users | % of first row |
|---|---|---|
| Signed up | 42,000 | 100.0% |
| Created a classic form | 14,700 | 35.0% |
| Published | 7,560 | 18.0% |
| First response within 14 days (activated) | 4,620 | 11.0% |

## Table 2. AI interviews funnel, new users (signed up 1 Jul to 30 Sep 2026)

| Step | Users | % of first row |
|---|---|---|
| Opened the AI interview builder | 9,000 | 100.0% |
| Created an AI interview | 6,300 | 70.0% |
| Published (went live) | 1,150 | 12.8% |
| First completed interview within 14 days (activated) | 801 | 8.9% |

## Table 3. Forms created per month, by type and source (all users)

| Month | Classic: blank | Classic: template | Classic: duplicate | Classic: import | AI: from a prompt | AI: template | AI: converted from classic |
|---|---|---|---|---|---|---|---|
| Mar 2026 | 12,900 | 13,800 | 5,900 | 1,300 | 0 | 0 | 0 |
| Apr 2026 | 13,000 | 14,000 | 5,950 | 1,350 | 190 | 0 | 22 |
| May 2026 | 13,100 | 14,300 | 6,050 | 1,300 | 410 | 0 | 61 |
| Jun 2026 | 13,300 | 14,500 | 6,100 | 1,400 | 4,100 | 620 | 480 |
| Jul 2026 | 13,500 | 14,800 | 6,200 | 1,400 | 5,300 | 1,150 | 650 |
| Aug 2026 | 13,700 | 15,000 | 6,300 | 1,450 | 5,900 | 1,500 | 700 |
| Sep 2026 | 14,000 | 15,400 | 6,400 | 1,500 | 6,500 | 1,900 | 800 |

## Table 4. Edited after publish, by month of publishing (all users)

| Month | Classic published | Classic edited within 7 days | Classic % | AI published | AI edited within 7 days | AI % |
|---|---|---|---|---|---|---|
| Apr 2026 | 16,800 | 3,700 | 22.0% | 96 | 30 | 31.3% |
| May 2026 | 17,100 | 3,800 | 22.2% | 240 | 77 | 32.1% |
| Jun 2026 | 17,600 | 3,850 | 21.9% | 1,420 | 468 | 33.0% |
| Jul 2026 | 18,000 | 3,980 | 22.1% | 2,150 | 903 | 42.0% |
| Aug 2026 | 18,300 | 4,010 | 21.9% | 2,480 | 1,290 | 52.0% |
| Sep 2026 | 18,900 | 4,180 | 22.1% | 2,900 | 1,682 | 58.0% |

## Table 5. Switched off within 30 days of publishing, by month of publishing (all users)

| Month | Classic published | Classic switched off | Classic % | AI published | AI switched off | AI % |
|---|---|---|---|---|---|---|
| Apr 2026 | 16,800 | 1,180 | 7.0% | 96 | 9 | 9.4% |
| May 2026 | 17,100 | 1,200 | 7.0% | 240 | 24 | 10.0% |
| Jun 2026 | 17,600 | 1,250 | 7.1% | 1,420 | 270 | 19.0% |
| Jul 2026 | 18,000 | 1,260 | 7.0% | 2,150 | 430 | 20.0% |
| Aug 2026 | 18,300 | 1,300 | 7.1% | 2,480 | 508 | 20.5% |
| Sep 2026 | 18,900 | n/a | n/a | 2,900 | n/a | n/a |

## Table 6. How far a first draft gets, new users (signed up 1 Jul to 30 Sep 2026)

One row per user, for the first form of that type they created. The furthest step reached within 14
days of sign-up.

| Furthest step | Classic form | AI interview |
|---|---|---|
| Created the draft | 14,700 | 6,300 |
| Added three or more questions (classic) or topics (AI) | 12,200 | 5,480 |
| Previewed the form (classic) or ran a test interview (AI) | 9,900 | 4,910 |
| Opened the publish dialog | 8,100 | 4,650 |
| Published | 7,560 | 1,150 |

Each row includes everyone who got at least that far.

## Table 7. Logic rules adoption (workspaces with a published classic form on 1 Jul; activity 1 Jul to 30 Sep 2026)

| Step | Workspaces | % of first row |
|---|---|---|
| Had a published classic form | 20,000 | 100.0% |
| Opened the logic panel | 6,000 | 30.0% |
| Started setup (added a first rule) | 2,500 | 12.5% |
| Rule saved and switched on | 650 | 3.3% |
| First rule run (a response matched the rule) | 494 | 2.5% |

## Table 8. Retention after the first rule run (workspaces)

A workspace is "active" in a week if any of its forms received a response in that week. Weeks are
counted from the first rule run. The last row is the comparison group: workspaces that published
their first classic form in April to June and never switched on a rule, counted from that first
publish.

| Month of first rule run | Workspaces | Active in week 4 | Active in week 8 | Active in week 12 |
|---|---|---|---|---|
| Apr 2026 | 121 | 84% | 73% | 69% |
| May 2026 | 138 | 83% | 72% | 68% |
| Jun 2026 | 149 | 85% | 71% | 67% |
| Jul 2026 | 158 | 84% | 72% | n/a |
| Aug 2026 | 165 | 83% | n/a | n/a |
| Sep 2026 | 171 | n/a | n/a | n/a |
| No rule, first publish Apr to Jun 2026 | 9,400 | 58% | 41% | 33% |

## Table 9. New users per month and the builder they opened

A user can open both builders and is then counted in both columns.

| Month of sign-up | Signed up | Opened the classic builder | Opened the AI interview builder |
|---|---|---|---|
| Jul 2026 | 13,400 | 6,700 | 2,600 |
| Aug 2026 | 13,900 | 6,950 | 2,950 |
| Sep 2026 | 14,700 | 7,350 | 3,450 |
| Total | 42,000 | 21,000 | 9,000 |
MD

# ---------------------------------------------------------------- CHANGELOG.md, newest first
awk 'BEGIN{
  nc=split("Form builder|Templates|Responses inbox|Integrations|Billing|Workspace settings|Embeds|Themes|Notifications|Exports|API|Webhooks|Sign-in|Mobile web|Analytics tab|File uploads|Payments block|Translations|Team members|Share links|Classic forms|Question library", comp, "|");
  nt=split("fixed a crash when the browser tab was restored from sleep|copy changes in empty states|loading states no longer flash on fast connections|keyboard focus returns to the right place after a dialog closes|fixed wrong time zone on timestamps for workspaces west of UTC|long names now truncate with a tooltip|requests retry on network errors, up to three times|smaller bundle, faster first load|fixed a duplicate request on double click|error messages now say what to do next|the list remembers its page after going back|fixed sort order for items with the same timestamp|screen reader labels added to icon buttons|changes are saved without a page reload|fixed layout shift on narrow screens|the audit log now records who made the change|undo is available for ten seconds after a delete|search matches partial words|fixed an error for workspaces with more than 500 items|dates follow the workspace locale|removed an option nobody had used in 90 days|added a permission check for viewers|clearer confirmation before destructive actions|fixed emoji in names breaking the CSV|rate limit raised for paid workspaces|cached results refresh after an edit|tooltips no longer cover the control they describe|fixed a rare race when two people saved at once|added a loading skeleton|internal: moved background jobs to the new queue", tmpl, "|");
  na=split("fixed the summary cutting off after 2,000 words|respondents can pause and pick up again on a phone|transcript export includes timestamps|fixed a stuck thinking state when a respondent sent an empty message|topics can be reordered by dragging|the test interview no longer counts against the monthly allowance|the language is detected from the first answer|the summary groups answers by topic", ai, "|");
  nl=split("fixed a rule not running when the answer had trailing spaces|the logic panel shows which questions a rule touches|rules can be duplicated|fixed rule order after a question was moved|a rule can route a response to more than one inbox|clearer message when two rules contradict each other", lr, "|");
  nd=split("2|5|7|9|14|16|19|23|27", day, "|");
  print "# Changelog";
  print "";
  print "Everything that shipped in Quillform, newest first. One entry per release.";
  print "";
  total = 34 * nd; i = 0;
  for (y=2026; y>=2024; y--) {
    mmax = (y==2026) ? 10 : 12;
    for (m=mmax; m>=1; m--) for (k=nd; k>=1; k--) {
      i++;
      d = day[k]; key = y*10000 + m*100 + d;
      printf "## %04d-%02d-%02d (r%d)\n\n", y, m, d, total - i + 1;
      if (key == 20260714) print "- AI interviews: the interviewer now tunes its follow-up questions after every completed interview. Each tuning pass is saved as a new version of the interview and shows in version history (logged as `form_edited` with `actor: system`).";
      if (key == 20260602) {
        print "- **AI interviews** are now available to every workspace. Describe what you want to learn, list your topics, and Quillform runs a short chat with each respondent and summarises the answers.";
        print "- AI interviews: going live asks you to choose a response plan first. Ten completed interviews a month are free; beyond that the workspace needs a card on file. The publish dialog also shows the respondent consent notice, which a workspace owner has to accept.";
      }
      if (key == 20260519) print "- Logic rules: a new rule now stays a draft until it passes validation. A rule with no target, or one that points at a deleted question, cannot be switched on.";
      if (key == 20250305) print "- **Logic rules**: show, skip or route questions based on earlier answers. Available on every plan.";
      if (key > 20260602 && key != 20260714 && i % 2 == 0) printf "- AI interviews: %s.\n", ai[(int(i/2) % na) + 1];
      if (key > 20250305 && key != 20260519 && i % 7 == 3) printf "- Logic rules: %s.\n", lr[(int(i/7) % nl) + 1];
      nb = 4 + (i % 3);
      for (b=0; b<nb; b++) {
        c = comp[((i*7 + b*3) % nc) + 1];
        t = tmpl[((i*11 + b*5 + int(i/nt)) % nt) + 1];
        printf "- %s: %s.\n", c, t;
      }
      print "";
    }
  }
}' > CHANGELOG.md
