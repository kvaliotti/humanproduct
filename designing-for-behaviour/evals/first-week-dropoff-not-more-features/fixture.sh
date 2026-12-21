#!/usr/bin/env bash
# Pluckwell: an invented guitar-learning app. Writes the product overview, onboarding flow and notification plan.
mkdir -p docs

cat > docs/product-overview.md <<'MD'
# Pluckwell: product overview (internal)

Pluckwell teaches adult beginners to play acoustic guitar in ten minutes a day. iOS and Android.
Free for the first 14 days, then £7.99 a month.

## Who uses it

Adults of 25 to 45 who bought or inherited a guitar and never got past the first chords. Most practise
at home in the evening, after work or once the children are in bed. A typical session is 8 to 12
minutes with the phone propped on a table and the guitar on the knee.

## What the app does today

### Home screen

Eleven tiles, in this order:

1. Today's lesson
2. Path map (levels 1 to 40)
3. Streak & XP
4. Tuner
5. Metronome
6. Chord library (140 chords)
7. Song library (60 songs, unlocks at level 6)
8. Duels (play the same riff against another learner, from level 4)
9. Riff's den (Riff the Fox is the mascot; learners dress him with XP)
10. Practice journal
11. Friends feed

Share of day-7 active learners who opened each tile in their first week:

| Tile | Opened by |
|---|---|
| Today's lesson | 100% |
| Tuner | 71% |
| Path map | 44% |
| Song library | 31% |
| Streak & XP | 29% |
| Metronome | 22% |
| Chord library | 12% |
| Practice journal | 6% |
| Duels | 4% |
| Friends feed | 3% |
| Riff's den | 3% |

### Lessons

- Each lesson takes 8 to 12 minutes.
- Lessons 1 and 2 are theory: the parts of the guitar, how to hold it, how to read a chord diagram.
  Video followed by a quiz. The learner does not play.
- Lesson 3 is the first time the learner plays: a two-note riff on the low E string. The app listens
  through the microphone and turns each note green as it is played correctly. Learners who reach it
  rate it 4.8 out of 5, the highest of any lesson.
- One lesson unlocks per day, so lesson 3 is available on day 3 at the earliest.

### Streak

- The streak counts consecutive days with a completed lesson.
- Missing one day resets the streak to 0 and locks the current Path level again. The learner replays
  that level's lessons to get it back.
- XP earned in the current level is removed when the streak breaks.
- The screen after a missed day reads "You broke your 6-day streak. Level 2 is locked again." and has
  one button: "Start over".
- There is no pause, no freeze and no planned day off.

## Numbers (last 90 days)

| Step | Learners | Share of installs |
|---|---|---|
| Installed | 12,400 | 100% |
| Finished onboarding and reached Home | 6,820 | 55% |
| Completed lesson 1 (theory) | 5,330 | 43% |
| Completed lesson 2 (theory) | 3,720 | 30% |
| Completed lesson 3 (first time playing) | 2,600 | 21% |
| Active on day 7 | 1,740 | 14% |
| Active on day 30 | 870 | 7% |

Other figures:

- Median time from install to Home: 9 minutes 40 seconds. Step-by-step numbers are in
  `onboarding-flow.md`.
- Of the 2,600 learners who completed lesson 3, 1,560 (60%) were active on day 7. Of the 9,800 who
  did not, 180 (2%) were.
- 1,150 learners broke a streak in their first 14 days. 890 of them (77%) never opened the app again.
- 6,510 learners allowed notifications. 2,990 of them (46%) had switched all notifications off by day 7.

## Roadmap for next quarter (proposed by the growth team)

Goal: raise day-7 retention from 14% to 25%.

1. **Badges.** 30 collectible badges (first lesson, 7-day streak, night owl, weekend warrior and so on),
   with a new Badges tile on Home.
2. **Weekly leaderboard.** Learners ranked by XP in leagues of 30, with promotion and relegation every
   Sunday.
3. **XP shop.** Spend XP on outfits for Riff and on streak repairs. A streak repair costs 500 XP or
   £0.99.
