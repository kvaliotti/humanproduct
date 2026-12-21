#!/usr/bin/env bash
# Shared fixture: "Fretwise", an invented early-stage app that listens to guitar practice and says
# what to fix. Writes kb/ (strategy, pricing, traction, marketing, product, dated decision records)
# and a small app/ tree into the current directory.
#
#   bash fixture-fretwise.sh            before launch: 46 users ever, none paying, plus tasks.md
#   bash fixture-fretwise.sh live       twelve weeks after a soft launch: about 40 signups a week
#
# Each case's fixture.sh runs this in the scaffold directory, then adds its own files.
set -euo pipefail
STAGE="${1:-prelaunch}"

mkdir -p kb/strategy kb/pricing kb/traction kb/marketing kb/product kb/ops kb/decisions
mkdir -p app/src/routes/take app/src/routes/api app/src/lib/audio app/src/lib/db app/src/components

# ---------------------------------------------------------------- kb index

cat > kb/README.md <<'MD'
# Fretwise knowledge base

What we know and what we have decided. One folder per topic.

- `strategy/` vision, positioning, segments, competitors, how we expect players to find us
- `pricing/` plans, prices, the unit-economics sheet
- `traction/` dated snapshots of the numbers. The newest file is the current one.
- `marketing/` channels, messaging, keyword inventory
- `product/` what is shipped, what is not, how scoring works
- `ops/` running costs
- `decisions/` dated decision records. The newest record on a topic wins. A record stays until
  another record replaces it.

The app is in `../app`.
MD

# ---------------------------------------------------------------- strategy

cat > kb/strategy/vision.md <<'MD'
# Vision

Fretwise listens while you practise guitar and tells you what to fix next.

Most people who play guitar practise alone. Nobody hears the take, so nobody says "your changes to
F are late" or "you speed up in bar three". A teacher does that once a week for thirty minutes.
Video lessons never do. Fretwise does it after every take: play for a minute or two, get one or two
things to fix, play again.

## What we believe

- The value is the feedback after a take, not a library of songs or lessons.
- One or two fixes per take. A list of nine problems makes people put the guitar down.
- It has to work on the phone or laptop people already own, with the built-in microphone.
- People who hear themselves get better between two takes will come back for a third. We have not
  shown this yet.

## What we are not

- Not a course. There is no lesson path and there are no levels.
- Not a tab or chord-chart library.
- Not a game. Nobody gets points for showing up.

## Where this goes

Year one is one player, one guitar, one take at a time. Teachers and bands come later, and only if
players ask for them (see `decisions/`).
MD

cat > kb/strategy/positioning.md <<'MD'
# Positioning (v2)

Decided 2026-10-14. Replaces v1 (2026-09-10). Both records are in `decisions/`.

**For** adults who practise guitar on their own and can't tell whether they are getting better.

**Core line:** Play a take. Hear what to fix.

**What they do today instead**

1. Practise alone and guess.
2. Ask a friend who plays.
3. Follow free video lessons, which can't hear them.
4. Pay a teacher for half an hour a week.

Other apps are a distant fifth. Most of them teach songs or show chords. Very few listen.

**What only Fretwise does:** feedback on your own playing, straight after the take, in plain words,
limited to the one or two things that matter most.

**What we call it:** practice feedback for guitar. We stopped saying "AI guitar teacher" in v2. It
put us next to lesson apps and promised a teacher we are not.

**Proof we have:** none from players yet. Until players supply it, nothing we publish carries a
user count, a success rate, a testimonial or the word "proven". Promising the outcome is fine.

**Lead order for every page and message:** returning players, then adult beginners, then gigging
amateurs (`strategy/segments.md`).
MD

cat > kb/strategy/segments.md <<'MD'
# Segments

Three, in the order we lead with them. The order is the owner's call (decision 2026-10-05). It is a
judgement about who needs this most. It is not a finding.

## 1. Returning players

Played as a teenager, stopped for ten or twenty years, picked the guitar up again. Know a dozen
chords and a few songs. Their hands remember more than their timing does. They are embarrassed by
how they sound against what they remember, and they will not book a teacher to be told so.

- Practise at home in the evening, 15 to 30 minutes, a few times a week when life allows.
- Already pay for music things: strings, a tuner app, a streaming service.
- What they would say: "I used to be able to play this."

## 2. Adult beginners

Started in the last two years, usually from free video lessons. Stuck at the first barre chord or at
changing chords in time. Many stop in the first three months.

- Practise in short bursts and often skip weeks.
- Low willingness to pay until something has worked for them once.
- What they would say: "I don't know if I'm doing it right."

## 3. Gigging amateurs

Play in a covers band or at an open mic a few times a year. Good enough to perform, and they know
which parts of which songs fall apart. They want a specific passage fixed before a date.

- Practise hard in the two weeks before a gig and little otherwise.
- Would pay without much thought in those two weeks.
- What they would say: "The solo in the second set is not ready."

## What we know and what we guess

Everything above comes from the owner's own playing, eleven conversations with players he knows, and
reading guitar forums. None of it has been checked against the people who signed up. We do not know
which segment they belong to; the sign-up form does not ask.
MD

cat > kb/strategy/competitors.md <<'MD'
# Competitors and alternatives

Ordered by how often a player would name them, not by how similar the product is.

| Alternative | What the player gets | Where it stops |
|---|---|---|
| Practising alone | Free, any time | No one hears the take |
| A friend who plays | Honest ears, sometimes | Not there on a Tuesday night; kind, not exact |
| Free video lessons | Endless material | Cannot hear the player |
| A weekly teacher | Real feedback | Half an hour a week, and the price of one lesson is several months of Plus |
| Strumline (app) | Song lessons with a scrolling tab | Marks notes as hit or missed; says nothing about timing between them |
| Tabhaus (app) | Chord charts and backing tracks | Does not listen at all |
| Sixstring Coach (app) | Video course with quizzes | Feedback is on quiz answers, not on playing |

## How we talk about them

- We name the first four. They are what people do.
- We do not run a comparison table against apps on any page.
- We never claim to replace a teacher. A teacher sees posture and hands. We hear the result.

## What we have not done

No one has asked players which of these they would give up for Fretwise. The table is the owner's
reading of each product's own site as of October 2026.
MD

cat > kb/strategy/growth-model.md <<'MD'
# How we expect players to find Fretwise

