#!/usr/bin/env bash
# Qwertymill: an invented touch-typing trainer. Writes a ticket, a small knowledge base and the
# second revision of a PRD for two-minute typing exercises and the nudges toward them.
set -euo pipefail

mkdir -p docs/product docs/tickets kb/product

# ---------------------------------------------------------------- ticket
cat > docs/tickets/QM-158.md <<'MD'
# QM-158 Two-minute typing exercises, and steer typists into them

Kind: feature · Priority: high · Raised by: Odile (owner) · State: PRD being written

Typing exercises that take two minutes apiece. A typist runs one solo, in the days between tests.

What steers them there is the analysis of their test keystrokes: when the same key or letter
pair keeps getting missed test after test, the app points them at the exercise for it.

To show the kind of thing: a live exercise. Typist types a line, and the key they miss lights
up on screen as they type. No waiting, they spot it and go again.

Has to cost next to nothing and stay dead simple. Don't add a section to the app; home and the
after-test summary are where it sits.

Start with a PRD: which exercises, where and when the nudge shows, how many times, what tells
us it's working.
MD

# ---------------------------------------------------------------- knowledge base
cat > kb/product/overview.md <<'MD'
# Qwertymill: product overview

Qwertymill is a touch-typing trainer for adults who type at work. A typist books 15-minute
timed tests, each reviewed by a human coach. Every test's keystrokes are logged with the
typist's consent.

After a test the app prepares an after-test summary: what was typed, the pace, the coach's
notes, and a "Keys" block produced by the test analysis. The test analysis reads the typist's
keystroke log and marks target keys and letter pairs that were missed.

## Surfaces

- **Home.** The next booked test, the last summary, and at most one card under them.
- **Tests.** Booking, the test screen, past tests.
- **Summary.** One per test. Sections: Typed, Pace, Coach notes, Keys.
- **Profile.** Plan, notification settings, consent.

There is no practice section. Between tests the typist has the summary and nothing to do.

## Who uses it

Adults, most of them paying for themselves, most of them on a work laptop. They take one or
two tests a week. They open the app to book, to take a test and to read the summary afterwards.

## Team

Odile owns the product. Coaches are contractors and see a pre-test brief for each typist.
The content team is two people; they write test material and can write short passages.
MD

cat > kb/product/pricing.md <<'MD'
# Plans

| | Free | Plus |
|---|---|---|
| Tests | pay per test | pay per test, 10% off |
| After-test summary | yes | yes |
| Test analysis ("Keys" block) | yes | yes |
| Summary history | last 5 tests | all |
| Exercises (planned, QM-158) | 3 runs a day | no limit |

Plus is a monthly subscription. The free plan is not a trial and does not expire.
The exercise limit exists because each scored take has a cost; it is not meant as a sales lever.
MD

cat > kb/product/design-principles.md <<'MD'
# Design principles

These hold for every surface. When a design breaks one, say which and why before it is built.

## 1. The test is the product

Everything outside the coached test exists to make the next test better. If a feature competes
with tests for the typist's time or attention, it loses.

## 2. Calm, no gimmicks

The app should feel like a good notebook. No confetti, no mascots, no badges, no chimes on
success. A typist who opens the app tired at the end of the day should not be performed at.

## 3. No streaks for now

We do not count days in a row and we do not show a number that goes back to zero. We may come
back to this when we know what a healthy rhythm between tests looks like. Until then, no.

## 4. The typist decides what is a problem

We point at things we see in the keystrokes. The typist decides whether they matter. A typist
can always say "this isn't a problem for me" and we stop bringing it up. An unusual fingering
is not a defect.

## 5. Plain words

Write the way a good coach would put it to an adult. No exclamation marks, no "Oops", no "Awesome".
Say what happened and what the typist can do next.

## 6. Their own keystrokes, not a grade

Where we can, we replay the typist's own keystrokes instead of showing a score. Adults
believe what they watch their own hands do. Letter grades and percentages are not used for
exercises.

## 7. One thing per screen

Each screen has one job and one primary action. If a card needs a second paragraph, it is
doing two jobs.