4. **Daily spin.** A wheel on app open that gives a random XP bonus.
MD

cat > docs/onboarding-flow.md <<'MD'
# Pluckwell: onboarding flow (as shipped, v3.2)

Every new install goes through these screens in this order. Nothing can be skipped. Median time from
the first screen to Home is 9 minutes 40 seconds.

| # | Screen | What the learner does | Reached and completed | Share of installs |
|---|---|---|---|---|
| 1 | Welcome carousel | Swipes through four slides ("Learn in 10 minutes a day", "Meet Riff", "Earn XP", "Play with friends") | 12,400 | 100% |
| 2 | Create account | Email, password, confirm password; or Apple / Google | 11,160 | 90% |
| 3 | Verify email | Types a six-digit code sent by email. No way forward without it | 9,920 | 80% |
| 4 | About you | Age range, reason for learning (six options), days per week, type of guitar | 9,670 | 78% |
| 5 | Skill check | Answers 20 multiple-choice questions on music theory ("What is a fret?", "How many strings does a standard guitar have?") | 8,060 | 65% |
| 6 | Choose your Path | Picks Classic, Pop, Folk or Blues | 7,940 | 64% |
| 7 | Daily goal | Picks 5, 10, 15 or 20 minutes and three reminder times (prefilled 08:00, 13:00, 20:00) | 7,810 | 63% |
| 8 | Notifications | Answers the system permission prompt | 7,690 | 62% |
| 9 | Tuner calibration | Plays each of the six strings so the app can check the microphone. About two minutes | 7,070 | 57% |
| 10 | Free trial | Taps "Start my 14 days". No card needed | 6,940 | 56% |
| 11 | Meet Riff | Names the fox and picks his first outfit | 6,880 | 55% |
| 12 | Home | Sees the eleven tiles. "Today's lesson" is lesson 1 | 6,820 | 55% |

## Notes from the team

- **Skill check (5).** 97% of learners get the same result: "You're a Level 1 Beginner". The result
  changes nothing: everyone starts at lesson 1.
- **Choose your Path (6).** The first 12 lessons are identical in all four Paths.
- **Tuner calibration (9).** Needs the guitar in hand. In an in-app poll, 58% of new learners said
  their guitar was within reach when they installed the app.
- **Home (12).** No tile is highlighted. The learner chooses where to go.
- After onboarding the learner still has two theory lessons before playing anything, and one lesson
  unlocks per day (see the product overview).
MD

cat > docs/notifications.md <<'MD'
# Pluckwell: notification plan (live since March)

## What is sent

| When | Channel | Copy |
|---|---|---|
| 08:00 daily | Push | "Rise and strum! Riff is waiting 🦊" |
| 13:00 daily | Push | "Lunch break = lesson time. Don't let Riff down." |
| 20:00 daily | Push | "Your guitar is gathering dust…" |
| 21:30 if no lesson done that day | Push | "⚠️ 2 hours left or you LOSE your 6-day streak and Level 2" |
| 07:00 the morning after a missed day | Email | Subject: "Riff cried last night 😢". Body: "You promised 10 minutes a day. Was that too much to ask?" |
| Day 3, 5 and 7 of inactivity | Email | "We miss you" series with a picture of Riff looking at an unplayed guitar |

The three daily pushes use the reminder times from onboarding screen 7, which are prefilled with
08:00, 13:00 and 20:00. 88% of learners leave the prefilled times as they are.

## Rules

- The 08:00, 13:00 and 20:00 pushes are sent every day, whether or not the learner has already done
  that day's lesson.
- Settings → Notifications has one switch: all on or all off. There is no control by type or by
  frequency.
- Reminder times can be changed only through Settings → Reset goals, which repeats onboarding
  screens 4 to 7.

## Results

- 6,510 learners allowed notifications at screen 8.
- 2,990 of them (46%) switched everything off by day 7.
- App Store reviews mentioning "notifications" or "reminders" in the last 90 days: 214, of which 187
  are one or two stars.
MD
