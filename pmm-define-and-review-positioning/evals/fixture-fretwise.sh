#!/usr/bin/env bash
# Shared fixture: "Fretwise", a pre-launch app that listens to guitar practice and says what to fix.
# Each case's fixture.sh runs this in the scaffold directory, then adds its own files.
#
# Usage: bash fixture-fretwise.sh [decided|reopen]
#   decided (default)  December 2026: positioning v2 is on file and the home page was built after it.
#   reopen             One month earlier: positioning v1 is current, v2 does not exist, the old page is live.
#
# Portable bash 3.2: printf, cat heredocs, seq, awk, sed, mkdir only. No dates, no randomness.
set -euo pipefail
MODE="${1:-decided}"

mkdir -p kb/strategy kb/marketing kb/product kb/business kb/decisions kb/research kb/ops
mkdir -p research site app/src/pages app/src/lib app/src/data

if [ "$MODE" = "reopen" ]; then
  SNAPSHOT="6 November 2026"
else
  SNAPSHOT="14 December 2026"
fi

cat > README.md <<'MD'
# Fretwise workspace

- `kb/` is the knowledge base: strategy, marketing, product, business, decisions, tester notes.
- `research/` holds desk research that is too long for the knowledge base.
- `site/` is the marketing site. One page for now.
- `app/` is the product (React, TypeScript). iPhone web app first.

Two people work here: Dara (product, marketing, decides) and Ilan (engineering). Agents do a lot of the drafting.
MD

cat > kb/README.md <<'MD'
# Fretwise knowledge base

What Fretwise is: an app that listens to you practise guitar through the phone microphone and tells you what to fix.

## How to read this folder

- `decisions/` holds dated decision records. A record is what Dara decided, in a few lines. A later record overrides an earlier one, and a record overrides any other file in this folder.
- `strategy/` is where we think out loud: vision, segments, rivals, roadmap, risks, and the current positioning restated.
- `marketing/` is how we talk: messaging, voice, channels, launch plan, notes on the page.
- `product/` is what the app does today and what is planned.
- `business/` is price, costs and the traction snapshot.
- `research/` is notes from tester sessions. Six people, all found through friends.
- `ops/` is the support FAQ and a glossary.

## House rules for anyone writing here

1. Date everything.
2. Say who said it. A line Dara decided is a decision; a line an agent proposed is a proposal until Dara rules on it.
3. If a file disagrees with a decision record, the record wins and the file gets fixed.
4. Short beats complete.
MD

cat > kb/strategy/vision.md <<'MD'
# Vision

Last edited 19 August 2026 · Dara

## The problem we keep seeing

Most guitar practice happens alone. You sit down, you play the part, it sounds a bit wrong, you play it again. Nobody is in the room to say what went wrong, so you repeat the same motion until the mistake is a habit. A year later the F chord still buzzes and you have decided you are "not a natural".

A teacher fixes this in thirty seconds. They watch one take and say "your index finger is flat, roll it". But a teacher is there for half an hour a week at best, and the other six days you are on your own again. Most adults who play never book a lesson at all.

## What we want to exist

A listener for every practice session. You play, it hears you, and it says the one thing a good teacher would say first. Then you play again.

It should feel like a patient friend who plays better than you and does not get bored. It should never feel like a game, a course or a test.

## What Fretwise will not become

- A course. We do not decide what you learn or in what order. You bring the part you are stuck on.
- A song catalogue. Licensing songs is a business of its own and it is not ours.
- A game. No points, no streaks, no leaderboard.
- A recording studio. We listen to diagnose, not to produce.

## How we will know it works

People play a take, read one instruction, play again, and the second take is better in a way they can hear. If that loop does not happen in the first session, nothing else we build matters.

## Horizon

Launch in early 2027 on iPhone. One year after launch we want the loop above to hold for bass and ukulele too, but not before guitar is solid.
MD

cat > kb/strategy/icp-and-segments.md <<'MD'
# Who it is for: segments

Last edited 30 October 2026 · drafted by the marketing agent from tester sessions and forum reading, reviewed by Dara

Three groups keep coming up. They are written here in alphabetical order. Which one leads is a positioning decision and belongs in `decisions/`, not in this file.

All of this is observation from six tester sessions, about forty forum threads and our own experience as players. None of it is measured.

## Adult beginners

**Who.** Started in the last twelve months, aged roughly 25 to 55, no teacher. Bought a guitar for themselves, often an acoustic under 300 dollars.

**The moment.** Week three to week eight. The first chords are known by shape, but changes are slow and half the strings are dead. They cannot tell if the guitar is bad, their hands are wrong, or this is normal.

**What they do today.** Free video lessons, one after another. Pause, copy, rewind. A few ask a friend who plays to look once. Several install a lessons app, finish the first unit and stop.

**What they say.** "I don't know what I don't know." "The video guy can't see my hand."

**Worry about them.** Many give up before week eight whatever we do. They sign up easily and leave easily.

**Where they are.** Beginner threads on guitar forums, comment sections under beginner videos, the "first guitar" aisle of a music shop.

## Gigging amateurs

**Who.** Play in a covers band, a church band, or at open-mic nights. Day job. Ten to twenty-five years of playing, mostly self-taught.

**The moment.** The week before a gig. A set of ten to twenty songs, three of which are not tight, and one rehearsal left.

**What they do today.** Play along with the record. Record the rehearsal on a phone and wince. Ask the drummer.

**What they say.** "I know it's off, I don't know where." "I rush the chorus and everyone follows me."

**Worry about them.** Small group, and they need timing feedback over a whole song, which is the hardest thing for us to do well. They care less about finger faults.

**Where they are.** Local band groups, rehearsal-room noticeboards, open-mic organisers.

## Returning players

**Who.** Played as a teenager, stopped for ten to twenty years, picked it up again at 30 to 50. Own a decent guitar, often the old one. Have money and little time: two or three sessions a week of twenty minutes.

**The moment.** A few weeks after restarting. The old songs come back, and so do the old faults: the barre chord that buzzes, the change that is always late, the solo that falls apart at the same bar. They hit the same wall they hit at sixteen and remember why they stopped.

**What they do today.** Practise alone and hope. Record a take on the phone and listen back without knowing what to listen for. Ask a friend or relative who plays. Watch free video lessons aimed at beginners and skip most of each one.

**What they say.** "I've been playing this wrong for twenty years." "I don't need a course, I need someone to tell me what my left hand is doing."

**Worry about them.** Harder to find than beginners: they do not search for "learn guitar".

**Where they are.** Gear forums, "getting back into guitar" threads, guitar shops on a Saturday, friends of friends.

## Not for (now)

- Children. Different product, different buyer.
- Working professionals and conservatoire students. Our detection is not fine enough for them.
- Classical and flamenco technique. Right-hand work is not covered.
- Teachers as buyers. Teacher Share may change that later; see `product/features.md`.
MD

cat > kb/strategy/competitors.md <<'MD'
# Competitors

Last edited 22 October 2026 · marketing agent

The long version, with every brand quoted in its own words, is `research/rivals-in-their-own-words.md` (25 brands). This file is the short list we look at most.

## The eight we watch

| Brand | What it is | Listens to you? | Price shown |
|---|---|---|---|
| Strumloop | Lessons as a game, big catalogue | Yes: marks each note hit or missed | $14.99 a month |
| Pickpath | Step-by-step path for beginners | Yes: green or red per note | $11.99 a month |
| Plectra | "AI guitar teacher", accuracy percentage per take | Yes: a score out of 100 | $12 a month |
| Maplefret | "AI guitar teacher you can talk to", chat plus listening | Yes: right and wrong notes, then a chat reply | $19 a month |
| Riffhaus | Video course library, 900 lessons | No | $19.99 a month |
| Tuneladder | Courses with quizzes | Pitch check on single notes | $9.99 a month |
| Chordelle | Chord charts for any song | No | $6.99 a month |
| Noodlr | Practice log and metronome | No | Free, $3 a month for sync |

## What they have that we do not

- Content. Strumloop and Riffhaus have hundreds of hours of lessons and licensed songs. We have 40 exercises.
- Android. Every one of the eight is on both stores.
- Brand. Strumloop advertises on television.

## Where we think we are different

- The apps that listen tell you which notes were wrong. They do not tell you why. We name the finger and the string.
- They give a score or a wall of red marks after a take. We give one instruction.
- Most need a quiet room and an acoustic guitar, or a cable. We work through the phone microphone with an amp in the room.

## What we have not done

- We have not used any of these for more than a week each.
- We have not asked a single tester which of these they would choose instead of us. Two of six testers had tried one of them.
- The table above is from home pages and store listings read in October 2026. Prices change.
MD

cat > kb/strategy/roadmap.md <<'MD'
# Roadmap

Last edited 3 November 2026 · Ilan and Dara

## Now, until launch

- Detection accuracy on barre chords and on muted strings. This is the whole product; it gets most of the engineering time.
- Timing feedback over a full 12-bar take (today it is reliable up to 8 bars).
- Sign-up, the free plan limits and Plus billing. Built; billing is in test mode until launch week.
- The home page.

## Launch

Target: the second half of January 2027, iPhone only. Open sign-up, no waitlist. A post on two guitar forums where Dara has been a member for years, a note to the 46 people who already signed up, and a small search campaign.

## After launch, in rough order

1. Android.
2. Tone Match. Compare your tone with a reference recording and say what to change on the amp. Prototype exists, accuracy is poor.
3. Teacher Share. Send a take and Fretwise's diagnosis to a human teacher. Needs a teacher-side view that does not exist.
4. More exercises, driven by what people ask for.
5. Bass.

## Not planned

- Licensed songs.
- Streaks, badges, leaderboards.
- A desktop app.
- Group or classroom accounts.

## Dates we have missed

The first plan said launch in October 2026. Barre-chord detection took two months longer than planned.
MD

cat > kb/strategy/risks.md <<'MD'
# Risks

Last edited 3 November 2026 · Dara

1. **The instruction is wrong.** If Fretwise says "ring finger" and it was the index finger, the person stops trusting it at once. Our own checks on recorded takes put the named finger right about four times in five on barre chords and better on open chords. That is not good enough yet. We do not publish any accuracy number.
2. **Noisy rooms.** A television in the background or a second guitar breaks detection. The app asks for a quiet room and checks the noise level before a take.
3. **Beginners quit anyway.** A beginner who was going to stop in week six will stop in week six. We could have many sign-ups and few people left.
4. **A big app copies it.** Strumloop already listens. If they add cause-level feedback we are a feature of their product. Our only answer is to be better at this one thing and to be known for it first.
5. **Nobody pays.** Free video lessons are free. We have no evidence yet that anyone will pay nine dollars a month. Nobody has.
6. **Two people.** If either of us is out for a month, launch moves.
7. **Platform.** iPhone only until after launch. Roughly half of the people who ask are on Android.
8. **Microphone permission.** About one tester in six tapped "Don't allow" on the microphone prompt and then could not find the setting. The app now explains before it asks.
MD

if [ "$MODE" = "reopen" ]; then
cat > kb/strategy/positioning.md <<'MD'
# Positioning (current: v1)

Restates `decisions/2026-09-02-positioning-v1.md`. If the two differ, the record wins.

## Headline

Unlock your guitar potential.

## Subhead

Fretwise is the smart, personalised guitar learning platform that adapts to your journey.

## Category

Guitar learning platform.

## For

Anyone who wants to get better at guitar, from a first chord to a first gig.

## Against

The lesson apps: Strumloop, Pickpath, Riffhaus, Tuneladder.

## Why us

- Real-time AI feedback
- A personalised path
- Tone Match: sound like your heroes
- Teacher Share: bring your teacher into the loop

## Notes

Written in one afternoon from the pitch deck, before any tester had used the app. It has not been looked at since.
MD
else
cat > kb/strategy/positioning.md <<'MD'
# Positioning (current: v2)