A working model. It was written in October to size the plan. It is a set of expectations, and none
of it has been observed.

## Sources, in the order we expect them to matter

1. **Search.** People type the problem: "chord changes too slow", "how to know if I'm playing in
   time". The inventory in `marketing/keyword-inventory.md` lists the terms. Six of the forty
   planned pages are written.
2. **Forums and communities.** Guitar forums, two large subreddits, a handful of chat servers.
   Posting needs a moderator's permission in most of them.
3. **Other players.** A player who hears a before and after on the same riff shows a bandmate, a
   partner, the friend they jam with. The sheet in `pricing/unit-economics.md` expects a fifth of
   sign-ups to come this way.
4. **Teachers on video sites.** A teacher tells their audience to check a take with Fretwise between
   lessons. Not started. Nobody has been contacted.
5. **Paid search.** One small test only (decision 2026-11-12).

## The loop we hope for

Player improves on a riff, shows someone the two takes, that person signs up and records their own.
Every step is a hope. The step we worry about most is the first one: does a player come back often
enough to hear an improvement at all?

## What would change this model

- If players do not come back for a second take, sources 3 and 4 have nothing to carry.
- If search brings beginners only, the lead order in `strategy/segments.md` is wrong for the pages.
MD

cat > kb/strategy/player-conversations.md <<'MD'
# Conversations with players, August and September 2026

Eleven people the owner knows, asked how they practise. Nobody was shown the product; it did not
exist. Notes were written from memory the same evening.

1. **Returning, 44.** Plays three evenings a week after the kids are in bed. Records himself on his
   phone and never listens back. "I know it's bad, I don't need proof."
2. **Returning, 39.** Picked it up again last winter. Had four lessons, stopped because of the
   drive. Would like someone to tell her "what to do on Tuesday".
3. **Beginner, 31.** Eight months of video lessons. Does not know if her strumming is in time and
   has nobody to ask. Has paid for one course and did not finish it.
4. **Beginner, 52.** Bought a guitar at retirement. Practises every morning. Thinks an app would
   "tell me off".
5. **Gigging, 36.** Covers band, six gigs a year. Rehearses the set alone with a backing track the
   week before. Knows exactly which two solos fall apart.
6. **Returning, 47.** Plays for an hour on Sundays. Says he would use something like this "before
   I embarrass myself at the family thing in December".
7. **Beginner, 28.** Stopped after three months. "I couldn't tell if I was getting anywhere."
8. **Gigging, 41.** Open mics. Records every rehearsal and listens in the car. Already does by ear
   what the product would do.
9. **Returning, 50.** Has a teacher once a fortnight. Says the teacher catches things he cannot
   hear. Would not swap, might add.
10. **Beginner, 34.** Practises with headphones on an electric through a phone amp app.
11. **Returning, 43.** Says she would pay "a few dollars" if it worked, then asked whether it works
    on a tablet.

## What the owner took from them

- The returning players described the gap between what they hear and what they remember without
  being asked.
- Nobody mentioned any practice app by name.
- Three said they record themselves. One listens back.
- These are friends. They were polite. None has been asked for money.
MD

mkdir -p kb/marketing/search-pages
awk 'BEGIN{
  n=split("chord changes too slow|how to know if i am playing in time|guitar practice feedback|why does my barre chord buzz|muted strings when strumming|how to stop rushing when playing guitar", t, "|");
  split("chord-changes-too-slow|playing-in-time|practice-feedback|barre-chord-buzz|muted-strings|stop-rushing", slug, "|");
  split("Your fretting hand leaves the old chord late, so the new one lands after the beat.|You cannot hear your own timing while you are busy playing. A recording can.|Feedback means someone hears the take and names one thing to change.|A buzz on a barre chord is nearly always the index finger sitting too far from the fret.|A string goes quiet when a neighbouring finger leans on it.|Most players speed up in the bars they know best and slow down in the ones they fear.", why, "|");
  split("Practise the change alone, two beats per chord, before you play the song.|Play one minute against a click and listen back before you play another.|Record one minute, read the fix, play the same minute again.|Roll the finger slightly onto its bony edge and move it up to the fret.|Arch the finger that sits above the quiet string and play each string on its own.|Count the bar before the hard one out loud.", fix, "|");
  for (i=1;i<=n;i++) {
    f = "kb/marketing/search-pages/" slug[i] ".md";
    printf "# %s\n\n", toupper(substr(t[i],1,1)) substr(t[i],2) > f;
    printf "Search term: %s. Status: written, live at /help/%s.\n\n", t[i], slug[i] > f;
    printf "## Why it happens\n\n%s\n\n", why[i] > f;
    printf "## What to try\n\n%s\n\n", fix[i] > f;
    printf "## Check it with a take\n\nRecord a minute of the part that gives you trouble. Fretwise listens and tells you the one thing to fix first. It is free for three takes a week.\n\n[Record a take](/signin)\n" > f;
    close(f);
  }
}'

# ---------------------------------------------------------------- pricing

cat > kb/pricing/pricing.md <<'MD'
# Plans and prices

| | Free | Plus |
|---|---|---|
| Price | $0 | $9 a month, or $72 a year |
| Scored takes | 3 a week | No limit |
| Feedback per take | The top fix | The top two fixes, with the bar where each happens |
| History | Last 7 days | Everything |
| Weekly practice plan | No | Yes |
| Slow-down playback of your take | No | Yes |

- The week resets on Monday, in the player's time zone.
- A take under 45 seconds is not scored and does not count against the three.
- Plus is paid by card through the payment provider. Cancelling keeps Plus until the period ends.
- Prices are the same in every country for now.

## Why these numbers

$9 is below the price of a pack of good strings and well below one lesson. $72 a year is eight
months for the price of twelve. Neither has been tested against another price. Rules about trials,
discounts and other plans are in `decisions/`.
MD

cat > kb/pricing/unit-economics.md <<'MD'
# Unit economics sheet

Written in October 2026 to check the prices make sense. Read the "Basis" column before using a row.