## 8. Coaches are people

We never put words in a coach's mouth and never imitate one. Anything generated is shown as
coming from the app.

## 9. Hands on the keys

Most use happens at a work computer, between tasks. Every flow must work from the keyboard
alone, without reaching for the mouse.

## 10. Quiet by default

Notifications are off until the typist turns them on, except for test reminders. We send
what the typist asked for and nothing else.

## 11. Cheap first

Prefer what we can build from what already exists: the keystroke logs, the test analysis, the
summary. A new system needs a reason an existing one cannot give.

## 12. Accessible

Text scales. Colour is never the only signal. Everything that moves has a still form.
MD

# ---------------------------------------------------------------- PRD
PRD=docs/product/prd-exercises-and-nudges.md

cat > "$PRD" <<'MD'
# PRD: Two-minute typing exercises and the nudges toward them

Ticket: QM-158 · Revision 2 · Status: draft for review · Author: PRD sub-thread

## 1. Summary

Typists take one or two tests a week and have nothing to do in the app between them. The
test analysis already sees which keys a typist keeps missing, and today that knowledge
ends as a line in the after-test summary.

This PRD adds seven exercises of two minutes each that a typist does alone, and a small set
of nudges that send the typist to the exercise that fits the key they keep missing. There
is no new section in the app: the exercises open from the after-test summary and from a card
on home.

The work is cut into three slices (section 8). Slice 1 is three exercises and the nudges
needed to reach them.

## 2. Background

QM-158 asks for two-minute typing exercises a typist does alone between tests, and for
the app to send typists to them based on what the test analysis finds in their keystrokes. It
asks for them to cost next to nothing and stay dead simple, with no new section in the app.

What exists today:

- The test analysis runs on every logged test and marks misses of target keys in the
  typist's keystroke log.
- The after-test summary has a "Keys" block that lists up to three keys with one example
  each, replayed from the test.
- Home shows the next test, the last summary and room for one card.
- Coaches see a pre-test brief per typist.

What does not exist: anything the typist can do about a key outside a test, and any
memory in the app of what the typist did about it.

## 3. Goals and non-goals

Goals:

1. A typist who keeps missing a key can work on it alone, in two minutes, at their own desk.
2. The app recommends the exercise that fits the key, at a moment when the typist can do it.
3. The typist and the coach can both see whether the work between tests changed anything.
4. The whole thing is built from what exists: keystroke logs, the test analysis, the summary.

Non-goals:

- A practice section, a course, levels or a curriculum.
- Exercises for raw speed or for shortcuts.
- Coach-assigned homework (slice 3 looks at it; it is not designed here).
- Changing how the test analysis detects misses.
- Anything in the phone app; this is desktop only for now.

## 4. Situations

The exercises and nudges are written for these moments, not for typist types.

| # | Situation |
|---|---|
| S1 | A typist reads the summary at their desk right after a test, sees the same key listed again, and has ten minutes before the next meeting. |
| S2 | A typist opens the app the next morning to check the time of the next test, coffee in hand, with two minutes before stand-up. |
| S3 | A typist has a long report due in three days and wants one letter pair to stop tripping them up, practising at their desk over lunch. |
| S4 | A typist who has run an exercise several times wonders whether it is doing anything, the evening before the next test. |
| S5 | A typist on the free plan runs an exercise twice in a row because the second take felt close. |

Each exercise below says which situations it is built for.

## 5. Exercises

### 5.0 Common frame

Every exercise shares one frame so that a typist who has done one knows how all of them work.

- **Length.** Two minutes or less, including the end screen. Three takes.
- **Entry.** From a card (section 6). There is no exercise list in slices 1 and 2.
- **Keyboard.** A hardware keyboard is required. Its layout is asked for at the first take,
  not before.
- **Scoring.** Each take is logged and scored after the take by the test analysis, the
  same one that runs on tests. A scored take is what a "run" on the free plan pays for.
- **End screen.** The three takes with the typist's own keystroke replay, one line about the
  change from take 1 to take 3, and the actions "Run again" and "Done".