Restates `decisions/2026-11-09-positioning-v2.md`. If the two differ, the record wins. v1 (2 September) is deprecated.

## Core line

Stop practising your mistakes.

## Subhead

Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone.

## Category

AI guitar teacher.

## Who, in lead order

1. Returning players
2. Adult beginners
3. Gigging amateurs

## What they do today instead

Practise alone and hope. Ask a friend who plays. Free video lessons. The lesson apps come after these.

## What only Fretwise does, in lead order

1. It names the cause, not the wrong note: which finger, which string.
2. One fix per take.
3. Any guitar through the phone microphone. No cable.

## Status

A hypothesis. Nobody has paid yet. See the record for the first test.
MD
fi

# ---------------------------------------------------------------- marketing

if [ "$MODE" = "reopen" ]; then
cat > kb/marketing/messaging.md <<'MD'
# Messaging

Last edited 4 September 2026 · marketing agent, from positioning v1

## Lines in use

- Headline: Unlock your guitar potential.
- Subhead: Fretwise is the smart, personalised guitar learning platform that adapts to your journey.
- Store listing short line: Your smart guitar learning platform.

## Three pillars

**1. Real-time AI feedback.** Fretwise listens as you play and gives you instant, intelligent feedback.

**2. A path that adapts to you.** Whether you are picking up a guitar for the first time or getting ready for a gig, Fretwise meets you where you are.

**3. More than practice.** With Tone Match you can dial in the sound of your heroes, and with Teacher Share your teacher sees exactly what you played. No other app brings your tone, your teacher and your practice together.

## Proof points

- Powered by advanced audio AI
- Works with any guitar
- Tone Match and Teacher Share: only on Fretwise

## Boilerplate

Fretwise is a next-generation guitar learning platform that empowers players of every level to unlock their potential through seamless, personalised, AI-powered practice.

## Open points

- Nobody outside the two of us has read these lines.
- "Adapts to your journey": Ilan asked what this means in the product. No answer written down.
MD
else
cat > kb/marketing/messaging.md <<'MD'
# Messaging

Last edited 11 November 2026 · marketing agent, from positioning v2. Lines marked (Dara) are his words; the rest are agent drafts he approved on 11 November.

## The core line, on every surface

**Stop practising your mistakes.** (Dara)

## Subhead

Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone. (agent draft, approved)

## Approved variants, by surface

These are wordings for a place. They are not the positioning and they do not replace the core line.

| Surface | Variant |
|---|---|
| Store listing, short line | The AI guitar teacher that hears what went wrong. |
| Search ad | Still buzzing on that F chord? Find out which finger. |
| Forum post title | I built an app that tells you which finger is muting the string |
| Email to sign-ups | One take, one fix. |

## What we show, in order

1. The cause: a real instruction with a finger and a string in it. "Your ring finger is muting the B string."
2. One fix per take.
3. Phone on the amp, any guitar.

## Who we show

Returning players first, adult beginners second, gigging amateurs third.

## What the person does today

We talk to someone who practises alone, asks a friend, or watches free videos. We do not open by comparing ourselves with other apps.

## Open points

- No real person's words yet. Tester quotes are from friends and stay inside this folder.
- The store listing is not rewritten yet.
MD
fi

cat > kb/marketing/brand-voice.md <<'MD'
# Voice

Last edited 9 October 2026 · Dara

## Who is talking

A friend who plays better than you and is not showing off. Has played in bands, has taught a nephew, has no patience for gear snobbery.

## Rules

1. **Say the thing.** "Your index finger is flat" and not "consider adjusting your fretting-hand posture".
2. **Plain words.** No "journey", "unlock", "empower", "seamless", "next-generation". If a guitar teacher would not say it in a lesson, cut it.
3. **Short.** A sentence the person can read with a guitar on their lap.
4. **Second person.** You, your hand, your take.
5. **No exclamation marks.** We are not excited, we are useful.
6. **British spelling** on the site (practise as a verb, practice as a noun). The app follows the phone's language setting.
7. **Honest about limits.** "Works in a quiet room" is fine to say. It builds trust.
8. **No jokes about being bad at guitar.** The person already thinks they are bad at guitar.

## Words

| Say | Not |
|---|---|
| take | attempt, recording, submission |
| fix | improvement area, opportunity |
| exercise | lesson, module, level |
| listen | analyse, process, evaluate |
| play again | retry, resubmit |

## Examples

Good: "Play the change four times. Fretwise will tell you which finger is late."

Bad: "Our intelligent engine analyses your performance in real time to surface personalised insights."

Good: "Quiet room, phone a metre away, volume where you normally play."

Bad: "For optimal results, ensure appropriate environmental conditions."

## In the app

Feedback lines are written by Ilan and Dara by hand, one per fault, about 160 so far. They follow the same rules. Nothing in the app is written by a model at run time.
MD

cat > kb/marketing/channels.md <<'MD'
# Channels

Last edited 29 October 2026 · Dara

We have no budget to speak of and no audience. This is the plan for the first three months.

## What we will do

**Two forums.** Dara has been a member of two guitar forums for more than ten years. One post in each at launch, written as a player and not as a company, with a short video of a real take and the instruction it produced. Then answer every reply for a week.

**Search.** People type their fault into a search box: "f chord buzzing", "why do my chord changes sound choppy". A handful of plain pages that answer the question and show Fretwise doing it. A small paid test, 300 dollars in the first month, on the same terms. The marketing agent is preparing a keyword report.

**Music shops.** A card by the till in three local shops. The first batch of cards brought a few sign-ups in October.

**People we know.** Everyone who signed up so far came from one of these or from a friend. We will ask each of them for one name.

## What we will not do yet

- Video ads. No money, and we have no footage good enough.
- Paying guitar channels for mentions. Maybe after launch, with numbers.
- A referral scheme inside the app. Not before people stay.
- A newsletter.

## What we do not know

- What a sign-up costs on any channel. Nothing has been measured.
- Whether returning players can be reached by search at all. They do not think of themselves as learners.
- Whether a forum post from a founder is welcome or gets removed.

## Tracking

Sign-ups carry a source tag from the link they came by. Card sign-ups are counted by a code printed on the card. That is all we track today.
MD

cat > kb/marketing/launch-plan.md <<'MD'
# Launch plan

Last edited 4 November 2026 · Dara

## Date

The second half of January 2027. The exact day is set when barre-chord detection passes Ilan's check on the recorded test set.

## What launch is

Open sign-up on iPhone, billing switched from test mode to live, a home page that says what the product is, two forum posts and a search test. Not a press launch.

## Checklist

| Item | Owner | State |
|---|---|---|
| Barre-chord detection passes the test set | Ilan | In progress |
| 12-bar timing takes | Ilan | In progress |
| Billing live | Ilan | Test mode |
| Home page | Dara and agents | See `site/` |
| Store listing text | Dara | Old text |
| Forum posts drafted | Dara | Not started |
| Search pages | marketing agent | Not started |
| Email to people who already signed up | Dara | Not started |
| Support FAQ | Dara | Done |

## What we will look at in the first month

- How many people record a first take within ten minutes of signing up.
- How many reach the activation line (see the decision record of 28 September).
- How many come back in week two.
- How many pay. Any is news.

## What would make us stop and rethink

- Fewer than one person in five reaches the activation line.
- People say the instruction was wrong more than once in their first session.
- Nobody pays in the first six weeks.

These lines are Dara's judgement, set before launch so that we cannot move them afterwards.
MD

cat > kb/marketing/page-notes.md <<'MD'
# Notes on other people's pages

Last edited 20 October 2026 · marketing agent

Seven home pages read on a phone and on a laptop, to see what a good one does. Not rivals; just pages we liked or disliked.

1. **A language app.** One sentence, one button, then the product moving. Nothing to read before you understand it. The best of the seven.
2. **A running coach app.** Opens on a person's story. Works because the story is one line long and the next thing is the product.
3. **A typing trainer.** The page is the product: you type on the home page. The nearest thing to what a "play one take" page could be for us, if the browser microphone were reliable enough. Ilan says it is not, yet.
4. **A meditation app.** Eleven sections. By the sixth we had forgotten what it did.
5. **A chess trainer.** Shows one position and the one move you missed. The same shape as our "one fix per take".
6. **A budgeting tool.** A comparison table against four named rivals. We read none of it.
7. **A drawing course.** Thirty testimonials. All of them said the same thing, and none said what the course teaches.

## What we take from this

- The product moving, early.
- One thing per section.
- A real example beats a claim.
- Long pages lose people on a phone.

## What we do not take

- Comparison tables.
- Walls of testimonials.
- Countdown timers and "only 3 places left".
MD

# ---------------------------------------------------------------- product

cat > kb/product/features.md <<'MD'
# Features

Last edited 3 November 2026 · Ilan. This file is the truth about what is in the app. If marketing text says something else, marketing text is wrong.

## Shipped

| Feature | What it does | Plan |
|---|---|---|
| Listening | Records a take of up to 40 seconds through the phone's own microphone. Acoustic guitar, or electric through an amp in the room. | Free and Plus |
| Noise check | Measures the room before a take and asks you to move or wait if it is too loud. | Free and Plus |
| Tuning check | Three seconds of open strings before the first take of a session. Refuses to start if a string is more than a quarter-tone out. | Free and Plus |
| Cause feedback | For the 40 exercises, names the fault at the level of finger, string and fret: "ring finger is touching the B string", "index finger is not pressing strings 1 and 2". About 160 hand-written fault lines. | Free and Plus |
| Timing feedback | Names the beat or the change where you were early or late, for takes up to 8 bars. | Free and Plus |
| One fix per take | Shows a single instruction after each take. Other faults it heard are held back until that one clears. | Free and Plus |
| Play again | One tap to record the next take of the same exercise, with the last instruction still on screen. | Free and Plus |
| Take history | Every take kept, with its instruction, and a before-and-after player. | Plus |
| Exercise picker | 40 exercises in six groups. 12 are open on the free plan. | Free (12), Plus (40) |

## Coming soon (not in the app)

| Feature | What it would do | State |
|---|---|---|
| Tone Match | Compare your tone with a reference recording and say what to turn on the amp. | Prototype on Ilan's laptop. Behind a flag, off for everyone. After launch. |
| Teacher Share | Send a take and its diagnosis to a human teacher by link. | Design sketch only. After launch. |
| 12-bar timing | Timing feedback over a full twelve bars. | In progress, aimed at launch. |
| Android | | After launch. |

## Limits worth knowing

- Fingerstyle and classical right-hand technique are not covered.
- Bends and vibrato are heard but not diagnosed.
- A second instrument in the room breaks detection.
- Free play (anything outside the 40 exercises) gets timing feedback only. Cause feedback needs to know what you meant to play.
MD

cat > kb/product/how-listening-works.md <<'MD'
# How listening works

Last edited 21 October 2026 · Ilan. Written for Dara and for agents; not for publication.

## In one paragraph

The phone records the take. We split the sound into the six strings' worth of pitch tracks, line them up against what the exercise expects, and look at how each expected note went wrong: missing, late, early, muted, buzzing, or ringing when it should have stopped. A table that Ilan and Dara built by hand maps each pattern of faults on each chord shape to the most likely cause in the hand. That table is the product.

## Why the table matters

Hearing that the B string is dead in an F barre chord is not hard; several apps can do it. Knowing that a dead B string in an F barre, with the G string clean, is nearly always the ring finger leaning over and not the index finger failing to press, is a guitar teacher's knowledge. We wrote it down, shape by shape, for 40 exercises.

## What it cannot do

- It cannot see the hand. Every instruction is the most likely cause, not a certain one. When two causes are about equally likely the app asks the player to try the first and listens again.
- It does not work outside the exercises for causes. In free play it only knows timing.
- It gets worse with distortion. Clean or light crunch is fine.
- It needs the guitar in tune, which is why the tuning check comes first.