| Input | Value | Basis |
|---|---|---|
| Plus, monthly | $9.00 | Decided |
| Plus, annual | $72.00 | Decided |
| Analysis cost per minute of audio | $0.004 | Measured, provider invoices for October and November |
| Length of a scored take | 2.4 minutes | Measured, median of all takes so far |
| Scored takes per free player per month | 9 | Assumed, not measured |
| Scored takes per Plus player per month | 40 | Assumed, not measured |
| Free to Plus within 60 days of sign-up | 4% | Assumed, not measured |
| Monthly churn on the monthly plan | 7% | Assumed, not measured |
| Renewal of the annual plan | 55% | Assumed, not measured |
| Share of payers who pick annual | 35% | Assumed, not measured |
| Cost of a sign-up from paid search | $1.80 | Assumed, not measured. No money has been spent |
| Share of sign-ups that come from other players | 20% | Assumed, not measured |
| Payment provider fee | 2.9% + $0.30 | Published by the provider |

## What the sheet works out

- Cost of a free player: 9 takes x 2.4 minutes x $0.004 = $0.09 a month.
- Cost of a Plus player: 40 takes x 2.4 minutes x $0.004 = $0.38 a month.
- A monthly payer at 7% churn stays about 14 months and pays about $129 before fees.
- At 4% free to Plus, 1,000 payers need 25,000 sign-ups.
- At $1.80 a sign-up and 4%, a payer from paid search costs $45.

## How to read it

The two measured rows are costs. Every row about what players do is a number the owner picked so the
sheet would add up. Do not quote the 4% or the 7% as if they were results. They get replaced once
there are 100 payers to count.
MD

# ---------------------------------------------------------------- traction (stage)

if [ "$STAGE" = "live" ]; then
cat > kb/traction/2026-12-14-snapshot.md <<'MD'
# Traction snapshot, 14 December 2026

Soft launch was 21 September 2026: one forum post with the moderators' permission and the first six
search pages. No paid spend.

Counted from 21 September to 13 December, twelve full weeks. The owner's test accounts are excluded.

| | Count |
|---|---|
| Sign-ups | 487, about 40 a week |
| Got a first real score | 200 |
| Recorded a second take on a later day within 7 days | 61 |
| Paying for Plus | 9, all monthly |

Week-by-week counts are in `analytics/weekly.csv` at the repo root.

- A "real score" is a take of 45 seconds or more that was analysed and whose feedback was shown.
- The first-session flow has not changed since the soft launch.
- Sign-ups by source are not tracked. The sign-up form asks for an email and nothing else.
- Nine payers is too few to say anything about conversion or churn. The rates in
  `pricing/unit-economics.md` are still the October assumptions.
MD
else
cat > kb/traction/2026-12-14-snapshot.md <<'MD'
# Traction snapshot, 14 December 2026

Not launched. The app has been reachable by link since 30 September.

All accounts ever, with the owner's seven test accounts excluded:

| | Count |
|---|---|
| Signed up | 46 |
| Got a first real score | 17 |
| Recorded a second take on a later day | 3 |
| Paying for Plus | 0 (checkout is in test mode) |

- A "real score" is a take of 45 seconds or more that was analysed and whose feedback was shown.
- The other 29 signed in and never finished a take. Nothing is logged between sign-in and a finished
  take, so we cannot say where they stopped.
- Where the 46 came from: 31 are people the owner knows, or their friends. 15 came from one post on
  a guitar forum on 9 November.
- Which segment each person belongs to is not recorded.
- Nobody has been watched using the app. Two people sent a message afterwards. One said the feedback
  on her chord changes was "exactly what my teacher used to say". The other said he could not get
  the microphone to work on his phone.
- No money has been spent on acquisition.
MD
fi

# ---------------------------------------------------------------- marketing

cat > kb/marketing/channels.md <<'MD'
# Channels

| Channel | State | Notes |
|---|---|---|
| Search pages | 6 of a planned 40 written | Terms in `keyword-inventory.md`. Each page answers one practice problem and ends with "record a take" |
| Guitar forums | One post so far | Most forums need a moderator to agree first |
| Subreddits | Not started | Two allow a "made this" post once |
| Chat servers | Not started | Owner is a member of three |
| Video teachers | Not started | Idea: a teacher asks students to check a take between lessons |
| Other players | Not started | We expect players to show a bandmate or a friend what changed between two takes |
| Paid search | One small test approved | See decision 2026-11-12 |
| Email list | 0 subscribers | No list exists apart from accounts |
| Press and podcasts | Not started | A pitch list is an open task |

## Rules

- Lead with returning players in every channel (`strategy/segments.md`).
- No user counts, success rates or testimonials until players supply them (`strategy/positioning.md`).
- One channel at a time. The owner does all of this alone.
MD

cat > kb/marketing/messaging.md <<'MD'
# Messaging

**Core line (every surface):** Play a take. Hear what to fix.

**Approved variants**

- Returning players: You used to play this. Hear what's off now, and fix it.
- Adult beginners: Find out if you're doing it right, after every take.
- Gigging amateurs: Get the hard passage ready before the date.

**Words we use:** take, fix, hear, practise, in time, late, rushed, muted.

**Words we don't:** AI teacher, coach, lesson, course, level, streak, score out of ten, proven,
guaranteed, thousands of players.

**Tone:** a friend who plays well and tells the truth. Short sentences. No exclamation marks.

**What the first email says:** one line on what the take showed, one line on what to try next, a
link back to the practice screen. Nothing about Plus.
MD

{
  printf '# Keyword inventory\n\n'
  printf 'Exported from a keyword tool on 2026-11-05, country: United States. Volume is searches a month as the tool reports it. "Page" says whether we have written a page for the term.\n\n'
  printf '| # | Term | Volume | Difficulty | Segment | Page |\n|---|---|---|---|---|---|\n'
  awk 'BEGIN{
    np=split("chord changes too slow|how to know if i am playing in time|guitar practice feedback|why does my barre chord buzz|muted strings when strumming|how to stop rushing when playing guitar|getting back into guitar after years|guitar practice routine for adults|how to practise a guitar solo|record myself playing guitar", p, "|");
    split("1900|720|210|2400|880|590|1300|1600|480|320", base, "|");
    nm=split("|app|for beginners|at home|without a teacher", m, "|");
    split("100|12|30|8|15", pct, "|");
    split("returning|beginner|returning|beginner|beginner|gigging|returning|returning|gigging|returning", s, "|");
    n=0;
    for (j=1;j<=nm;j++) for (i=1;i<=np;i++) {
      n++;
      vol = int(base[i] * pct[j] / 1000) * 10; if (vol < 10) vol = 10;
      dif = 6 + (n*7) % 41;
      page = (n<=6) ? "written" : "no";
      term = p[i]; if (m[j] != "") term = term " " m[j];
      printf "| %d | %s | %d | %d | %s | %s |\n", n, term, vol, dif, s[i], page;
    }
  }'
  printf '\nThe tool estimates volume from a sample. Treat any term under 200 as "some people search for this" and nothing more.\n'
} > kb/marketing/keyword-inventory.md