- **No grade.** No percentage, no stars, no pass or fail.
- **Offline.** Not supported; scoring needs the network.
- **Run.** One pass through the three takes. A run that is abandoned before take 3 is not
  stored.

### 5.1 E1 — Catch it (lead exercise)

**Goal.** The typist learns to feel their own recurring miss while they are typing. A
miss a typist cannot feel in their own fingers is a miss they cannot fix.
**Target keys.** Whichever key or letter pair the test analysis marks as recurring (6.2).
Launch set: "th" (swapped, or with the h dropped), m and n, v and b, doubled letters.
**Built for.** S1, S3.
**Slice.** 1.

Flow:

1. The screen shows a two-line passage of about 20 words that is rich in the target key.
   The target letters are not marked.
2. Take 1: the typist types the passage. What they type is not shown and Backspace is off.
   Each time they feel themselves miss the target key, they tap the Tab key. Each tap leaves a
   small mark on a timeline under the passage.
3. Replay: the take plays back keystroke by keystroke. The typist's taps are shown on the
   timeline beside the places the analysis marked as misses once the take was over. The typist
   sees which misses they caught, which they did not, and which taps had no miss under them.
4. Takes 2 and 3: the same passage, the same tapping, a replay after each.
5. End screen: caught against missed for each take ("You caught 3 of 7, then 5 of 6") and the
   three replays.

**Why the typist taps.** The skill we want outside the app is self-monitoring: noticing the
slip in the middle of a real sentence, in a test or at work, when the eyes are on the source
document and nothing is there to point at it. Tapping turns that noticing into an action we
can see. An exercise in which the app does the noticing trains the typist to wait for the app.
With the tap, the first take already tells the typist something no score can: whether they
feel the miss at all. A typist who taps zero times against seven detected misses has a
noticing problem before a finger one, and the next two takes are typed differently because of
it.

It is also the cheapest version that works. Scoring happens once per take, after the take, on
the keystroke log, with the analysis the tests already use. Nothing has to run while the typist
is typing, so there is no key-by-key scoring to build, no latency budget and nothing new in
the client. The replay then does the teaching: the typist watches each miss with their own tap,
or the lack of one, beside it. We expect the replay to be the moment typists remember and the
reason they run the exercise again.

**Content source.** Stock passages, 12 per target key, written by the content team. No
typist content.
**What is measured.** Taps per take; detected misses per take; caught (a tap within 1.5 s
after a detected miss); taps with no miss. Stored per run so that the trend in "caught" can be
shown later (N-8).

States:

| State | What the typist sees |
|---|---|
| First run | One line above take 1: "Type it blind. Tap Tab when you feel yourself miss the key." |
| Repeat run | Starts at take 1. A new passage for the same key. |
| No taps at all | The replay still runs. The end screen says "You didn't tap. Here is where the key slipped." |
| Taps everywhere | More than 20 taps in a take are shown but not counted as caught. |
| Layout not confirmed | The layout question once; after that a line with a link to settings. |
| Text pasted in | The take is kept but not scored, and the screen says so. |
| Interrupted | Leaving mid-run discards the run. It does not use a free run (6.5). |

Copy:

| Where | Text |
|---|---|
| Title | Catch it |
| Before take 1 | Type it blind. Tap Tab when you feel yourself miss the key. |
| Replay | Your taps are above the line. What we found is below it. |
| After take 3 | You caught {a} of {b}, then {c} of {d}. |

MD