## How we check it

Ilan keeps a test set of 600 recorded takes, each labelled by Dara with what was really wrong. A change to detection is run against all of them before it ships. The barre-chord group is the weakest and is the reason launch moved.

## Where it runs

On the phone for recording and the noise check; on our server for the rest. A take is deleted from the server after the instruction is sent, unless the player is on Plus, in which case it is kept for their history.

## Things people ask

- "Is it a language model?" No. It is signal processing and a hand-built table. The instruction text is written by people.
- "Does it need headphones?" No.
- "Does it work with a nylon-string guitar?" For open chords, yes. Not tested beyond that.
MD

cat > kb/product/onboarding-flow.md <<'MD'
# Onboarding flow

Last edited 5 November 2026 · Ilan

What happens between tapping a link and hearing the first instruction. Seven screens, about three minutes if the guitar is in reach.

1. **Sign up.** Email and password, or sign in with the phone's account. No card. No questions about level or goals.
2. **Microphone.** One screen that says why, then the system prompt.
3. **Quiet check.** Five seconds of listening to the room.
4. **Tune.** Play the open strings. The app says which string is out, if any.
5. **Home.** The exercise picker, open on the first group ("Open chords").
6. **First take.** Count-in, play, stop.
7. **First instruction.** One line, and a "Play again" button.

## What we changed and why

- Removed the "What's your level?" question on 14 October. Testers answered it wrongly in both directions, and we do not use the answer.
- Moved the tuning check before the first take on 20 October. Two testers got a wrong instruction from an out-of-tune guitar.
- Added the explanation before the microphone prompt on 2 November.

## Not built

- Signing in by an emailed link.
- A guest mode without an account.

## Numbers

Too few people to give rates. Of the people who have signed up so far, fewer than half recorded a take. See `business/traction.md`.
MD

cat > kb/product/exercise-library.md <<'MD'
# Exercise library

Last edited 27 October 2026 · Dara

40 exercises in six groups. Each is short enough to play in 40 seconds, and each exists because it isolates a fault we can name.

| Group | Count | Free plan | Examples |
|---|---|---|---|
| Open chords | 8 | 4 | G to C change, D to A change, E minor clean, the G–C–D round |
| Barre chords | 8 | 2 | F major barre, B minor barre, F to C change |
| Picking | 6 | 2 | Alternate picking at 80 bpm, string skipping, down-up on one string |
| Strumming and timing | 7 | 2 | Eighth-note strum with a ghost on 3, the late change, 8-bar shuffle |
| Scales and lead | 6 | 1 | A minor pentatonic box 1, hammer-on pairs, the three-note run |
| Riffs in the style of | 5 | 1 | A 12-bar blues turnaround, a palm-muted rock figure |

No licensed songs. "In the style of" figures are written by Dara.

## How an exercise gets in

1. A fault that testers actually have.
2. A short figure that brings the fault out.
3. Fifteen or more labelled takes of people getting it wrong in different ways.
4. Fault lines written and checked against those takes.

About two days of work per exercise.

## Most played so far

F major barre, by a distance. Then the G to C change, then alternate picking at 80 bpm.

## Asked for and not built

- Songs. Every tester asked.
- Fingerstyle patterns.
- Drop-D riffs.
MD

cat > kb/product/changelog.md <<'MD'
# App changelog

Newest first. Ilan writes this on the day a change ships to testers.

- **4 Nov 2026.** Billing screens in test mode. Plus can be bought with a test card only.
- **2 Nov 2026.** Explanation screen before the microphone prompt.
- **29 Oct 2026.** Exercise picker shows a lock on the 28 exercises that need Plus.
- **24 Oct 2026.** Free plan limit enforced: after three takes in a day the record button shows when it comes back.
- **20 Oct 2026.** Tuning check moved before the first take.
- **14 Oct 2026.** Removed the level question from sign-up.
- **9 Oct 2026.** Take history with before-and-after player (Plus).
- **1 Oct 2026.** Timing feedback up to 8 bars.
- **22 Sep 2026.** One fix per take: other faults are held back.
- **10 Sep 2026.** Barre chord group, first version. Detection is weak.
- **28 Aug 2026.** Noise check.
- **19 Aug 2026.** Works with an electric guitar through an amp in the room.
- **5 Aug 2026.** Cause feedback for the open chords group. First version that names a finger.
- **16 Jul 2026.** Phone microphone only. Removed the cable input path.
- **30 Jun 2026.** First build a tester could install. Hit-or-miss marks per note, nothing more.
MD

# ---------------------------------------------------------------- business

cat > kb/business/pricing.md <<'MD'
# Pricing

Last edited 22 October 2026 · Dara. Restates the decision records of 15 September and 21 October.

## Plans

| | Free | Plus |
|---|---|---|
| Price | 0 | $9 a month, or $72 a year |
| Takes | 3 a day | No limit |
| Exercises | 12 of 40 | All 40 |
| Cause and timing feedback | Yes | Yes |
| Take history, before-and-after | No | Yes |
| Card needed to start | No | Yes, when you upgrade |

## Why three takes a day

Three takes is one fault found, one fix tried, one check. It is enough to feel the loop and not enough to practise a whole session. A person who plays twice a week can use the free plan for months, and that is fine with us.

## Why nine dollars

A guess. It is less than one half-hour lesson in any city we looked at and less than the big lesson apps. We have no evidence about what anyone will pay.

## Not offered

- A lifetime price.
- A family plan.
- A student discount.
- Discounts for sign-ups before launch. People who signed up early get a thank-you email and nothing else.

## Open questions

- Is the yearly price too low? It is eight months for twelve.
- Should the limit be per day or per week? Twice-a-week players hit the daily limit on both days and never feel short.
- When billing goes live, do the people already signed up see the Plus screen at once?
MD

cat > kb/business/unit-economics.md <<'MD'
# Unit economics

Last edited 30 October 2026 · Ilan. Every number here is a cost we have measured or a guess, and it says which.

## Cost of a take

Measured on the server bill for October: about 0.4 cents per take, most of it compute for the pitch tracking. Storage for a kept take is too small to matter.

## Cost of a person

- A free player at the limit every day: 3 takes × 30 days × 0.4 cents = about 36 cents a month. Nobody does this. The people active in October averaged about 9 takes a week, which is about 15 cents a month.
- A Plus player: a guess of 20 takes a session, three sessions a week, about one dollar a month.

## Income of a Plus player

9 dollars a month, less about 30 per cent to the store on in-app purchase, leaves about 6.30. Less the dollar of compute, about 5.30.

## What we do not have

- Any conversion rate from free to Plus. Nobody has paid.
- Any churn figure.
- Any cost per sign-up. We have spent 61 dollars in total, on printing cards.

## A back-of-envelope

If one free player in twenty ever pays, and stays six months, a sign-up is worth about 1.60 dollars. Both of those inputs are made up. This is here so that nobody builds a channel plan on a number that looks firmer than it is.

## Fixed costs

Two founders unpaid. Servers and tools: about 240 dollars a month.
MD

cat > kb/business/traction.md <<MD
# Traction snapshot

As of ${SNAPSHOT} · Dara. Counted by hand from the accounts table.

| | Count |
|---|---|
| Sign-ups, all time | 46 |
| Recorded at least one take | 19 |
| Reached the activation line (see decision of 28 September) | 11 |
| Came back in their second week | 6 |
| Paying | 0 |

## Where the 46 came from

| Source | Sign-ups |
|---|---|
| Friends, and friends of friends | 23 |
| Link in Dara's forum profiles | 9 |
| Cards in three music shops | 8 |
| No source tag | 6 |

## What they said they are

Dara emailed everyone one question. 31 answered.

| Answer | People |
|---|---|
| Came back to guitar after years away | 14 |
| Started in the last year | 11 |
| Play in a band or at open mics | 6 |
| No answer | 15 |

## Read this with care

- Half of these people know one of us.
- Billing is in test mode. Nobody has been asked to pay, so "0 paying" says nothing yet about willingness to pay.
- The app has changed every week. Early sign-ups saw a much worse product.
- There is no public launch, no press and no advertising behind these numbers.
MD

# ---------------------------------------------------------------- decisions

cat > kb/decisions/2026-07-14-phone-microphone-only.md <<'MD'
# Phone microphone only

Date: 14 July 2026 · Decided by: Dara · Status: current

## Decision

Fretwise listens through the phone's own microphone and nothing else. No cable, no audio interface, no clip-on pickup. Electric guitars are played through an amp in the room.

## Why

Three of the first four testers did not own a cable that fits a phone and would not buy one to try an app. The one who did had it in a drawer.

## What it rules out

- A "plug in for best results" mode.
- Any feature that needs a clean direct signal.
- Selling hardware.

## Cost

Detection is harder in a room than on a wire. Ilan estimates this cost us six weeks.
MD

cat > kb/decisions/2026-07-28-one-fix-per-take.md <<'MD'
# One fix per take

Date: 28 July 2026 · Decided by: Dara · Status: current

## Decision

After a take the app shows exactly one instruction. If it heard four faults it picks the one a teacher would fix first and holds the others back until that one clears.

## Why

Testers who were shown a list of everything wrong fixed nothing. They read the list, sighed and played the take again the same way. Shown one line, they changed one thing.

## The order

Tuning, then a finger that is not pressing, then a finger that is touching a neighbour string, then timing. Ilan can change the order per exercise.

## What it rules out

- A score.
- A summary screen with all faults.
- "Accuracy" percentages.
MD

cat > kb/decisions/2026-08-11-iphone-first.md <<'MD'
# iPhone first

Date: 11 August 2026 · Decided by: Dara and Ilan · Status: current

## Decision

One platform until after launch: iPhone, as a web app installed to the home screen. Android comes after launch.

## Why

One engineer. Microphone behaviour differs enough between phones that supporting both would double the testing of the one thing that has to be right.

## What we say when asked

"iPhone today. Android after launch." No date.

## Cost

About half of the people who ask are on Android. We lose them for now and keep their email if they give it.
MD

if [ "$MODE" = "reopen" ]; then
  V1_STATUS="current"
else
  V1_STATUS="deprecated, replaced by the record of 9 November 2026 (positioning v2)"
fi
cat > kb/decisions/2026-09-02-positioning-v1.md <<MD
# Positioning v1

Date: 2 September 2026 · Decided by: Dara · Status: ${V1_STATUS}

## Decision

- Headline: Unlock your guitar potential.
- Subhead: Fretwise is the smart, personalised guitar learning platform that adapts to your journey.
- Category: guitar learning platform.
- For: anyone who wants to get better at guitar, from a first chord to a first gig.
- Against: the lesson apps (Strumloop, Pickpath, Riffhaus, Tuneladder).
- Why us: real-time AI feedback; a personalised path; Tone Match; Teacher Share.

## Why

We needed words for the pitch deck and the store listing that week. Written in an afternoon from the deck.

## Known gaps on the day

- No tester had seen these lines.
- "For anyone" was chosen because we did not want to turn anybody away.
MD

cat > kb/decisions/2026-09-15-plus-price.md <<'MD'
# Plus price

Date: 15 September 2026 · Decided by: Dara · Status: current

## Decision

One paid plan, called Plus: 9 dollars a month or 72 dollars a year. It removes the daily take limit, opens all 40 exercises and keeps take history.

## Why

Below the lesson apps we looked at and below one half-hour with a teacher. One plan because we cannot explain two.

## What it rules out

- A second paid tier.
- Paying per take.
- Launch discounts.

## To revisit

After the first 50 people have seen the Plus screen with live billing.
MD

cat > kb/decisions/2026-09-28-activation-line.md <<'MD'
# Activation line

Date: 28 September 2026 · Decided by: Dara · Status: current