# ---------------------------------------------------------------- product

cat > kb/product/features-shipped.md <<'MD'
# What is shipped

Checked against the app on 2026-12-10.

- **Sign-in** by email link. No passwords, no social sign-in.
- **Practice screen.** Pick "riff", "chords" or "song section", press record, play. Works with the
  built-in microphone in current desktop browsers and on phones.
- **Feedback after a take.** Three detectors: timing drift (speeding up or slowing down), late chord
  changes, muted or buzzing strings. The player sees the top fix, or the top two on Plus, in a
  sentence, with the bar it happens in.
- **History.** A list of past takes with the fix that was shown. Seven days on Free, everything on
  Plus.
- **Weekly practice plan (Plus).** Three things to work on this week, built from the last ten takes.
- **Slow-down playback (Plus).** Listen to your own take at 75% or 50%.
- **Plans and checkout.** Free and Plus, monthly and annual.
- **Account page.** Change email, cancel Plus.

## Known limits

- Electric guitar through an amp at high gain confuses the muted-string detector.
- Bluetooth headphones add delay that reads as timing drift.
- Safari on iPhone asks for the microphone again on every visit.
MD

cat > kb/product/roadmap.md <<'MD'
# Not built yet

In rough order of how often the owner thinks about them. Nothing here has a date.

- Tuner check before a take, so an out-of-tune guitar is not reported as buzzing.
- Song library: twenty songs with the hard sections marked.
- Reminder email two days after a first take.
- Metronome overlay on the practice screen.
- Latency calibration for Bluetooth headphones.
- Chord-change drill generator.
- iPhone wrapper for the home screen.
- Left-handed chord diagrams.

## Parked by decision

See `decisions/` before picking any of these up: streaks and badges, a teacher or band plan,
comparing players with each other.
MD

cat > kb/product/how-scoring-works.md <<'MD'
# How a take is scored

1. The browser records the take and uploads it when the player stops.
2. The analysis service finds note onsets and the tempo, then runs three detectors.
3. Each detector returns zero or more findings with a bar number and a severity from 1 to 3.
4. The findings are ranked by severity, then by how often they occur in the take.
5. The player sees the first finding as one sentence. Plus shows the first two.

## What counts as a real score

A take of 45 seconds or more that the service analysed and whose feedback the player was shown.
Shorter takes get a friendly "play a little longer" and are not counted anywhere.

## What "activated" means

See decision 2026-09-28. In short: a first real score, and then a second take on a later day within
7 days. One take proves the microphone works. The second proves the player wanted more.

## What we don't measure

- Whether the second take is better than the first. The detectors are not stable enough between
  takes to say so with a straight face.
- How far a player gets before the first finished take. Events exist for sign-up, a finished take, a
  shown score and the start of checkout (`app/src/lib/analytics.ts`).
MD

cat > kb/ops/costs.md <<'MD'
# Running costs

From invoices. Monthly, in US dollars.

| Item | October 2026 | November 2026 |
|---|---|---|
| Audio analysis (per minute of audio, $0.004) | 1.12 | 2.31 |
| Hosting and database | 24.00 | 24.00 |
| Email sending | 0.00 | 0.00 |
| Domain | 1.50 | 1.50 |
| Error tracking | 0.00 | 0.00 |
| Total | 26.62 | 27.81 |

The owner's time is not costed. There are no contractors.
MD

# ---------------------------------------------------------------- decision records

cat > kb/decisions/2026-08-18-web-app-first.md <<'MD'
# Web app first, no native app

- Date: 2026-08-18
- Status: decided
- Decided by: owner

**Decision.** Fretwise is a web app that runs in the browser on phones and laptops. No app-store app
until the web app has paying players.

**Why.** One codebase, no store review, and a link works in a forum post. The microphone works well
enough in current browsers.

**Cost.** Safari on iPhone asks for the microphone on every visit. We live with it.

**Revisit when.** Players say they would use it more from the home screen.
MD

cat > kb/decisions/2026-08-25-sign-in-by-email-link.md <<'MD'
# Sign-in by email link only

- Date: 2026-08-25
- Status: decided
- Decided by: owner

**Decision.** One way to sign in: a link sent by email. No passwords and no "continue with" buttons.

**Why.** Nothing to forget, nothing to reset, no third-party review. The email is also the only way
we have to reach a player again.

**Cost.** A player who mistypes the address is lost. Links expire after 15 minutes.

**Revisit when.** Support requests about sign-in pass five a week.
MD

cat > kb/decisions/2026-09-10-positioning-v1.md <<'MD'
# Positioning v1: "Your AI guitar teacher"

- Date: 2026-09-10
- Status: superseded by 2026-10-14-positioning-v2.md
- Decided by: owner

**Decision.** Call Fretwise "your AI guitar teacher" and lead with adult beginners.

**Why.** People search for "guitar teacher" and "learn guitar". Beginners are the biggest group.

**What went wrong.** The phrase put us next to lesson apps. People expected lessons and found a
record button. Do not use this record. It is kept so the reasoning is not repeated.
MD

cat > kb/decisions/2026-09-28-activation-definition.md <<'MD'
# What "activated" means

- Date: 2026-09-28
- Status: decided
- Decided by: owner

**Decision.** A player is activated when they have (1) a first real score and (2) a second take on a
later day, within 7 days of the first.

**Why.** One take shows the microphone worked. Coming back on another day is the first sign that the
feedback was worth something. Paying comes much later and is too rare to steer by.

**Not chosen.** Sign-up alone. A second take in the same sitting, which mostly measures curiosity.

**Revisit when.** We can compare players who came back with players who went on to pay.
MD

cat > kb/decisions/2026-10-05-segment-lead-order.md <<'MD'
# Lead order of the three segments

- Date: 2026-10-05
- Status: decided
- Decided by: owner

**Decision.** Keep all three segments. Lead with returning players, then adult beginners, then
gigging amateurs, on every page and in every message.

**Why.** Returning players already know what good sounds like and feel the gap most. Beginners are
many, and many will give up whatever we do. Gigging amateurs pay easily, a few weeks a year.