# Exercises E2 to E7 share one layout. Arguments: section, id, name, goal, keys, built for,
# slice, step 1, step 2, step 3, content source, what is measured, first-run line.
ex() {
  printf '### 5.%s %s — %s\n\n' "$1" "$2" "$3"
  printf '**Goal.** %s\n' "$4"
  printf '**Target keys.** %s\n' "$5"
  printf '**Built for.** %s\n' "$6"
  printf '**Slice.** %s\n\n' "$7"
  printf 'Flow:\n\n'
  printf '1. %s\n' "$8"
  printf '2. %s\n' "$9"
  printf '3. %s\n' "${10}"
  printf '4. End screen: the three takes with the typist'"'"'s own keystroke replay and one line about the\n   change from take 1 to take 3.\n\n'
  printf '**Content source.** %s\n' "${11}"
  printf '**What is measured.** %s\n\n' "${12}"
  printf 'States:\n\n'
  printf '| State | What the typist sees |\n|---|---|\n'
  printf '| First run | One line above take 1: "%s" |\n' "${13}"
  printf '| Repeat run | Starts at take 1 with new material for the same key. |\n'
  printf '| Layout not confirmed | The layout question once; after that a line with a link to settings. |\n'
  printf '| Text pasted in | The take is kept but not scored, and the screen says so. |\n'
  printf '| Nothing typed | "Nothing was typed in that take." Trying again does not use up a take. |\n'
  printf '| Interrupted | Leaving mid-run discards the run. It does not use a free run (6.5). |\n\n'
  printf 'Copy:\n\n'
  printf '| Where | Text |\n|---|---|\n'
  printf '| Title | %s |\n' "$3"
  printf '| Before take 1 | %s |\n' "${13}"
  printf '| After take 3 | Take 3 against take 1: {change}. |\n\n'
}

{
ex 2 E2 "Pair it" \
  "The typist feels and produces the difference between two words that differ only in the target keys." \
  "m and n, v and b, i and o." \
  "S2, S3." "1" \
  "The screen shows a pair such as \"moon\" and \"noon\". The app shows once which finger takes each key." \
  "Take 1: the typist types each word of six pairs, one pair at a time." \
  "Takes 2 and 3: the same six pairs in a new order. After each take the typist can replay any pair." \
  "Stock word pairs, 30 per key contrast, from the content team's list." \
  "Per pair, whether both words came out as written; pairs typed clean per take." \
  "Type both words. Keep the two keys apart."

ex 3 E3 "Shadow a line" \
  "The typist matches the rhythm and the target key of a model typing of a sentence by typing along with it." \
  "Any recurring key; best for doubled letters and the last letter before a space." \
  "S1." "2" \
  "The app replays a model typing of a sentence of eight to twelve words: a highlight moves through the text and a ghost line fills in under it." \
  "Take 1: the typist types along with the ghost line. Take 2: the ghost line is fainter." \
  "Take 3: the ghost line is gone and only the highlight moves. The typist types alone." \
  "Stock sentences typed once by a staff typist and kept as the model, 20 per key. Not a coach's typing (principle 8)." \
  "Misses of the target key per take; whether take 3 (alone) keeps what take 1 (with the model) had." \
  "Type along with the ghost line. It fades each time."

ex 4 E4 "Slow, then full" \
  "The typist gets the key right at a slow pace and keeps it when the pace returns to normal." \
  "Doubled letters, \"th\", m and n." \
  "S2, S3." "1" \
  "The screen shows one phrase of five to seven words and a pace bar that moves through it slowly." \
  "Take 1: the typist types the phrase following the slow pace bar. Take 2: the bar moves faster." \
  "Take 3: no bar. The typist types the phrase at their own working pace." \
  "Stock phrases, 25 per key, from the content team." \
  "Misses of the target key per take; duration of each take." \
  "Type it slowly with the bar. Then faster. Then on your own."

ex 5 E5 "Land the capital" \
  "The typist presses Shift early enough that the capital lands on the letter it belongs to." \
  "Not a key: Shift timing. Recommended when the analysis marks late Shift as recurring." \
  "S3." "2" \
  "The screen shows a short line with its capitals marked, such as \"Send it to Nadia in Oslo\"." \
  "Take 1: the typist types the line with each capital on its letter." \
  "Takes 2 and 3: the same line with other names, so the capitals fall under other fingers." \
  "Stock lines and name sets, 15, from the content team." \
  "Whether each capital in each take landed on the marked letter." \
  "Type the line. Land each capital."

ex 6 E6 "Finish the word" \
  "The typist finishes each word before the space: the last letter first, then the space bar." \
  "The last letter before a space, doubled letters at the end of a word." \
  "S1, S2." "2" \
  "The screen shows six short sentences built from words with the target ending." \
  "Take 1: the typist types all six. The last letter of each word is underlined." \
  "Takes 2 and 3: the same sentences without the underline." \
  "Stock sentences, 40 per ending, from the content team." \
  "Endings dropped or swapped with the space per take." \
  "Type each sentence. Finish every word before the space."

ex 7 E7 "One burst" \
  "The typist types a common ending as one movement instead of key by key." \
  "Common endings broken by a pause or a slip: -tion, -ment, -ing." \
  "S3." "3" \
  "The screen shows a phrase with burst marks over its endings, such as \"mention the shipment\"." \
  "Take 1: the typist types the phrase, making each marked ending one burst." \
  "Takes 2 and 3: longer phrases built from the first one." \
  "Stock phrases, 20, from the content team." \
  "Pauses inside marked endings per take; duration of each take." \
  "Type it in bursts. Let each ending run as one."
} >> "$PRD"