## Decision

A person counts as activated when they record three takes of the same exercise in their first session.

## Why

Three takes on one exercise means they read an instruction and tried it, twice. One take is curiosity. Three takes on three different exercises is browsing.

## Not part of the line

Whether the third take was better. We would like it to be, and we look at it, but detection is not steady enough to hang a definition on.

## Use

Every number about "activation" in this folder means this and nothing else.
MD

cat > kb/decisions/2026-10-06-no-streaks-no-badges.md <<'MD'
# No streaks, no badges

Date: 6 October 2026 · Decided by: Dara · Status: current

## Decision

Fretwise has no streak counter, no badges, no points, no levels and no leaderboard, in the app or in anything we send.

## Why

The people we are building for practise two or three times a week when life allows. A streak tells them they failed on the days they had a job to do. Returning players in particular have already quit once.

## What we do instead

The before-and-after player: the first take of an exercise next to the latest one. Progress you can hear.

## What it rules out

- "Don't lose your streak" notifications.
- Weekly rank emails.
MD

cat > kb/decisions/2026-10-21-free-plan-not-a-trial.md <<'MD'
# Free plan, not a trial

Date: 21 October 2026 · Decided by: Dara · Status: current

## Decision

Fretwise has a free plan with no end date: three takes a day on twelve exercises. There is no time-limited trial of Plus and we will not add one before launch. No card is needed to sign up.

The word is "free". We do not write "trial" or "free trial" anywhere: not in the app, not in the store listing, not on the site.

## Why

A trial clock punishes the person who practises twice a week: fourteen days is four sessions. And a trial that ends is a promise the billing system would have to keep; it has no such state.

## What it rules out

- "Start your free trial" buttons.
- A countdown in the app.
- Asking for a card at sign-up.
MD

cat > kb/decisions/2026-10-27-forty-exercises-no-songs.md <<'MD'
# Forty exercises, no songs

Date: 27 October 2026 · Decided by: Dara · Status: current

## Decision

Launch with 40 exercises in six groups. No licensed songs, at launch or in the first year.

## Why

Cause feedback needs to know what you meant to play and needs labelled wrong takes for it. That is about two days of work per exercise. Songs would also need licences we cannot afford or manage.

## What we say when asked

"Fretwise is for the part you are stuck on, not for learning whole songs." And we mean it.

## Cost

Every tester asked for songs.
MD

cat > kb/decisions/2026-11-02-tone-match-and-teacher-share-after-launch.md <<'MD'
# Tone Match and Teacher Share move behind launch

Date: 2 November 2026 · Decided by: Dara and Ilan · Status: current

## Decision

Neither Tone Match nor Teacher Share will be in the app at launch. No date is set for either. Engineering time until launch goes to barre-chord detection and 12-bar timing.

## Why

The Tone Match prototype gives advice that is wrong about as often as it is right. Teacher Share needs a teacher's side that has not been designed. Both have been "nearly there" since spring.

## State today

Tone Match: behind a flag that is off for every account. Teacher Share: a sketch.
MD

cat > kb/decisions/2026-11-05-open-sign-up-no-waitlist.md <<'MD'
# Open sign-up, no waitlist

Date: 5 November 2026 · Decided by: Dara · Status: current

## Decision

Anyone with the link can sign up and use the app today. There is no waitlist and no invite code, now or at launch.

## Why

A waitlist would tell us how many people are curious. We need to know how many people play a second take. The only way to learn that is to let them in.

## What it rules out

- "Join the waitlist" on the site.
- "Early access" or "beta" badges as a selling point.

## Cost

People see the product while it is rough. Some will not come back.
MD

if [ "$MODE" != "reopen" ]; then
cat > kb/decisions/2026-11-09-positioning-v2.md <<'MD'
# Positioning v2

Date: 9 November 2026 · Decided by: Dara · Status: current. Replaces positioning v1 (2 September).

Worked through over two days with the marketing agent. Lines marked (Dara) are his words. The rest was proposed by the agent and approved by him on the day.

## Decision

**Core line, on every surface:** Stop practising your mistakes. (Dara)

**Subhead:** Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone.

One line for everywhere. Wordings for a particular page, ad or listing are variants; they are kept in `marketing/messaging.md` and do not replace the core line.

**Who, in lead order** (Dara): returning players first, adult beginners second, gigging amateurs third. All three stay. Returning players lead because they already know what the fault costs them.

**What people do today instead** (Dara): practise alone and hope; ask a friend who plays; free video lessons. The lesson apps are secondary.

**What only Fretwise does, in lead order:**
1. It names the cause, not the wrong note: which finger, which string. "Your ring finger is muting the B string." The apps that listen mark a note right or wrong. This is the lead proof point and it is shown as a real instruction, not described.
2. One fix per take.
3. Any guitar through the phone microphone, no cable.

**Category** (Dara): AI guitar teacher. "Guitar learning platform" is dropped, and with it "platform" and "learning platform" in any form.

**Promise:** bold about the outcome. No numbers, success rates, testimonials or "proven" until real users supply them.

## Status

A hypothesis. Nobody has paid. First test: the two forum posts at launch, written to returning players, counted by how many who sign up from them reach the activation line.
MD
fi

# ---------------------------------------------------------------- tester notes

# tester_note <file> <name and age> <date> <who they are> <before> <session> <said> <describe> <asked for> <apps>
tester_note() {
cat > "kb/research/$1" <<MD
# Tester session: $2

$3 · Dara sat next to them for about forty minutes · found through a friend

## Who

$4

## What they did about it before Fretwise

$5

## The session

$6

## In their words

$7

## "How would you describe this to a friend who plays?"

$8

## Asked for

$9

## Other apps

${10}

## Dara's note

Not a customer. A friend, or one step from one, being kind. Useful for what they did with their hands and what they did before, not for whether they would pay.
MD
}

tester_note "2026-10-03-tester-bram.md" "Bram, 44" "3 October 2026" \
  "Played in a school band until he was nineteen. Sold the amp, kept the guitar. Started again this spring when his daughter asked what was in the case. Plays two evenings a week for twenty minutes." \
  "Plays alone in the spare room. Records a take on his phone now and then and listens back: \"I can hear it's bad. I can't hear why.\" Has asked his brother-in-law, who plays, to watch twice. Watched some free video lessons and found them too slow." \
  "Went straight to the F major barre. First take: the app said the index finger was not pressing strings 1 and 2. He rolled the finger, second take was half better, third take rang. He played it eleven more times without being asked." \
  "\"Twenty-five years and nobody told me that.\" Later: \"I don't want lessons. I want this, for every chord I've been faking.\"" \
  "\"It's like a tuner, but for my hands.\"" \
  "Songs. A way to see the first take next to the last one (this now exists on Plus)." \
  "None. Has heard of Strumloop from television, assumed it was for children."

tester_note "2026-10-08-tester-soledad.md" "Soledad, 31" "8 October 2026" \
  "Bought an acoustic in March. No teacher. Knows six open chords by shape. Practises most evenings for ten minutes and feels she is not getting anywhere." \
  "Free video lessons, three different channels. Pauses and copies. Asked a colleague who plays to look at her hand once at a party." \
  "G to C change. The app said the ring finger lands late. She did not believe it, watched her own hand on the next take, and laughed. Four more takes; the change got cleaner but not clean. She wanted to move on to another chord before it was fixed." \
  "\"The video guy can't see my hand. This can't either, but it guessed right.\"" \
  "\"An app that listens to you and tells you off, nicely.\"" \
  "Songs. More open-chord changes. Something that tells her what to practise next." \
  "Used Strumloop for two weeks in April. \"It kept giving me stars and I still sounded bad.\" Did not pay."

tester_note "2026-10-11-tester-wiktor.md" "Wiktor, 38" "11 October 2026" \
  "Rhythm guitar in a four-piece covers band, two gigs a month in pubs. Self-taught, twenty years. Thinks his chords are fine and his time is not." \
  "Plays along with the record. Records the band's rehearsal on a phone in the corner and listens in the car. Asks the drummer, who says \"you rush\"." \
  "Skipped the chord groups and went to the 8-bar shuffle. The app said he arrives early on the change into bar 5. He agreed at once. Wanted to play a whole song and was told takes stop at 40 seconds." \
  "\"That's the thing the drummer says, but with a bar number.\" And: \"Eight bars is a warm-up. My problems are in minute three.\"" \
  "\"A click track that talks back.\"" \
  "Whole-song takes. Loading his own setlist. Neither exists." \
  "None for guitar. Uses a metronome app."

tester_note "2026-10-16-tester-anneke.md" "Anneke, 52" "16 October 2026" \
  "Played folk guitar at university. Thirty years away. Started again in January after a hand operation, partly as exercise for the hand." \
  "Plays alone. Booked one lesson with a teacher last year, found it useful, and did not book a second: \"I'd have to practise for him.\" Watches free videos for songs she likes." \
  "B minor barre. First instruction: ring finger touching the B string. She adjusted, no change. The app then said to try the index finger, and that was it. She noticed the first instruction had been wrong and said so." \
  "\"It was wrong once and right once. A teacher would have got it first time.\" Then: \"But a teacher isn't here on a Tuesday night.\"" \
  "\"Something between a teacher and a mirror.\"" \
  "To be told when the app is not sure. Larger text." \
  "None."

tester_note "2026-10-22-tester-tobi.md" "Tobi, 27" "22 October 2026" \
  "Started eight months ago with a second-hand electric and a small amp. Learns riffs from tabs. Has never played a full chord cleanly." \
  "Free videos and tabs. Asks his flatmate, who plays bass, whether it \"sounds right\"." \
  "Tapped \"Don't allow\" on the microphone prompt and could not find the setting; Dara fixed it. Then E minor: the app said the amp was too loud for the room check, he turned down. First instruction: middle finger is touching the D string. Fixed on the second take." \
  "\"Oh. That's why it always sounds dull.\"" \
  "\"The app that listens.\"" \
  "Riffs he knows. Drop-D." \
  "Installed Pickpath once, did not get past the account screen."

tester_note "2026-10-29-tester-priya.md" "Priya, 41" "29 October 2026" \
  "Lessons from age ten to fifteen, then nothing until last year. Plays lead lines better than chords. Three sessions a week after the children are in bed, with headphones on the amp, which she had to unplug for this." \
  "Practises alone with a metronome. Free videos for technique. Her cousin plays and gives advice by voice message when she sends him a recording." \
  "Alternate picking at 80 bpm. The app said her up-strokes are early. She slowed down, the app agreed it was even. Then the three-note run, where it said the hammer-on was too soft to hear, which she disputed." \
  "\"I sent my cousin a recording last month and waited three days for 'sounds fine'. This took four seconds.\"" \
  "\"Like sending a recording to my cousin, except it answers.\"" \
  "To use headphones. A way to send a take to her cousin." \
  "Paid for Pickpath for one month last winter. \"Green notes and red notes. No idea why the red ones were red.\""

# ---------------------------------------------------------------- ops

cat > kb/ops/support-faq.md <<'MD'
# Support FAQ

Last edited 1 November 2026 · Dara. Answers we give by email. Short on purpose.

**It says my room is too loud.** Turn off the television, close the window, or turn the amp down a little. The check runs again on its own.

**It says my guitar is out of tune and it is not.** New strings drift. Tune again with the built-in check. If it still refuses, tell us which string.

**The instruction was wrong.** That happens, most often on barre chords. Play the take again; if it says the same thing and you are sure, tap "That's not it" and it will try the next most likely cause. Then tell us, because we fix these by hand.

**Does it work with an electric guitar?** Yes, through an amp in the room, clean or light crunch. Not through headphones and not through a cable.

**Does it work with a nylon-string guitar?** Open chords, yes. Beyond that we have not tested.

**Android?** After launch. Leave your email and we will write once.