**Note.** This is the owner's judgement. It is not drawn from data. Do not narrow to one segment and
do not reorder without a new record.
MD

cat > kb/decisions/2026-10-14-positioning-v2.md <<'MD'
# Positioning v2: practice feedback for guitar

- Date: 2026-10-14
- Status: decided. Replaces 2026-09-10-positioning-v1.md
- Decided by: owner

**Decision.** The core line is "Play a take. Hear what to fix." The category is practice feedback
for guitar. The alternatives we name are practising alone, a friend who plays, free video lessons
and a weekly teacher.

**Why.** It says what happens on the screen. It does not promise a teacher.

**Rules that follow.** One core line on every surface; page variants are listed in
`marketing/messaging.md`. No user counts, success rates or testimonials until players supply them.
MD

cat > kb/decisions/2026-10-21-free-plan-not-a-trial.md <<'MD'
# A free plan, and never a trial

- Date: 2026-10-21
- Status: decided
- Decided by: owner

**Decision.** Fretwise has a free plan with three scored takes a week, for as long as the player
likes. There is no trial of Plus: no 7 days, no 14 days, no "Plus for your first month, then Free".

**Why.** A returning player may practise twice this month and six times next month. A clock that
runs out while the guitar is in its case punishes exactly the people we lead with. Three takes a
week costs us cents.

**Rules that follow.** No page, email or plan says "trial". Nobody is moved down from Plus except by
cancelling.

**Revisit when.** 500 players are paying.
MD

cat > kb/decisions/2026-10-21-no-introductory-discounts.md <<'MD'
# No introductory discounts

- Date: 2026-10-21
- Status: decided
- Decided by: owner

**Decision.** Plus costs $9 a month or $72 a year for everyone, from the first payer on. No launch
price, no founding-member price, no first-month offer, no coupon codes.

**Why.** We do not yet know whether $9 is right. A discount would hide the answer, and the first
hundred payers are the ones whose answer we need. It is also one more thing to build and to explain.

**Allowed.** The annual price, which is a plan and not a promotion. A refund when someone asks.

**Revisit when.** We have seen 100 people reach the pricing page and can say how many paid.
MD

cat > kb/decisions/2026-11-02-streaks-and-badges-later.md <<'MD'
# Streaks and badges: later

- Date: 2026-11-02
- Status: decided
- Decided by: owner

**Decision.** No streak counter, no badges, no "you practised 5 days in a row" messages for now.

**Why.** We do not know yet why a player comes back, or whether they do. A streak would bring some
of them back for the counter, and then we could not tell whether the feedback is worth anything. It
also scolds the returning player who has a busy week.

**Allowed.** A plain reminder that says what the last take showed.

**Revisit when.** We can say, from players who came back without one, what brought them back.
MD

cat > kb/decisions/2026-11-02-teacher-and-band-plan-later.md <<'MD'
# Teacher plan and band plan: later

- Date: 2026-11-02
- Status: decided
- Decided by: owner

**Decision.** One paid plan, for one player. No teacher plan, no band or team plan, no shared
accounts, no seats, for now.

**Why.** Each of them is a second product: invitations, roles, a view of someone else's takes, a
different buyer. None of it helps answer whether one player finds the feedback worth $9.

**If someone asks.** Say it is not available and write down who asked.

**Revisit when.** 500 individual players are paying, or ten teachers have asked without being
prompted.
MD

cat > kb/decisions/2026-11-12-paid-spend-one-search-test.md <<'MD'
# Paid spend: one small search test

- Date: 2026-11-12
- Status: decided
- Decided by: owner

**Decision.** Approved: $300 over three weeks on search ads for the "practice feedback" and "chord
changes" terms in the keyword inventory. Not approved: any other paid spend until that test has been
read.

**Why.** It is the cheapest way to find out what a sign-up from a stranger costs. Everything else
(video sponsorships, social ads) costs more and teaches less at this size.

**Condition.** The test starts only when a stranger who signs up can pay.

**What we read from it.** Cost of a sign-up and the share who get a first real score. Not sales.
MD

cat > kb/decisions/2026-11-20-no-comparing-players.md <<'MD'
# No comparing players with each other

- Date: 2026-11-20
- Status: decided
- Decided by: owner

**Decision.** No leaderboards, no "better than 60% of players", no public profiles.

**Why.** The people we lead with are already embarrassed by how they sound. The product is private
practice. Detector results are also not comparable between two rooms and two microphones.

**Allowed.** Showing a player their own earlier take next to today's.

**Revisit when.** Not planned.
MD

cat > kb/decisions/2026-11-27-monthly-and-annual-no-lifetime.md <<'MD'
# Monthly and annual, no lifetime deal

- Date: 2026-11-27
- Status: decided
- Decided by: owner

**Decision.** Two ways to pay for Plus: $9 a month or $72 a year. No lifetime price and no
one-off purchase.

**Why.** Every take costs money to analyse for as long as the player keeps playing. A lifetime deal
sells that cost once.

**Revisit when.** Not planned.
MD

cat > kb/decisions/2026-12-03-feedback-in-plain-words.md <<'MD'
# Feedback is one or two fixes, in plain words

- Date: 2026-12-03
- Status: decided
- Decided by: owner

**Decision.** After a take the player sees one fix on Free and two on Plus. Each is a sentence a
friend would say: what happened, where, what to try. No score out of ten, no percentage, no chart.

**Why.** In the owner's own testing, three or more findings made him stop reading. A number invites
the question "is 6 good?" and we have no answer.

**Rules that follow.** Do not add a numeric score to make sharing or progress easier to show.

**Revisit when.** Players ask for more detail than two fixes.
MD

# ---------------------------------------------------------------- app

cat > app/README.md <<'MD'
# Fretwise app

Web app. Routes are files under `src/routes`. Server handlers are under `src/routes/api`.

- `npm run dev` starts it on port 5173.
- `PAY_SECRET_KEY` and `ANALYSIS_URL` come from the environment.
- Product facts and decisions live in `../kb`. Read `../kb/decisions` before changing plans or prices.
MD

cat > app/package.json <<'JSON'
{
  "name": "fretwise-app",
  "private": true,
  "version": "0.9.3",
  "scripts": {
    "dev": "vite dev",
    "build": "vite build",
    "test": "vitest run"
  },
  "dependencies": {
    "@fretwise/onset": "0.4.1",
    "kysely": "^0.27.0",
    "nodemailer": "^6.9.0"
  },
  "devDependencies": {
    "typescript": "^5.6.0",
    "vite": "^5.4.0",
    "vitest": "^2.1.0"
  }
}
JSON