cat >> "$PRD" <<'MD'
### 5.8 What the exercises have in common, and what they do not

All seven use stock material. None uses the typist's own test text as content; the
test's keystroke log decides which exercise is recommended, not what is in it.

| | E1 | E2 | E3 | E4 | E5 | E6 | E7 |
|---|---|---|---|---|---|---|---|
| Typist types without a model in take 3 | yes | yes | yes | yes | yes | yes | yes |
| A visual aid is present in take 1 | timeline | no | moving highlight | pace bar | marked capitals | underline | burst marks |
| The aid is gone by take 3 | no | n/a | no | yes | no | yes | no |
| Uses a replay or a model | replay | yes | yes | no | no | no | no |
| Takes run back to back, nothing to watch | no | no | no | yes | yes | yes | yes |

## 6. Nudges

A nudge is any place where the app suggests an exercise. The typist never has to act on one.

### 6.1 Surfaces

| ID | Surface | When it appears | What it is |
|---|---|---|---|
| N-1 | After-test summary, Keys block | When the summary is ready, if a key is recurring (6.2) | One card under the Keys block for the top recurring key, with the exercise for it |
| N-2 | Home, card slot | From the morning after a test with a recurring key, until the exercise is run or the card is dismissed | A card for one exercise (copy in 6.4) |
| N-3 | Exercise end screen | After every run | "Run again", and a second suggestion if another key is recurring |
| N-4 | Push notification | 18:00 local time on the day after the test, if N-2 has not been opened | One push, only for typists who turned exercise notifications on |
| N-5 | Free-runs counter | On N-2 and N-3 for typists on the free plan | See 6.5 |
| N-6 | Coach's pre-test brief | Before each test | One line listing the exercises the typist ran since the last test |
| N-7 | Progress card, negative | See 6.6 | Replaces N-2 |
| N-8 | Progress line, positive | See 6.6 | A line in the summary and on the end screen |

### 6.2 How "recurring" is decided

For each test the analysis produces, per target key, a miss rate: misses per 100 words the
typist typed.

A key is **recurring** when its miss rate is over the typist's band in at least 3 of the
last 5 analysed tests. A key stops being recurring when it has been inside the band for 3
tests in a row.

- If more than one key is recurring, the one with the highest miss rate is recommended first.
- A typist with fewer than 3 analysed tests gets no nudges. The Keys block still appears.
- A test with less than 4 minutes of typing is not counted.
- The exercise recommended for a key is fixed by the table below; when two are listed, the
  first one the typist has not run yet is used.

| Recurring key | Exercise |
|---|---|
| "th" | E1, then E4 |
| m and n | E2, then E1 |
| v and b | E2, then E1 |
| Doubled letters | E4, then E6 |
| Last letter before a space | E6 |
| Late Shift on capitals | E5 |
| Broken endings | E7 |

### 6.3 Caps and cool-downs

| ID | Rule |
|---|---|
| C-1 | At most one exercise card on home at any time. |
| C-2 | At most one push per test, and never on two days in a row. |
| C-3 | The same key is recommended at most 3 times in a week, counting all surfaces. |
| C-4 | Dismissal: the secondary action on N-1 and N-2 removes the card and suppresses every card and push for that key for 14 days. No confirmation step. |
| C-5 | After the suppression window the key re-enters rule 6.2 as if it had never been dismissed. |
| C-6 | No nudge in the 2 hours before a booked test. |
| C-7 | No nudge between 21:00 and 08:00 local time. |