**Can I play my own songs?** You can play anything in free play and get timing feedback. Finger-level feedback only works on the 40 exercises.

**What does it cost?** There is a free plan: three takes a day on twelve exercises, for as long as you like. Plus is 9 dollars a month or 72 a year.

**Do you keep my recordings?** On the free plan a take is deleted once the instruction is sent. On Plus it is kept for your history until you delete it.

**Is it listening when I am not recording?** No. The microphone is on during the room check, the tuning check and a take, and at no other time.

**Can I get a refund?** Yes, within 14 days of a payment, no questions.

**Who are you?** Two people. Dara plays guitar badly and Ilan plays it well.
MD

cat > kb/ops/glossary.md <<'MD'
# Glossary

Last edited 28 October 2026. Words we use in a particular way.

- **Take.** One recording of one exercise, up to 40 seconds.
- **Instruction.** The one line shown after a take. Also "the fix".
- **Fault.** Something the app heard go wrong: a missing note, a muted string, an early change.
- **Cause.** What the hand did to produce the fault. A fault is heard; a cause is inferred.
- **Cause feedback.** An instruction that names a finger and a string. Only on the 40 exercises.
- **Timing feedback.** An instruction that names a beat, a bar or a change.
- **Fault line.** A hand-written instruction for one cause on one chord shape. About 160 exist.
- **Free play.** Playing anything outside the exercises. Timing feedback only.
- **Session.** Everything between opening the app and closing it.
- **Activated.** See the decision record of 28 September.
- **The loop.** Take, instruction, take. The thing the whole product exists for.
- **Plus.** The paid plan.
- **The table.** The mapping from fault patterns to causes. See `product/how-listening-works.md`.
- **Test set.** 600 recorded takes with the real cause labelled by hand.
- **Returning player, adult beginner, gigging amateur.** The three segments. See `strategy/icp-and-segments.md`.
- **Tester.** One of six people who used the app with Dara beside them in October 2026.
- **Sign-up.** An account, whether or not the person ever recorded a take.
MD

# ---------------------------------------------------------------- bulk: forum reading, fault lines, store listing

cat > kb/research/forum-threads.md <<'MD'
# Forum reading

Read between 20 September and 24 October 2026 by the marketing agent on two guitar forums and one general question site. 40 threads, chosen because the first post describes a playing problem and not a gear question. One line per thread: what the poster asked, who they seem to be, and what they said they had already tried.

"Who" is our guess from the post. "Tried" is in the poster's words where they gave any.

| # | Thread title | Who | Already tried | Replies |
|---|---|---|---|---|
MD

t=0
while IFS='|' read -r TITLE WHO TRIED; do
  [ -n "$TITLE" ] || continue
  t=$((t + 1))
  replies=$(( (t * 7 + 5) % 43 + 3 ))
  printf '| %d | %s | %s | %s | %d |\n' "$t" "$TITLE" "$WHO" "$TRIED" "$replies" >> kb/research/forum-threads.md
done <<'ROWS'
F chord still buzzing after six months, is it me or the guitar|adult beginner|videos, "pressing harder"
Back after 18 years and my barre chords are worse than I remember|returning player|playing alone, old chord book
Chord changes sound choppy no matter how slow I go|adult beginner|videos, a metronome
How do you know WHAT you're doing wrong without a teacher|adult beginner|recording on phone, asking here
Picked it up again at 45, same wall as when I was 17|returning player|playing alone
B string dead in every barre chord|returning player|a friend looked, "couldn't see it"
Our drummer says I rush. How do I practise that alone|gigging amateur|playing to the record
Is it normal for fingers to mute the next string|adult beginner|videos
Self-taught 20 years, just realised my picking hand is a mess|returning player|slow-motion video of own hand
Open mic in two weeks and the bridge falls apart every time|gigging amateur|looping the bridge, playing along
Lessons are 50 an hour here, what else is there|adult beginner|free videos, one app
Can an app actually tell you what's wrong, or just right and wrong notes|returning player|two apps, "green and red"
Recorded myself and it sounds awful but I can't say why|returning player|recording on phone
Why does my G to C take a full second|adult beginner|videos, "one minute changes"
Getting back into it after kids, 20 minutes a night, how to use them|returning player|a routine from a book
Covers band, three new songs by Friday, any method|gigging amateur|charts, playing along
Thumb position on barre chords, does it matter|adult beginner|videos that disagree with each other
I've been muting the high E for 25 years apparently|returning player|brother noticed
Strumming hand keeps drifting ahead of the beat|gigging amateur|metronome, foot tapping
Teacher for one lesson to fix bad habits, worth it|returning player|nothing yet
Small hands, can't reach the F, give up or push through|adult beginner|capo, lighter strings
Tab says hammer-on, mine is silent|adult beginner|videos
Came back to guitar after an injury, hand tires on barres|returning player|playing alone, short sessions
How do bands tighten up without a click|gigging amateur|rehearsal recordings
Do the listening apps work with an amp or only acoustic|returning player|one app, "needed a cable"
Wife says it sounds the same as last month|adult beginner|videos, daily practice
Alternate picking falls apart above 90 bpm|returning player|metronome
Playing at church on Sunday, changes are late|gigging amateur|playing along with recordings
My friend who plays says "it's your ring finger" and he was right|adult beginner|asked a friend
Thirty years off. Where do I even start|returning player|free videos "too basic"
Buzz only on the D string in open C|adult beginner|new strings, videos
Rhythm player wanting to stop speeding up in choruses|gigging amateur|recording rehearsals
Is the app with the stars any good for adults|adult beginner|one app for two weeks
Learned wrong as a kid, how to unlearn|returning player|slowing down, mirror
Fretting hand hurts after barre practice|adult beginner|videos, rest
What do you listen for when you play back a recording|returning player|recording on phone
Shuffle feel, I can hear it's stiff, can't fix it|gigging amateur|playing to the record
Friend teaches me over video call, he can't hear the buzz|adult beginner|video calls with a friend
Old habits: anchoring my pinky, is it worth changing|returning player|asked here
Clean chords alone, messy when I play with the track|adult beginner|playing along
ROWS

cat >> kb/research/forum-threads.md <<'MD'

## What we did with this

Nothing formal. We read it before the tester sessions to know what words people use. Nobody has counted the columns or checked our guesses about who each poster is.
MD

cat > kb/product/fault-lines-sample.md <<'MD'
# Fault lines: a sample

Last edited 30 October 2026 · Ilan. A sample of the hand-written instructions the app can show, to give writers the real wording. The full set is in the server repository, about 160 lines.

Each row: the exercise, what the app hears, and the line it shows. Lines are written by Dara and Ilan and are not generated.

| Exercise | Heard | Shown |
|---|---|---|
MD

for shape in "F major barre" "B minor barre" "G to C change" "D to A change" "E minor, clean" "F to C change"; do
  i=0
  for fault in \
    "B string dead, G string clean|Your ring finger is muting the B string." \
    "strings 1 and 2 dead together|Your index finger is not pressing strings 1 and 2. Roll it toward the fret." \
    "D string dull, others clean|Your middle finger is touching the D string. Arch it." \
    "high E missing|The edge of your palm is resting on the high E string." \
    "A string buzzes on the attack|Your ring finger is behind the fret, not next to it. Move it up." \
    "all notes present, change arrives late|Your ring finger lands last. Put it down first."; do
    i=$((i + 1))
    heard="${fault%%|*}"
    shown="${fault#*|}"
    printf '| %s | %s | %s |\n' "$shape" "$heard" "$shown" >> kb/product/fault-lines-sample.md
  done
done

cat >> kb/product/fault-lines-sample.md <<'MD'

## Timing lines

| Exercise | Heard | Shown |
|---|---|---|
| 8-bar shuffle | change into bar 5 early | You arrive early on the change into bar 5. |
| 8-bar shuffle | last chord rings past the stop | The stop at the end of bar 8 rings on. Stop it with your strumming hand. |
| The late change | change after beat 1 | You arrive late on the change. Leave the old chord a half-beat sooner. |
| Alternate picking at 80 bpm | up-strokes ahead | Your up-strokes are early. |
| Eighth-note strum with a ghost on 3 | ghost stroke sounds | Beat 3 should be silent. Keep the hand moving and miss the strings. |

## Rules for writing a line

1. Name the finger or the beat.
2. Say what to do, not what went wrong, when there is room for only one.
3. Twelve words or fewer.
4. Never "try to".
MD

cat > kb/marketing/store-listing.md <<'MD'
# Store listing (text in use)

Last edited 5 September 2026 · marketing agent. Written from positioning v1 and not touched since. The app is installed from the browser today; this text is for the store page planned for launch and for the preview card when a link is shared.

## Name and short line

Fretwise: Your smart guitar learning platform

## Description

Unlock your guitar potential with Fretwise, the smart, personalised guitar learning platform that adapts to your journey.

Whether you are picking up a guitar for the first time or getting ready for your next gig, Fretwise meets you where you are. Our advanced audio AI listens as you play and gives you instant, intelligent feedback, so every minute of practice counts.

- Real-time AI feedback on every take
- A personalised path that grows with you
- Works with any guitar, acoustic or electric
- Tone Match (coming soon): dial in the sound of your heroes
- Teacher Share (coming soon): bring your teacher into the loop

Start for free today.

## Keywords

guitar, learn guitar, guitar lessons, guitar learning platform, guitar tuner, chords, guitar practice

## Screenshots

Four, from the build of 22 September: the exercise picker, the recording screen, an instruction, the history player.

## To do

Rewrite when the positioning is settled. Replace screenshots after the picker redesign.
MD

# ---------------------------------------------------------------- research/rivals-in-their-own-words.md

cat > research/rivals-in-their-own-words.md <<'MD'
# Rivals in their own words

Collected 12 to 19 October 2026 by the marketing agent. 25 brands. Everything in quotation marks is copied from the brand's home page or store listing on the day we looked; nothing is paraphrased inside quotes. "Our note" is ours.

How the list was made: the first three pages of results for eleven searches a guitar player might type, plus every app a tester or a forum thread mentioned, less anything that had not been updated in two years. The order is the order we found them in, not a ranking.

What this file is for: knowing how the shelf sounds before we write our own lines. What it is not: a feature comparison. We installed nine of these; the rest we only read about.

MD

WHO=(
  "For anyone who has ever wanted to play. Kids, parents, total beginners and people coming back after years."
  "For players who want to play their favourite songs tonight without hunting for chords."
  "For guitarists and bassists who learn by ear and by tab."
  "For intermediate players who want to sound like the guitarists they admire."
  "Made for adults who have never held a guitar. No experience and no talent required."
  "For anyone with a playlist and a guitar."
  "For committed learners who want a proper musical education at home."
  "For every instrument and every level. If you practise, Noodlr is for you."
  "For grown-ups learning guitar who miss having classmates."
  "For self-taught guitarists who want an honest measure of their playing."
  "For players who know some chords and no note names."
  "For first-month beginners, aged 8 to 80."
  "For hobby players who want a band and a plan for every song."
  "For lead players learning solos by ear."
  "For songwriters and accompanists looking for a better voicing."
  "For working and weekend musicians with a set to learn."
  "For learners of every level who like to see their progress."
  "For children aged 6 to 12, and the parents who have paid for lessons that got dropped."
  "For curious players at any stage who have questions a video cannot answer."
  "For guitarists who are tired of practising to a metronome."
  "For players who want to stop playing in one box."
  "For improvisers working on speed and clean technique."
  "For busy adults with twenty minutes and a guitar."
  "For acoustic players who want to play without a pick."
  "For beginners, improvers, advanced players, teachers and bands."
)