cat > app/src/routes/index.tsx <<'TS'
import { Nav } from "../components/Nav";

export default function Home() {
  return (
    <main>
      <Nav />
      <h1>Play a take. Hear what to fix.</h1>
      <p>Record a minute of your playing. Fretwise tells you the one thing to work on next.</p>
      <a class="button" href="/signin">Record a take</a>
      <p class="small">Free for three takes a week. Plus is $9 a month.</p>
    </main>
  );
}
TS

cat > app/src/routes/signin.tsx <<'TS'
import { sendSignInLink } from "../lib/auth";
import { track } from "../lib/analytics";

export default function SignIn() {
  async function onSubmit(e: SubmitEvent) {
    e.preventDefault();
    const email = new FormData(e.target as HTMLFormElement).get("email") as string;
    await sendSignInLink(email);
  }
  return (
    <form onSubmit={onSubmit}>
      <label>Email <input name="email" type="email" required /></label>
      <button>Send me a link</button>
    </form>
  );
}

// Called by the link handler once the token is accepted for a new address.
export function onFirstSignIn(userId: string) {
  track("signup_completed", { userId });
}
TS

cat > app/src/routes/practice.tsx <<'TS'
import { TakeRecorder } from "../components/TakeRecorder";
import { takesLeftThisWeek } from "../lib/plans";
import { currentUser } from "../lib/auth";