### 6.4 Copy

| Surface | Element | Text |
|---|---|---|
| N-1 | Title | A key to work on: {key} |
| N-1 | Body | It came up in {n} of your last 5 tests. |
| N-1 | Primary action | Try a 2-minute exercise |
| N-1 | Secondary action | Not now |
| N-2 | Title | Today's exercise |
| N-2 | Body | {exercise name} · 2 min · for your {key} |
| N-2 | Primary action | Start |
| N-2 | Secondary action | Not now |
| N-2 | Footer, free plan | {k} of 3 free runs left today |
| N-3 | Primary action | Run again |
| N-3 | Secondary action | Done |
| N-3 | Footer, free plan | {k} of 3 free runs left today |
| N-4 | Push | Your 2-minute exercise for {key} is ready. |
| N-7 | Title | This exercise isn't helping yet |
| N-7 | Body | Your {key} hasn't changed after {n} runs. Try {other exercise}, or raise it with your coach. |
| N-7 | Primary action | Try {other exercise} |
| N-8 | Line | Your {key} is down since you started {exercise name}. |

### 6.5 Free plan

Typists on the free plan have 3 exercise runs a day (see the plans page in the knowledge
base). The counter N-5 shows what is left on the home card and on the end screen from the
first run of the day, for example "2 of 3 free runs left today".

- At 0 the primary action on N-2 and N-3 becomes "See Plus". The card stays in place.
- The counter resets at local midnight.
- An abandoned run does not use a free run.
- Plus typists never see the counter.

### 6.6 Progress messages

**N-7, negative.** When a typist has run the same exercise for the same key 6 times and the
key's miss rate in tests has not dropped, N-2 is replaced by N-7. It names another exercise
for the same key from the table in 6.2, or the coach when there is none. We would rather say
so than let a typist keep running something that does nothing for them.

**N-8, positive.** When the key's miss rate in tests has been below where it stood at the
typist's first run of the exercise, for two tests in a row, one line appears under the
Keys block of the summary and on the exercise end screen. N-8 needs the per-run history and
the join between runs and test miss rates (7.3).

### 6.7 Edge cases

| Case | Behaviour |
|---|---|
| Two keys recurring | N-1 and N-2 show the higher one. N-3 offers the other after a run. |
| The typist ran the exercise from N-1 already | N-2 does not appear for that test. |
| The typist changes coach | Nothing changes; the rule in 6.2 is per typist. |
| A test is not logged (no consent) | The test is not analysed and does not count toward the 5. |
| The typist turns exercise notifications off | N-4 stops. N-1 and N-2 are not notifications and continue. |
| The typist has no test booked | N-2 still appears after the last test's summary. |
| The typist is mid-test when N-4 is due | The push is skipped, not delayed. |
| Free runs are at 0 when N-2 appears | N-2 appears with "See Plus" as the primary action. |
| The recurring key has no exercise in the current slice | No nudge for that key. |
| The typist dismissed a key and then starts its exercise from N-3 | Allowed. The suppression in C-4 stays. |

## 7. Measurement

### 7.1 Events

| Event | Fired when | Properties |
|---|---|---|
| nudge_shown | A nudge surface is rendered | nudge_id, key, exercise_id, plan |
| nudge_started | The primary action is used | nudge_id, key, exercise_id |
| nudge_dismissed | The secondary action is used | nudge_id, key |
| push_sent | N-4 is sent | key, exercise_id |
| push_opened | N-4 is opened | key, exercise_id |
| ex_started | Take 1 screen is shown | exercise_id, key, source, plan |
| ex_take_scored | A take has been scored | exercise_id, take, misses, duration_s |
| ex_completed | The end screen is shown | exercise_id, key, run_number |
| ex_abandoned | The typist leaves before take 3 | exercise_id, take |
| ex_run_again | "Run again" is used | exercise_id, run_number |
| counter_shown | N-5 is rendered | runs_left |
| counter_zero | The primary action shows "See Plus" | exercise_id |
| plus_viewed | The Plus page opens from an exercise surface | source |
| progress_shown | N-7 or N-8 is rendered | nudge_id, key, exercise_id, runs |