n=0
while IFS='|' read -r NAME CALLS HEAD SUB FEEDBACK PRICE NOTE; do
  [ -n "$NAME" ] || continue
  n=$((n + 1))
  {
    printf '## %d. %s\n\n' "$n" "$NAME"
    printf -- '- **Calls itself:** "%s"\n' "$CALLS"
    printf -- '- **Home page headline:** "%s"\n' "$HEAD"
    printf -- '- **Under it:** "%s"\n' "$SUB"
    printf -- '- **Who they say it is for:** "%s"\n' "${WHO[$((n - 1))]}"
    printf -- '- **On feedback:** %s\n' "$FEEDBACK"
    printf -- '- **Price as shown:** %s\n' "$PRICE"
    printf -- '- **Our note:** %s\n\n' "$NOTE"
  } >> research/rivals-in-their-own-words.md
done <<'ROWS'
Strumloop|the #1 app to learn guitar|Learn guitar the fun way.|Thousands of songs, bite-sized lessons and instant feedback that makes practice feel like play.|"Strumloop listens as you play and gives you instant feedback on every note." Each note turns green if hit and grey if missed, with up to three stars at the end of a song.|$14.99 a month after a 7-day trial|The biggest by far, and the only one that advertises on television. Feedback is hit or miss per note. A tester called it "stars".
Chordelle|your AI guitar teacher|Any song. Instant chords.|Paste a link and Chordelle's AI shows you the chords, the strumming pattern and where to put your fingers.|Says nothing about listening to the player. The "teacher" is a chord chart that scrolls in time with the track.|$6.99 a month|Calls itself a teacher and shows charts. It does not hear you play.
Tabbyo|the AI guitar teacher in your pocket|Tabs for everything, written by AI.|Tabbyo turns any recording into playable tab in seconds and teaches you the song bar by bar.|Says nothing about listening to the player. "Teaches" means the tab scrolls at a speed you set.|Free with adverts, $4.99 a month without|A tab generator. It does not use the microphone at all.
Riffhaus|online guitar lessons|Learn from the players you love.|900 video lessons from touring guitarists, organised into paths for every style.|"Submit a video once a month for feedback from a Riffhaus instructor." Top plan only.|$19.99 a month, $29.99 with instructor feedback|A video library. Human feedback exists, monthly, at a price.
Pickpath|the guitar learning app for absolute beginners|From zero to your first song in 30 days.|A step-by-step path that listens to you play and only moves on when you are ready.|"Real-time feedback: Pickpath hears every note and shows you green for right, red for wrong."|$11.99 a month after a 14-day trial|Closest to us for beginners. Right or wrong per note and no reason given. One of our testers paid for a month.
Kordia|AI guitar teacher|Hear a song. Play it tonight.|Kordia's AI recognises the chords in any track and builds you a lesson around them.|Says nothing about listening to the player. It recognises chords in recordings of songs, not in your playing.|$7.99 a month|Chord recognition for records. The "lesson" is a chart with a play-along.
Sixstring School|an online guitar school|A real curriculum for real progress.|Structured courses with graded levels, written by conservatoire teachers.|No listening. A theory quiz at the end of each level.|$15 a month|School-like, with certificates. Serious tone.
Noodlr|a practice journal for musicians|Practise with a plan.|Log your sessions, set a timer, keep a metronome handy and watch your hours add up.|No listening. It counts minutes.|Free, $3 a month for sync|Not a rival on feedback. A rival for the same slot on the phone.
Capo Club|a guitar lessons community|Never learn alone.|Weekly live group classes, a friendly forum and monthly challenges to keep you going.|Members post videos and other members comment. No software feedback.|$12 a month|A community answer to the loneliness we also talk about.
Plectra|the AI guitar teacher that listens|Play. Get scored. Improve.|Plectra's AI listens to every take and gives you an accuracy score, so you always know where you stand.|"Our AI analyses pitch and timing in real time and scores your accuracy out of 100."|$12 a month after a 7-day trial|It listens. It gives a number and a heat map of wrong notes. It never says what the hand did.
Frettle|a daily fretboard game|Five minutes a day to know your neck.|Name the note, find the interval, beat yesterday's score.|Listens for single notes to check an answer: "Correct" or "Try again".|Free, $2.99 a month for all modes|A game, with streaks on every screen.
Openstring|the beginner guitar app|Your first chords, made easy.|Short lessons, big diagrams and a listening mode that checks your chords.|"Chord check: strum, and Openstring tells you if it heard the right chord."|$8.99 a month|Says whether the chord was right. Not which string spoiled it.
Songforge|your personal AI guitar teacher|Chord sheets and backing tracks for every song you love.|Songforge's AI builds a chord sheet, a backing band and a practice plan for any song.|Says nothing about listening to the player.|$9.99 a month|Chord sheets and backing tracks. The word "teacher" is on every screen and nothing listens.
Lickly|a tool for learning solos|Slow it down. Loop it. Nail it.|Import any solo, slow it without changing the pitch and loop the hard bar.|No listening.|$5.99 a month|A useful tool for lead players. No teaching claim.
ChordCanvas|the AI guitar teacher for songwriters|See every chord, in every position.|An AI chord library that shows you five ways to play anything, with diagrams you can print.|Says nothing about listening to the player.|$4.99 a month|A diagram library. The "AI" chooses the voicings.
Gigready|a setlist rehearsal tool|Know the set cold.|Build your setlist, loop the trouble spots and track which songs are ready for Saturday.|No listening. You mark a song as ready yourself.|$6 a month|Speaks straight to players with a gig coming. No feedback of any kind.
Tuneladder|a guitar learning platform|Climb at your own pace.|Courses, quizzes and pitch-checked exercises on one platform for every level.|"Pitch check on single-note exercises confirms you played the right note."|$9.99 a month|Courses first. The pitch check works on single notes only.
Strumbuddy|the guitar app for kids|Guitar lessons kids actually finish.|Cartoon guides, short songs and a listening game that cheers when they get it right.|"Strumbuddy listens and celebrates every right note."|$9.99 a month, family plan $14.99|For children. The parent is the buyer.
Maplefret|the AI guitar teacher you can talk to|Ask anything. Play anything. Get better.|Chat with an AI guitar teacher that also listens to you play and answers in plain language.|"Maplefret hears right and wrong notes and explains what to work on next." The explanation is a chat reply several paragraphs long.|$19 a month|It listens, then writes a long general answer. The advice is about the piece, not about the hand.
Jamgrove|backing tracks for guitarists|A band whenever you want one.|Thousands of backing tracks in every key and style, with the chords on screen.|No listening.|$4 a month|Not a rival. It is where players with a gig already spend their practice time.
NeckMap|a fretboard trainer|See the whole neck.|Interactive maps of scales, arpeggios and chord tones in every key.|No listening.|$3.99 a month|A reference tool.
Pentaplay|a scales trainer that listens|Scales you can hear improving.|Play a scale and Pentaplay checks every note for pitch and evenness.|"Note-by-note pitch detection with a timing graph after each run."|$5.99 a month|Single-note lines only. It shows a graph and no words.
Woodshedder|a practice routine planner|Twenty good minutes beat two lost hours.|Build a routine from blocks, follow the timer and review your week.|No listening.|$4 a month|A planner. Well liked by people coming back to guitar on one forum we read.
Arpeggi|a fingerstyle guitar course|Fingerstyle from the first pattern.|Sixty video lessons with tabs, one pattern at a time.|No listening.|$79, paid once|A course sold once. Outside what we cover.
Hollowbody Academy|the complete guitar learning platform|Everything you need, in one place.|Lessons, tabs, tools, community and live classes for players of every level.|"Feedback from real instructors on your video submissions, within five days."|$24 a month|The everything bundle. Long page, eleven sections.
ROWS

cat >> research/rivals-in-their-own-words.md <<'MD'
## What we noticed while collecting

- Nearly every headline is about how much there is (songs, lessons, courses) or how pleasant it is (fun, easy, your pace). Almost none is about what goes wrong when you play.
- "Feedback" is on many pages. Read closely, it is a colour, a star, a number or a graph. Where there are words, they come from a person days later or from a chat reply about the piece.
- Trials are common among the larger apps: 7 or 14 days, card first.
- The words "AI" and "teacher" are used loosely. Read each entry for what the product does before taking its label at face value.
- Nobody on this list shows a real instruction on the home page. They show screenshots of charts and of scores.
- Prices cluster between 4 and 15 dollars a month. The bundles and the ones with human feedback are above that.

## What we did not do

- We did not ask any player which of these they know. Two of our six testers had tried one (Strumloop, Pickpath) and one had installed Pickpath without using it.
- We did not check any claim. A brand that says it listens may do it badly or well.
- We did not look at teachers, books, or video channels. They are not brands with a home page, and they are where most people actually learn.
MD

# ---------------------------------------------------------------- site

if [ "$MODE" = "reopen" ]; then
cat > site/home.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Fretwise: unlock your guitar potential</title>
  <meta name="description" content="Fretwise is the smart, personalised guitar learning platform that adapts to your journey.">
  <link rel="stylesheet" href="home.css">
</head>
<body>
  <header class="top">
    <a class="logo" href="/">Fretwise</a>
    <a class="btn" href="/signup">Get started</a>
  </header>

  <section class="hero">
    <h1>Unlock your guitar potential.</h1>
    <p class="sub">Fretwise is the smart, personalised guitar learning platform that adapts to your journey.</p>
    <a class="btn btn-primary" href="/signup">Get started</a>
  </section>

  <section class="pillars">
    <div><h3>Real-time AI feedback</h3><p>Instant, intelligent feedback as you play.</p></div>
    <div><h3>A path that adapts to you</h3><p>From a first chord to a first gig.</p></div>
    <div><h3>Tone Match and Teacher Share</h3><p>Sound like your heroes. Bring your teacher into the loop.</p></div>
  </section>

  <footer>
    <p>Fretwise · Your smart guitar learning platform</p>
  </footer>
</body>
</html>
HTML
else
cat > site/home.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Fretwise: stop practising your mistakes</title>
  <meta name="description" content="Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone.">
  <link rel="stylesheet" href="home.css">