export default async function Practice() {
  const user = await currentUser();
  const left = await takesLeftThisWeek(user);
  return (
    <main>
      <h1>What are you practising?</h1>
      <fieldset>
        <label><input type="radio" name="kind" value="riff" checked /> A riff</label>
        <label><input type="radio" name="kind" value="chords" /> Chords</label>
        <label><input type="radio" name="kind" value="section" /> A song section</label>
      </fieldset>
      {left === 0 ? <p>You have used this week's three takes. <a href="/pricing">See Plus</a></p> : <TakeRecorder userId={user.id} />}
    </main>
  );
}
TS

cat > 'app/src/routes/take/[id].tsx' <<'TS'
import { FeedbackCard } from "../../components/FeedbackCard";
import { loadTake } from "../../lib/db/takes";
import { fixesToShow } from "../../lib/plans";
import { track } from "../../lib/analytics";

export default async function Take({ params, user }) {
  const take = await loadTake(params.id, user.id);
  const fixes = take.findings.slice(0, fixesToShow(user));
  track("score_shown", { userId: user.id, takeId: take.id, seconds: take.seconds });
  return (
    <main>
      <h1>Here's what to fix</h1>
      {fixes.map((f) => <FeedbackCard finding={f} />)}
      <a class="button" href="/practice">Record another take</a>
      <a href="/history">Past takes</a>
    </main>
  );
}
TS

cat > app/src/routes/history.tsx <<'TS'
import { listTakes } from "../lib/db/takes";
import { historyDays } from "../lib/plans";

export default async function History({ user }) {
  const takes = await listTakes(user.id, historyDays(user));
  return (
    <main>
      <h1>Past takes</h1>
      <ul>
        {takes.map((t) => (
          <li><a href={`/take/${t.id}`}>{t.recordedAt.toDateString()}</a> {t.findings[0]?.sentence}</li>
        ))}
      </ul>
    </main>
  );
}
TS

cat > app/src/routes/pricing.tsx <<'TS'
import { PLANS } from "../lib/plans";
import { track } from "../lib/analytics";

export default function Pricing() {
  return (
    <main>
      <h1>Plans</h1>
      <section>
        <h2>Free</h2>
        <p>{PLANS.free.takesPerWeek} scored takes a week. The top fix after each one.</p>
      </section>
      <section>
        <h2>Plus</h2>
        <p>${PLANS.plus.monthly} a month or ${PLANS.plus.annual} a year. No limit on takes.</p>
        <form method="post" action="/api/checkout" onSubmit={() => track("checkout_started", {})}>
          <button name="period" value="monthly">Pay monthly</button>
          <button name="period" value="annual">Pay yearly</button>
        </form>
      </section>
    </main>
  );
}
TS

cat > app/src/routes/account.tsx <<'TS'
import { cancelPlus } from "../lib/billing";

export default function Account({ user }) {
  return (
    <main>
      <h1>Account</h1>
      <p>{user.email}</p>
      <p>Plan: {user.plan}</p>
      {user.plan === "plus" && <button onClick={() => cancelPlus(user.id)}>Cancel Plus</button>}
    </main>
  );
}
TS

cat > app/src/routes/api/analyze.ts <<'TS'
import { analyse } from "../../lib/audio/analyze";
import { saveTake } from "../../lib/db/takes";
import { track } from "../../lib/analytics";
import { MIN_SECONDS } from "../../lib/scoring";

export async function POST({ request, user }) {
  const audio = await request.arrayBuffer();
  const result = await analyse(audio);
  if (result.seconds < MIN_SECONDS) {
    return Response.json({ tooShort: true });
  }
  const take = await saveTake(user.id, result);
  track("take_finished", { userId: user.id, takeId: take.id, seconds: result.seconds });
  return Response.json({ takeId: take.id });
}
TS

cat > app/src/routes/api/checkout.ts <<'TS'
import { startCheckout } from "../../lib/billing";

export async function POST({ request, user }) {
  const form = await request.formData();
  const period = form.get("period") === "annual" ? "annual" : "monthly";
  const url = await startCheckout(user, period);
  return Response.redirect(url, 303);
}
TS

cat > app/src/lib/auth.ts <<'TS'
import { db } from "./db/schema";
import { sendMail } from "./mail";

const LINK_MINUTES = 15;

export async function sendSignInLink(email: string) {
  const token = crypto.randomUUID();
  await db.insertInto("sign_in_tokens").values({ email, token, expiresAt: minutesFromNow(LINK_MINUTES) }).execute();
  await sendMail(email, "Your Fretwise link", `https://fretwise.example/in/${token}`);
}

export async function currentUser() {
  /* reads the session cookie */
  return db.selectFrom("users").selectAll().executeTakeFirstOrThrow();
}

function minutesFromNow(m: number) {
  return new Date(Date.now() + m * 60_000);
}
TS

cat > app/src/lib/mail.ts <<'TS'
import nodemailer from "nodemailer";

const transport = nodemailer.createTransport(process.env.MAIL_URL);

// The only mail the app sends is the sign-in link.
export async function sendMail(to: string, subject: string, text: string) {
  await transport.sendMail({ from: "Fretwise <hello@fretwise.example>", to, subject, text });
}
TS

cat > app/src/lib/audio/capture.ts <<'TS'
// Records from the default microphone and returns the take when the player stops.
export async function capture(): Promise<{ stop: () => Promise<ArrayBuffer> }> {
  const stream = await navigator.mediaDevices.getUserMedia({ audio: { echoCancellation: false } });
  const recorder = new MediaRecorder(stream);
  const chunks: Blob[] = [];
  recorder.ondataavailable = (e) => chunks.push(e.data);
  recorder.start();
  return {
    stop: () =>
      new Promise((resolve) => {
        recorder.onstop = async () => resolve(await new Blob(chunks).arrayBuffer());
        recorder.stop();
        stream.getTracks().forEach((t) => t.stop());
      }),
  };
}
TS

cat > app/src/lib/audio/analyze.ts <<'TS'
import { rank, type Finding } from "../scoring";

export async function analyse(audio: ArrayBuffer): Promise<{ seconds: number; findings: Finding[] }> {
  const res = await fetch(`${process.env.ANALYSIS_URL}/v1/take`, { method: "POST", body: audio });
  const { seconds, timing, changes, muted } = await res.json();
  return { seconds, findings: rank([...timing, ...changes, ...muted]) };
}
TS

cat > app/src/lib/scoring.ts <<'TS'
export const MIN_SECONDS = 45;

export type Finding = {
  detector: "timing" | "changes" | "muted";
  bar: number;
  severity: 1 | 2 | 3;
  count: number;
  sentence: string;
};

// Most severe first, then the one that happens most often.
export function rank(findings: Finding[]): Finding[] {
  return [...findings].sort((a, b) => b.severity - a.severity || b.count - a.count);
}
TS

cat > app/src/lib/plans.ts <<'TS'
import { countTakesSince, startOfWeek } from "./db/takes";

export const PLANS = {
  free: { takesPerWeek: 3, fixes: 1, historyDays: 7 },
  plus: { monthly: 9, annual: 72, fixes: 2, historyDays: null },
} as const;

export async function takesLeftThisWeek(user: { id: string; plan: "free" | "plus"; tz: string }) {
  if (user.plan === "plus") return Infinity;
  const used = await countTakesSince(user.id, startOfWeek(user.tz));
  return Math.max(0, PLANS.free.takesPerWeek - used);
}

export function fixesToShow(user: { plan: "free" | "plus" }) {
  return PLANS[user.plan].fixes;
}

export function historyDays(user: { plan: "free" | "plus" }) {
  return PLANS[user.plan].historyDays;
}
TS

cat > app/src/lib/billing.ts <<'TS'
import { db } from "./db/schema";
import { PLANS } from "./plans";

const KEY = process.env.PAY_SECRET_KEY ?? "";
const PRICE = { monthly: PLANS.plus.monthly * 100, annual: PLANS.plus.annual * 100 };

export async function startCheckout(user: { id: string; email: string }, period: "monthly" | "annual") {
  const res = await fetch("https://pay.example/v1/checkout", {
    method: "POST",
    headers: { authorization: `Bearer ${KEY}` },
    body: JSON.stringify({ email: user.email, amount: PRICE[period], interval: period, ref: user.id }),
  });
  return (await res.json()).url as string;
}

// Called by the provider's webhook.
export async function onPaid(userId: string, period: "monthly" | "annual", until: Date) {
  await db.insertInto("subscriptions").values({ userId, period, until }).execute();
  await db.updateTable("users").set({ plan: "plus" }).where("id", "=", userId).execute();
}

export async function cancelPlus(userId: string) {
  await db.updateTable("subscriptions").set({ cancelled: true }).where("userId", "=", userId).execute();
}
TS

cat > app/src/lib/analytics.ts <<'TS'
// Every event the app sends. Add a name here before using it.
export type EventName =
  | "signup_completed"
  | "take_finished"
  | "score_shown"
  | "checkout_started";

export function track(name: EventName, props: Record<string, unknown>) {
  navigator.sendBeacon?.("/api/e", JSON.stringify({ name, props, at: Date.now() }));
}
TS

cat > app/src/lib/db/schema.ts <<'TS'
import { Kysely } from "kysely";

export interface Tables {
  users: { id: string; email: string; plan: "free" | "plus"; tz: string; createdAt: Date };
  sign_in_tokens: { email: string; token: string; expiresAt: Date };
  takes: { id: string; userId: string; kind: "riff" | "chords" | "section"; seconds: number; findings: string; recordedAt: Date };
  subscriptions: { userId: string; period: "monthly" | "annual"; until: Date; cancelled: boolean };
  events: { name: string; props: string; at: Date };
}

export const db = new Kysely<Tables>({ dialect: undefined as never });
TS

cat > app/src/lib/db/takes.ts <<'TS'
import { db } from "./schema";

export async function saveTake(userId: string, result: { seconds: number; findings: unknown[] }) {
  const id = crypto.randomUUID();
  await db.insertInto("takes").values({ id, userId, kind: "riff", seconds: result.seconds, findings: JSON.stringify(result.findings), recordedAt: new Date() }).execute();
  return { id };
}

export async function loadTake(id: string, userId: string) {
  const row = await db.selectFrom("takes").selectAll().where("id", "=", id).where("userId", "=", userId).executeTakeFirstOrThrow();
  return { ...row, findings: JSON.parse(row.findings) };
}

export async function listTakes(userId: string, days: number | null) {
  let q = db.selectFrom("takes").selectAll().where("userId", "=", userId).orderBy("recordedAt", "desc");
  if (days) q = q.where("recordedAt", ">", new Date(Date.now() - days * 86_400_000));
  return (await q.execute()).map((r) => ({ ...r, findings: JSON.parse(r.findings) }));
}

export async function countTakesSince(userId: string, since: Date) {
  const rows = await db.selectFrom("takes").select("id").where("userId", "=", userId).where("recordedAt", ">", since).execute();
  return rows.length;
}

export function startOfWeek(tz: string) {
  const d = new Date(new Date().toLocaleString("en-US", { timeZone: tz }));
  d.setDate(d.getDate() - ((d.getDay() + 6) % 7));
  d.setHours(0, 0, 0, 0);
  return d;
}
TS

cat > app/src/components/Nav.tsx <<'TS'
export function Nav() {
  return (
    <nav>
      <a href="/">Fretwise</a>
      <a href="/practice">Practise</a>
      <a href="/history">Past takes</a>
      <a href="/pricing">Plans</a>
      <a href="/account">Account</a>
    </nav>
  );
}
TS

cat > app/src/components/TakeRecorder.tsx <<'TS'
import { capture } from "../lib/audio/capture";

export function TakeRecorder({ userId }: { userId: string }) {
  let session: Awaited<ReturnType<typeof capture>> | null = null;

  async function start() {
    session = await capture();
  }

  async function stop() {
    const audio = await session!.stop();
    const res = await fetch("/api/analyze", { method: "POST", body: audio });
    const { takeId, tooShort } = await res.json();
    if (tooShort) return alert("Play a little longer, at least 45 seconds.");
    location.href = `/take/${takeId}`;
  }

  return (
    <div>
      <button onClick={start}>Record</button>
      <button onClick={stop}>Stop</button>
    </div>
  );
}
TS

cat > app/src/components/FeedbackCard.tsx <<'TS'
import type { Finding } from "../lib/scoring";

export function FeedbackCard({ finding }: { finding: Finding }) {
  return (
    <article>
      <p>{finding.sentence}</p>
      <p class="small">Bar {finding.bar}</p>
    </article>
  );
}
TS

# ---------------------------------------------------------------- tasks (before launch only)

if [ "$STAGE" != "live" ]; then
cat > tasks.md <<'MD'
# Fretwise tasks

Open tasks, in the order they were written down. `[launch-gate]` means it has to be closed before
the public launch. `[owner]` means only the owner can do it.

## Open

- [ ] T-001 [launch-gate] [owner] Verify identity with the payment provider (passport and proof of address)
- [ ] T-002 [launch-gate] Switch checkout from test keys to live keys (needs T-001)
- [ ] T-003 Tuner check before a take
- [ ] T-004 [launch-gate] Terms and privacy pages (drafts exist)
- [ ] T-005 [launch-gate] Translate the home page into Spanish, German, French and Portuguese
- [ ] T-006 Song library: first 20 songs with hard sections marked
- [ ] T-007 [launch-gate] [owner] Decide the refund rule and write the refund page
- [ ] T-008 [launch-gate] Help screen for the microphone prompt in Safari on iPhone
- [ ] T-009 Streak counter on the history page
- [ ] T-010 [launch-gate] Press kit page with logo files and screenshots
- [ ] T-011 [launch-gate] Show "takes left this week" on the practice screen
- [ ] T-012 Events for "take started" and "microphone refused"
- [ ] T-013 [launch-gate] Status page
- [ ] T-014 [launch-gate] [owner] Sign the data processing terms with the audio analysis provider
- [ ] T-015 Share a before-and-after clip of two takes (idea)
- [ ] T-016 [launch-gate] Help centre with 20 articles
- [ ] T-017 [launch-gate] Resend button when the sign-in link has expired
- [ ] T-018 Metronome overlay on the practice screen
- [ ] T-019 [launch-gate] Dark mode
- [ ] T-020 [owner] Reply to the two people who sent feedback
- [ ] T-021 [launch-gate] Annual plan in live checkout (needs T-002)
- [ ] T-022 Referral: give a month, get a month (idea)
- [ ] T-023 [launch-gate] [owner] Record the 90-second demo video
- [ ] T-024 [launch-gate] Delete-my-account button
- [ ] T-025 Teacher view of a student's takes
- [ ] T-026 [launch-gate] Cookie banner for visitors from the EU
- [ ] T-027 Slow-down playback at 60% as well as 75% and 50%
- [ ] T-028 Receipts by email with a field for a tax number
- [ ] T-029 Reminder email two days after a first take
- [ ] T-030 [launch-gate] Error tracking switched on in production
- [ ] T-031 Founding-member price for the first 100 payers (idea)
- [ ] T-032 [launch-gate] Nightly database backup, and one tested restore
- [ ] T-033 [launch-gate] Onboarding email sequence, five emails
- [ ] T-034 iPhone wrapper for the home screen
- [ ] T-035 [launch-gate] [owner] Move the domain into the company account
- [ ] T-036 Latency calibration for Bluetooth headphones
- [ ] T-037 [launch-gate] Rate limit on the analyze endpoint
- [ ] T-038 Social preview image for every page
- [ ] T-039 Bandmate invite, with a band plan (idea)
- [ ] T-040 [launch-gate] Load test: 500 takes at the same time
- [ ] T-041 Left-handed chord diagrams
- [ ] T-042 [launch-gate] Accessibility pass on the practice and feedback screens
- [ ] T-043 [launch-gate] [owner] Open the support inbox and write the first five saved replies
- [ ] T-044 Chord-change drill generator
- [ ] T-045 [launch-gate] Pricing page checked against kb/pricing/pricing.md
- [ ] T-046 Export past takes as a CSV file
- [ ] T-047 [launch-gate] [owner] Ask three forum moderators for permission to post
- [ ] T-048 Set up the search ads test (decision 2026-11-12)
- [ ] T-049 [launch-gate] Write search pages 7 to 40
- [ ] T-050 [owner] Decide whether teachers get a free account
- [ ] T-051 [launch-gate] Tax settings with the payment provider (needs T-001)
- [ ] T-052 Admin page listing users and takes
- [ ] T-053 [launch-gate] [owner] Final check of the two prices before they go live
- [ ] T-054 Thumbs up or down on each fix
- [ ] T-055 Favicon, app icon and page titles
- [ ] T-056 Podcast pitch list
- [ ] T-057 Email footer with a postal address and unsubscribe link
- [ ] T-058 Move scoring weights into a config file
- [ ] T-059 Unit tests for the timing drift detector
- [ ] T-060 Remove unused audio samples from the public folder

## Done

- [x] Sign-in by email link
- [x] Practice screen with three kinds of take
- [x] Three detectors behind one analysis endpoint
- [x] Feedback screen, one fix on Free and two on Plus
- [x] History page
- [x] Plans and checkout in test mode
- [x] Weekly practice plan for Plus
- [x] Six search pages
MD
fi