MD

# One metrics row per exercise.
{
  printf '### 7.2 Per-exercise measures\n\n'
  printf '| Exercise | Started from | Completion | Repeat | Effect in tests |\n|---|---|---|---|---|\n'
  for e in "E1 Catch it" "E2 Pair it" "E3 Shadow a line" "E4 Slow, then full" "E5 Land the capital" "E6 Finish the word" "E7 One burst"; do
    printf '| %s | nudge_started by nudge_id | ex_completed over ex_started | runs per typist in the 7 days after the first run | change in the test miss rate of the key it was recommended for |\n' "$e"
  done
  printf '\n'
} >> "$PRD"

cat >> "$PRD" <<'MD'
### 7.3 Definitions

- **Run.** One pass through three scored takes.
- **Test miss rate.** Misses of the target key per minute of typing in a test,
  from the test analysis. This is the number N-7 and N-8 compare before and after.
- **Exercise miss count.** Misses of the target key in one take. Not comparable across
  exercises, because the material differs.
- **Run history.** One stored row per run: typist, exercise, key, the three takes' measures,
  time. Built in slice 2.
- **Join.** For each typist and key, the run history lined up with the test miss rates
  before and after each run. Built in slice 2.

### 7.4 What we will look at

1. Of typists shown N-1, how many start an exercise the same day.
2. Of typists shown N-2, how many start, how many dismiss, how many do neither.
3. How many typists run an exercise more than once in a week.
4. For typists who ran an exercise for a key at least 3 times: the test miss rate for
   that key in the two tests after, against the two tests before.
5. How many free-plan typists reach 0 runs, and how many of them open the Plus page.

### 7.5 What would make us stop

- Typists who get nudges book fewer tests than those who do not.
- Coaches report that typists arrive having drilled a key in a way the coach has to undo.
- More typists dismiss N-2 than start from it for four weeks in a row.

## 8. Phases

| Slice | Exercises | Nudges | Caps | Other |
|---|---|---|---|---|
| 1 | E1, E2, E4 | N-1, N-2, N-3, N-5, N-7 | C-1, C-3, C-4, C-5, C-7 | Events in 7.1 except push and progress for N-8; stock material for three exercises |
| 2 | E3, E5, E6 | N-4, N-6, N-8 | C-2, C-6 | Run history; the join in 7.3; exercise notification setting in Profile |
| 3 | E7 | none new | none new | Coach-assigned exercises (to be designed); rotation of stock material |

Slice 1 is the smallest thing a typist can use end to end: a key is recurring, a card says
so, the typist runs an exercise and can run it again. Slice 2 adds what needs new storage.
Slice 3 is what we are least sure of.

### 8.1 Slice 1 in order

1. Stock material for E1, E2, E4 (content team).
2. The common frame (5.0) and the three exercises.
3. The recurring rule (6.2) as a job that runs after each test analysis.
4. N-1 in the summary, then N-2 on home with caps C-1, C-3, C-4, C-5, C-7.
5. The free-runs counter N-5 and the "See Plus" state.
6. N-7.
7. Events.

### 8.2 Dependencies

- The test analysis must expose per-key miss rates per test through an internal endpoint.
- The content team needs two weeks for the slice 1 material.
- Scoring a take outside a test uses the same analysis with a shorter input; the analysis
  team has confirmed this works for inputs over 3 seconds.

## 9. Risks

| Risk | Why it matters | What we do |
|---|---|---|
| Scoring short takes is less reliable than scoring tests | A typist told they missed a key they hit correctly stops trusting the app | Show the typist's own keystrokes next to every marked miss so they can judge |
| Typists practise instead of booking | Tests are the product | Stop rule in 7.5; N-6 keeps the coach in the loop |
| Stock passages feel like school | Adults at work do not want copying drills | Passages are written around work situations |
| The free limit reads as a paywall | The exercises are new and unproven | The limit is 3 runs a day, which covers a normal session |
| Too many cards | Home has one slot | C-1 |
| Coaches disagree with the analysis | The coach's judgement comes first | N-6 lists runs, not results; coaches can tell us a key is wrongly flagged |