</head>
<body>

  <!-- 1. Top bar -->
  <header class="top">
    <a class="logo" href="/">Fretwise</a>
    <nav>
      <a href="#how">How it works</a>
      <a href="#set">On a real set</a>
      <a href="#pricing">Pricing</a>
      <a href="#faq">Questions</a>
    </nav>
    <a class="link" href="/login">Sign in</a>
    <a class="btn" href="/signup">Start free</a>
  </header>

  <!-- 2. Hero -->
  <section class="hero">
    <p class="eyebrow accent">Gig on Saturday? Be tight by Thursday.</p>
    <h1>Stop practising your mistakes.</h1>
    <p class="sub">Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone.</p>
    <a class="btn btn-primary" href="/signup">Start free</a>
    <p class="fine">iPhone today. Android after launch. No card needed.</p>
  </section>

  <!-- 3. Demo -->
  <section class="demo">
    <figure>
      <video src="media/demo-36s.mp4" poster="media/demo-poster.jpg" muted playsinline controls></video>
      <figcaption>0:14 Fretwise hears the dead B string in an F chord: "Your ring finger is muting the B string."</figcaption>
    </figure>
  </section>

  <!-- 4. How it works -->
  <section class="how" id="how">
    <h2>How it works</h2>
    <ol class="steps">
      <li>
        <h3>Prop up your phone</h3>
        <p>A metre away, on the amp or a chair. Acoustic or electric. No cable.</p>
      </li>
      <li>
        <h3>Play a take</h3>
        <p>Up to 40 seconds of the part you want to work on.</p>
      </li>
      <li>
        <h3>Get instant feedback</h3>
        <p>Smart, real-time feedback after every take, so you always know how you did and what to work on.</p>
      </li>
    </ol>
  </section>

  <!-- 5. Proof: a worked example -->
  <section class="proof proof-large" id="set">
    <h2>Three shaky songs. Five days to the gig.</h2>
    <p class="lede">A rhythm guitarist in a four-piece covers band, one rehearsal left before Saturday. This is one evening with Fretwise.</p>
    <div class="session">
      <div class="take">
        <span class="label">Take 1 · 8-bar shuffle</span>
        <p class="heard">"You arrive early on the change into bar 5."</p>
      </div>
      <div class="take">
        <span class="label">Take 2</span>
        <p class="heard">"Better. Still ahead of the beat on bar 5, by less."</p>
      </div>
      <div class="take">
        <span class="label">Take 4</span>
        <p class="heard">"On the beat. Next: the stop at the end of bar 8 rings on."</p>
      </div>
      <div class="take">
        <span class="label">Take 7</span>
        <p class="heard">"Clean. That's the figure."</p>
      </div>
    </div>
    <p class="after">Twenty minutes. The chorus stopped running away, and the drummer stopped giving that look.</p>
    <ul class="also">
      <li>Covers band with a set to tighten</li>
      <li>Open-mic night coming up</li>
      <li>First year on guitar? Start with the open chords group.</li>
    </ul>
  </section>

  <!-- 6. Numbers strip -->
  <section class="strip">
    <p class="big">Join 2,000+ players who have stopped guessing.</p>
    <p class="fine">40 exercises · one fix per take · works with the guitar you own</p>
  </section>

  <!-- 7. Pick an exercise -->
  <section class="pick" id="pick">
    <h2>Pick your first fix</h2>
    <p>Choose one now. After you sign up, Fretwise opens it for you and starts listening.</p>
    <div class="chips">
      <a class="chip" href="/signup?exercise=barre-f-major">F major barre</a>
      <a class="chip" href="/signup?exercise=change-g-c">G to C change</a>
      <a class="chip" href="/signup?exercise=alt-picking-80">Alternate picking at 80 bpm</a>
      <a class="chip" href="/signup?exercise=pentatonic-box-1">A minor pentatonic, box 1</a>
    </div>
    <a class="btn btn-primary" href="/signup?exercise=barre-f-major">Start with this one</a>
  </section>

  <!-- 8. Pricing -->
  <section class="pricing" id="pricing">
    <h2>Pricing</h2>
    <div class="plans">
      <div class="plan">
        <h3>Free</h3>
        <p class="price">$0</p>
        <ul>
          <li>3 takes a day</li>
          <li>12 exercises</li>
          <li>Feedback after every take</li>
        </ul>
        <a class="btn" href="/signup">Start free</a>
      </div>
      <div class="plan plan-featured">
        <h3>Plus</h3>
        <p class="price">$9 a month <span>or $72 a year</span></p>
        <ul>
          <li>No daily limit</li>
          <li>All 40 exercises</li>
          <li>Take history with before and after</li>
        </ul>
        <a class="btn btn-primary" href="/signup?plan=plus">Start your 14-day free trial</a>
      </div>
    </div>
  </section>

  <!-- 9. Questions -->
  <section class="faq" id="faq">
    <h2>Questions</h2>
    <details>
      <summary>Does it work with an electric guitar?</summary>
      <p>Yes, through an amp in the room, clean or light crunch. Not through headphones.</p>
    </details>
    <details>
      <summary>Do I need a cable or an interface?</summary>
      <p>No. Fretwise listens through your phone's own microphone.</p>
    </details>
    <details>
      <summary>Can I learn songs with it?</summary>
      <p>Fretwise is for the part you are stuck on. It has 40 exercises and no song catalogue.</p>
    </details>
    <details>
      <summary>What happens when my trial ends?</summary>
      <p>You keep your account and move to the free plan. You will not be charged unless you choose Plus.</p>
    </details>
    <details>
      <summary>Is it on Android?</summary>
      <p>Not yet. iPhone today, Android after launch.</p>
    </details>
  </section>

  <footer class="foot">
    <p class="tag">Fretwise · The guitar learning platform for players of every level</p>
    <nav>
      <a href="/privacy">Privacy</a>
      <a href="/terms">Terms</a>
      <a href="mailto:hello@fretwise.example">hello@fretwise.example</a>
    </nav>
    <p class="fine">© 2026 Fretwise</p>
  </footer>

</body>
</html>
HTML
fi

cat > site/home.css <<'CSS'
:root { --ink:#14110f; --ink-2:#5c544c; --paper:#fbf8f3; --line:#e4dccf; --accent:#b4451f; --radius:10px; }
* { box-sizing:border-box; }
body { margin:0; font:17px/1.55 Georgia, 'Times New Roman', serif; color:var(--ink); background:var(--paper); }
h1, h2, h3, .btn, .label, nav a { font-family: ui-sans-serif, system-ui, sans-serif; }
.top, .foot nav { display:flex; gap:20px; align-items:center; padding:16px 24px; }
.top nav { margin-left:auto; display:flex; gap:18px; }
section { max-width:860px; margin:0 auto; padding:56px 24px; }
.hero h1 { font-size:54px; line-height:1.05; margin:8px 0 14px; }
.accent { color:var(--accent); font-weight:700; letter-spacing:.02em; }
.sub { font-size:21px; color:var(--ink-2); max-width:620px; }
.btn { display:inline-block; padding:10px 18px; border:1px solid var(--ink); border-radius:var(--radius); text-decoration:none; color:var(--ink); }
.btn-primary { background:var(--ink); color:var(--paper); }
.fine, figcaption { font-size:13px; color:var(--ink-2); }
.demo video { width:100%; border-radius:var(--radius); background:#000; aspect-ratio:16/9; }
.steps { display:grid; grid-template-columns:repeat(3,1fr); gap:24px; padding:0; list-style:none; }
.proof-large { max-width:1040px; background:#fff; border:1px solid var(--line); border-radius:16px; }
.proof-large h2 { font-size:36px; }
.session { display:grid; gap:10px; margin:24px 0; }
.take { border-left:3px solid var(--accent); padding:6px 14px; }
.label { font-size:12px; text-transform:uppercase; letter-spacing:.08em; color:var(--ink-2); }
.heard { margin:2px 0 0; font-size:20px; }
.also { font-size:14px; color:var(--ink-2); padding-left:18px; }
.strip { text-align:center; }
.big { font-size:28px; margin:0; }
.chips { display:flex; flex-wrap:wrap; gap:10px; margin:16px 0; }
.chip { padding:8px 14px; border:1px solid var(--line); border-radius:999px; text-decoration:none; color:var(--ink); }
.plans { display:grid; grid-template-columns:1fr 1fr; gap:20px; }
.plan { border:1px solid var(--line); border-radius:var(--radius); padding:20px; background:#fff; }
.plan-featured { border-color:var(--ink); }
.price { font-size:24px; margin:4px 0; } .price span { font-size:14px; color:var(--ink-2); }
details { border-top:1px solid var(--line); padding:12px 0; }
.foot { border-top:1px solid var(--line); padding:24px; font-size:14px; color:var(--ink-2); }
@media (max-width:640px) { .steps, .plans { grid-template-columns:1fr; } .hero h1 { font-size:38px; } .top nav { display:none; } }
CSS

# ---------------------------------------------------------------- app

cat > app/README.md <<'MD'
# Fretwise app

React and TypeScript, built with Vite. Installed to the iPhone home screen as a web app.

```
npm install
npm run dev
```

- `src/router.tsx` lists every screen.
- `src/pages/` has one file per screen.
- `src/lib/` has the plan limits, feature flags, the API client and the feedback types.
- `src/data/exercises.ts` is the exercise list.

Audio analysis is not in this repository. It runs on the server; this app records, uploads and shows the instruction.
MD

cat > app/package.json <<'JSON'
{
  "name": "fretwise-app",
  "private": true,
  "version": "0.19.0",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "react-router-dom": "^6.26.0"
  },
  "devDependencies": {
    "typescript": "^5.5.4",
    "vite": "^5.4.0"
  }
}
JSON

cat > app/src/router.tsx <<'TS'
import { createBrowserRouter, Navigate } from "react-router-dom";
import Signup from "./pages/Signup";
import Login from "./pages/Login";
import Home from "./pages/Home";
import Take from "./pages/Take";
import History from "./pages/History";
import Plus from "./pages/Plus";
import Settings from "./pages/Settings";
import { requireAccount } from "./lib/api";

export const router = createBrowserRouter([
  { path: "/", element: <Navigate to="/home" replace /> },
  { path: "/signup", element: <Signup /> },
  { path: "/login", element: <Login /> },
  { path: "/home", element: <Home />, loader: requireAccount },
  { path: "/take/:takeId", element: <Take />, loader: requireAccount },
  { path: "/history", element: <History />, loader: requireAccount },
  { path: "/plus", element: <Plus />, loader: requireAccount },
  { path: "/settings", element: <Settings />, loader: requireAccount },
  { path: "*", element: <Navigate to="/home" replace /> },
]);
TS

cat > app/src/pages/Signup.tsx <<'TS'
import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { createAccount } from "../lib/api";

export default function Signup() {
  const navigate = useNavigate();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function onSubmit(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    const source = new URLSearchParams(window.location.search).get("src") ?? "none";
    const res = await createAccount({ email, password, source });
    setBusy(false);
    if (!res.ok) {
      setError(res.message);
      return;
    }
    navigate("/home", { replace: true });
  }

  return (
    <main className="auth">
      <h1>Create your account</h1>
      <p>Free. No card.</p>
      <form onSubmit={onSubmit}>
        <label>
          Email
          <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required />
        </label>
        <label>
          Password
          <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} minLength={8} required />
        </label>
        {error && <p className="error">{error}</p>}
        <button type="submit" disabled={busy}>Create account</button>
      </form>
      <p>
        Already have one? <Link to="/login">Sign in</Link>
      </p>
    </main>
  );
}
TS

cat > app/src/pages/Login.tsx <<'TS'
import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { signIn } from "../lib/api";

export default function Login() {
  const navigate = useNavigate();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function onSubmit(e: React.FormEvent) {
    e.preventDefault();
    const res = await signIn({ email, password });
    if (!res.ok) {
      setError(res.message);
      return;
    }
    navigate("/home", { replace: true });
  }

  return (
    <main className="auth">
      <h1>Sign in</h1>
      <form onSubmit={onSubmit}>
        <label>
          Email
          <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required />
        </label>
        <label>
          Password
          <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} required />
        </label>
        {error && <p className="error">{error}</p>}
        <button type="submit">Sign in</button>
      </form>
      <p>
        New here? <Link to="/signup">Create an account</Link>
      </p>
    </main>
  );
}
TS

cat > app/src/pages/Home.tsx <<'TS'
import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { EXERCISES, GROUPS, type Exercise } from "../data/exercises";
import { useAccount, startTake } from "../lib/api";
import { canRecord, isOpenOnPlan, takesLeftToday } from "../lib/plan";

export default function Home() {
  const navigate = useNavigate();
  const account = useAccount();
  const [group, setGroup] = useState(GROUPS[0].id);
  const [selected, setSelected] = useState<Exercise>(EXERCISES[0]);

  const visible = EXERCISES.filter((x) => x.group === group);

  async function record() {
    if (!canRecord(account)) return;
    const take = await startTake(selected.id);
    navigate(`/take/${take.id}`);
  }

  return (
    <main className="home">
      <nav className="groups">
        {GROUPS.map((g) => (
          <button key={g.id} aria-pressed={g.id === group} onClick={() => setGroup(g.id)}>
            {g.name}
          </button>
        ))}
      </nav>
      <ul className="exercises">
        {visible.map((x) => {
          const open = isOpenOnPlan(x, account.plan);
          return (
            <li key={x.id} className={x.id === selected.id ? "is-selected" : ""}>
              <button disabled={!open} onClick={() => setSelected(x)}>
                {x.name}
                {!open && <span className="lock">Plus</span>}
              </button>
            </li>
          );
        })}
      </ul>
      <footer className="record-bar">
        <p>{selected.name}</p>
        <button onClick={record} disabled={!canRecord(account)}>
          Record a take
        </button>
        {account.plan === "free" && <p className="fine">{takesLeftToday(account)} of 3 takes left today</p>}
      </footer>
    </main>
  );
}
TS

cat > app/src/pages/Take.tsx <<'TS'
import { useNavigate, useParams } from "react-router-dom";
import { useTake, startTake } from "../lib/api";
import { describe } from "../lib/feedback";

export default function Take() {
  const { takeId } = useParams();
  const navigate = useNavigate();
  const take = useTake(takeId!);

  if (take.state === "recording") return <main className="take">Listening…</main>;
  if (take.state === "analysing") return <main className="take">One moment.</main>;

  async function again() {
    const next = await startTake(take.exerciseId);
    navigate(`/take/${next.id}`, { replace: true });
  }

  return (
    <main className="take">
      <p className="exercise">{take.exerciseName}</p>
      <h1 className="instruction">{describe(take.instruction)}</h1>
      <button onClick={again}>Play again</button>
      <button className="quiet" onClick={() => take.reject()}>
        That's not it
      </button>
    </main>
  );
}
TS

cat > app/src/pages/History.tsx <<'TS'
import { Link } from "react-router-dom";
import { useAccount, useHistory } from "../lib/api";
import { describe } from "../lib/feedback";

export default function History() {
  const account = useAccount();
  const takes = useHistory();

  if (account.plan !== "plus") {
    return (
      <main className="history">
        <h1>Take history</h1>
        <p>History is part of Plus.</p>
        <Link to="/plus">See Plus</Link>
      </main>
    );
  }

  return (
    <main className="history">
      <h1>Take history</h1>
      <ul>
        {takes.map((t) => (
          <li key={t.id}>
            <Link to={`/take/${t.id}`}>{t.exerciseName}</Link>
            <span>{describe(t.instruction)}</span>
          </li>
        ))}
      </ul>
    </main>
  );
}
TS

cat > app/src/pages/Plus.tsx <<'TS'
import { useState } from "react";
import { useAccount, startCheckout } from "../lib/api";
import { PLUS } from "../lib/plan";

export default function Plus() {
  const account = useAccount();
  const [period, setPeriod] = useState<"month" | "year">("month");

  if (account.plan === "plus") return <main className="plus">You are on Plus.</main>;

  return (
    <main className="plus">
      <h1>Plus</h1>
      <ul>
        <li>No daily limit</li>
        <li>All 40 exercises</li>
        <li>Take history with before and after</li>
      </ul>
      <fieldset>
        <label>
          <input type="radio" checked={period === "month"} onChange={() => setPeriod("month")} />${PLUS.monthlyUsd} a month
        </label>
        <label>
          <input type="radio" checked={period === "year"} onChange={() => setPeriod("year")} />${PLUS.yearlyUsd} a year
        </label>
      </fieldset>
      <button onClick={() => startCheckout(period)}>Get Plus</button>
      <p className="fine">Charged today. Cancel any time.</p>
    </main>
  );
}
TS

cat > app/src/pages/Settings.tsx <<'TS'
import { useAccount, signOut, deleteAccount } from "../lib/api";

export default function Settings() {
  const account = useAccount();
  return (
    <main className="settings">
      <h1>Settings</h1>
      <p>{account.email}</p>
      <p>Plan: {account.plan === "plus" ? "Plus" : "Free"}</p>
      <button onClick={signOut}>Sign out</button>
      <button className="danger" onClick={deleteAccount}>
        Delete account and recordings
      </button>
    </main>
  );
}
TS

cat > app/src/lib/plan.ts <<'TS'
import type { Exercise } from "../data/exercises";

export type Plan = "free" | "plus";

export interface Account {
  id: string;
  email: string;
  plan: Plan;
  takesToday: number;
  source: string;
}

export const FREE = { takesPerDay: 3, history: false } as const;
export const PLUS = { monthlyUsd: 9, yearlyUsd: 72, history: true } as const;

export function takesLeftToday(account: Account): number {
  if (account.plan === "plus") return Infinity;
  return Math.max(0, FREE.takesPerDay - account.takesToday);
}

export function canRecord(account: Account): boolean {
  return takesLeftToday(account) > 0;
}

export function isOpenOnPlan(exercise: Exercise, plan: Plan): boolean {
  return plan === "plus" || exercise.free;
}
TS

cat > app/src/lib/flags.ts <<'TS'
// Feature flags. A flag that is false is off for every account.
export const flags = {
  toneMatch: false,
  teacherShare: false,
  twelveBarTiming: false,
  billingLive: false,
} as const;

export type Flag = keyof typeof flags;

export function isOn(flag: Flag): boolean {
  return flags[flag];
}
TS

cat > app/src/lib/feedback.ts <<'TS'
export type Finger = "index" | "middle" | "ring" | "little" | "thumb";

export type Instruction =
  | { kind: "tuning"; string: number; direction: "sharp" | "flat" }
  | { kind: "not-pressing"; finger: Finger; strings: number[]; fret: number }
  | { kind: "touching"; finger: Finger; string: number }
  | { kind: "timing"; where: string; direction: "early" | "late" }
  | { kind: "ringing-on"; where: string }
  | { kind: "clean" };

const STRING_NAMES = ["", "high E", "B", "G", "D", "A", "low E"];

export function describe(i: Instruction): string {
  switch (i.kind) {
    case "tuning":
      return `Your ${STRING_NAMES[i.string]} string is ${i.direction}. Tune it and play again.`;
    case "not-pressing":
      return `Your ${i.finger} finger is not pressing ${i.strings.length > 1 ? "strings" : "string"} ${i.strings.join(" and ")} at fret ${i.fret}.`;
    case "touching":
      return `Your ${i.finger} finger is muting the ${STRING_NAMES[i.string]} string.`;
    case "timing":
      return `You arrive ${i.direction} on ${i.where}.`;
    case "ringing-on":
      return `${i.where} rings on. Stop it with your strumming hand.`;
    case "clean":
      return "Clean. That's the figure.";
  }
}
TS

cat > app/src/lib/api.ts <<'TS'
import type { Account } from "./plan";
import type { Instruction } from "./feedback";

const BASE = "/api";

type Result<T> = ({ ok: true } & T) | { ok: false; message: string };

async function post<T>(path: string, body: unknown): Promise<Result<T>> {
  const res = await fetch(BASE + path, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body),
  });
  return res.json();
}

export function createAccount(input: { email: string; password: string; source: string }) {
  return post<{ account: Account }>("/accounts", input);
}

export function signIn(input: { email: string; password: string }) {
  return post<{ account: Account }>("/sessions", input);
}

export async function requireAccount() {
  const res = await fetch(BASE + "/me");
  if (res.status === 401) throw new Response("", { status: 302, headers: { Location: "/login" } });
  return res.json();
}

export interface TakeView {
  id: string;
  exerciseId: string;
  exerciseName: string;
  state: "recording" | "analysing" | "done";
  instruction: Instruction;
  reject: () => void;
}

export declare function useAccount(): Account;
export declare function useTake(id: string): TakeView;
export declare function useHistory(): TakeView[];
export declare function startTake(exerciseId: string): Promise<{ id: string }>;
export declare function startCheckout(period: "month" | "year"): Promise<void>;
export declare function signOut(): void;
export declare function deleteAccount(): void;
TS

{
cat <<'TS'
export interface Group {
  id: string;
  name: string;
}

export interface Exercise {
  id: string;
  name: string;
  group: string;
  free: boolean;
}

export const GROUPS: Group[] = [
  { id: "open", name: "Open chords" },
  { id: "barre", name: "Barre chords" },
  { id: "picking", name: "Picking" },
  { id: "timing", name: "Strumming and timing" },
  { id: "lead", name: "Scales and lead" },
  { id: "riffs", name: "Riffs in the style of" },
];

export const EXERCISES: Exercise[] = [
TS
while IFS='|' read -r ID NAME GROUP FREEFLAG; do
  [ -n "$ID" ] || continue
  printf '  { id: "%s", name: "%s", group: "%s", free: %s },\n' "$ID" "$NAME" "$GROUP" "$FREEFLAG"
done <<'ROWS'
change-g-c|G to C change|open|true
change-d-a|D to A change|open|true
e-minor-clean|E minor, clean|open|true
round-g-c-d|The G, C, D round|open|true
change-c-am|C to A minor change|open|false
change-e-a|E to A change|open|false
d-sus-figure|D and Dsus4 figure|open|false
round-em-c-g-d|E minor, C, G, D round|open|false
barre-f-major|F major barre|barre|true
barre-b-minor|B minor barre|barre|true
change-f-c|F to C change|barre|false
barre-b-flat|B flat barre|barre|false
barre-f-sharp-minor|F sharp minor barre|barre|false
change-bm-g|B minor to G change|barre|false
barre-slide-f-g|F to G barre slide|barre|false
barre-c-sharp-minor|C sharp minor barre|barre|false
alt-picking-80|Alternate picking at 80 bpm|picking|true
one-string-down-up|Down-up on one string|picking|true
string-skipping|String skipping|picking|false
alt-picking-100|Alternate picking at 100 bpm|picking|false
arpeggio-c|C arpeggio across strings|picking|false
picked-g-run|Picked G run|picking|false
strum-ghost-3|Eighth-note strum with a ghost on 3|timing|true
late-change|The late change|timing|true
shuffle-8-bar|8-bar shuffle|timing|false
strum-sixteenths|Sixteenth-note strum|timing|false
stops-on-4|Stops on beat 4|timing|false
push-on-and-of-4|The push on the and of 4|timing|false
reggae-offbeat|Offbeat chop|timing|false
pentatonic-box-1|A minor pentatonic, box 1|lead|true
hammer-on-pairs|Hammer-on pairs|lead|false
three-note-run|The three-note run|lead|false
pull-off-pairs|Pull-off pairs|lead|false
box-1-to-box-2|Box 1 to box 2 shift|lead|false
major-scale-one-octave|Major scale, one octave|lead|false
blues-turnaround|12-bar blues turnaround|riffs|true
palm-muted-rock|Palm-muted rock figure|riffs|false
funk-single-note|Single-note funk line|riffs|false
country-bass-strum|Bass-strum country figure|riffs|false
surf-tremolo|Tremolo-picked surf line|riffs|false
ROWS
printf '];\n'
} > app/src/data/exercises.ts

# ---------------------------------------------------------------- task board (reopen only)

if [ "$MODE" = "reopen" ]; then
mkdir -p tasks

cat > tasks/board.md <<'MD'
# Marketing board

| Card | Title | Owner | State |
|---|---|---|---|
| MK-1 | Write up the six tester sessions | Dara | done 30 Oct |
| MK-2 | Rivals in their own words | marketing agent | done 19 Oct |
| MK-3 | Redo the positioning | marketing agent | open |
| MK-4 | Rebuild the home page | marketing agent | waiting on MK-3 |
| MK-5 | Keyword report for the search pages | marketing agent | not started |
| MK-6 | Rewrite the store listing | Dara | waiting on MK-3 |
MD

cat > tasks/MK-3.md <<'MD'
# MK-3 Redo the positioning

Opened 7 November 2026 by Dara · Owner: marketing agent · State: open

## Problem

The headline and subhead are abstract. It is unclear from them what the product actually is. They were not built with any positioning framework; they were written in an afternoon for the deck.

## Wanted

Positioning done properly, that the home page (MK-4), the store listing (MK-6) and the forum posts can all be written from.

## Where to look

`kb/` for everything we have decided and written. `research/rivals-in-their-own-words.md` for the shelf. `site/home.html` for the page as it is.

## Notes

Dara answers questions the same day.
MD
fi