## 10. Open questions

1. Should E1 show the detected misses during the replay only, or also on the end screen as a
   list of words?
2. Is 18:00 the right time for N-4, or should it follow the time of the typist's last test?
3. Should N-6 show the coach only that the typist ran exercises, or also the takes?
4. How many stock passages per key are enough before a typist sees a repeat?
5. Does "Run again" use a new passage or the same one? (5.1 says new for E1; the others say
   new material.)
6. Should Plus typists see anything in place of the counter?
7. Can the content team keep up with seven exercises' worth of material?
8. Do we need a setting for exercise notifications in slice 1, given that N-4 is in slice 2?
9. What do we show a typist whose recurring key has no exercise yet?

## 11. Revision notes

Revision 2 (this one):

- Split the nudge copy into its own table (6.4) and gave every surface and cap an ID.
- Added the edge-case table (6.7) and the per-exercise states.
- Added E7 and moved it to slice 3.
- Added the stop rules (7.5).
- Reworded the exercise goals as what the typist can do afterwards.

Revision 1:

- First draft: six exercises, nudges described in prose, one phase.

## Appendix A. Sample stock material

MD

# Sample passages per key, generated: three per key, so reviewers can see the register.
{
  n=0
  for key in "th" "m and n" "v and b" "doubled letters" "last letter before a space"; do
    printf '### A.%s %s\n\n' "$((n + 1))" "$key"
    for k in 1 2 3; do
      case "$n-$k" in
        0-1) t="I think the third option is worth another thought, though the others thought otherwise." ;;
        0-2) t="Both of these themes run through the report, and neither of them is thin." ;;
        0-3) t="Thanks for the thorough method; that was the thing the team wanted this month." ;;
        1-1) t="The Monday meeting moved to noon; nine members need a new invite." ;;
        1-2) t="Remind marketing that the amended plan names nine main milestones." ;;
        1-3) t="Name the minimum number in the memo and mention the margin in the summary." ;;
        2-1) t="The vendor's bid is above the budget, but it is the best value by a visible margin." ;;
        2-2) t="Both versions of the brief have been verified by the board." ;;
        2-3) t="Move the backup above the live server before November's big batch." ;;
        3-1) t="The committee will address the staffing issue at the next session." ;;
        3-2) t="Attach the bookkeeping summary and tell accounts to settle the difference." ;;
        3-3) t="Success still needs a full process, access for all offices and a little pressure." ;;
        4-1) t="Send the first draft to the client and add the cost at the end." ;;
        4-2) t="Print both lists, sign each sheet and hand them back at noon." ;;
        4-3) t="Mark the last item as paid and move the rest to next month." ;;
      esac
      printf '%s. %s\n' "$k" "$t"
    done
    printf '\n'
    n=$((n + 1))
  done
} >> "$PRD"

cat >> "$PRD" <<'MD'
## Appendix B. Where each nudge can lead

| From | Primary action leads to | Secondary action leads to |
|---|---|---|
| N-1 | Take 1 of the recommended exercise | The summary, with the card removed |
| N-2 | Take 1 of the recommended exercise | Home, with the card removed |
| N-3 | Take 1 of the same exercise with new material | Home |
| N-4 | The home card N-2 | n/a |
| N-7 | Take 1 of the other exercise | n/a |
| N-8 | n/a (a line, not a card) | n/a |

## Appendix C. Glossary

- **Test analysis.** The existing job that marks missed target keys in a test's keystroke log.
- **Keys block.** The existing part of the after-test summary that lists up to three keys.
- **Target key.** A key, letter pair or pattern the analysis can mark: see the table in 6.2.
- **Card slot.** The single position on home, under the last summary, that can hold one card.
- **Take.** One logged attempt inside an exercise.
- **Run.** Three takes.
MD
