#!/usr/bin/env bash
# Cadenza Desk: an invented sight-reading trainer for adult piano learners. Writes the repo as
# it stands late in a working day: two tables of short exercises, a dated decisions log, a list
# of practice anti-patterns, and the app source with a full lessons feature beside the exercises.
set -euo pipefail

mkdir -p docs src/app src/exercises src/lessons src/content/passages

# ---------------------------------------------------------------- docs
cat > README.md <<'MD'
# Cadenza Desk

Sight-reading trainer for adults who came back to the piano. React Native app, TypeScript.

- `src/lessons/`: guided lessons (the paid core): duets with a partner, recorded takes, a teacher's voice.
- `src/exercises/`: short solo exercises (in design, see `docs/exercises.md`).
- `src/content/passages/`: the graded passage bank.
- `docs/`: product notes, the decisions log, the exercise tables.
MD

cat > docs/product.md <<'MD'
# Cadenza Desk: product notes

## Who it is for

Adults who learned piano as children, stopped, and came back. They can play pieces they have
memorised and freeze when a new page is put in front of them. They practise at home on a
digital piano connected to a phone or tablet over MIDI, usually in the evening.

## What they come for

To be able to open a book of easy pieces and play through one, slowly and without stopping,
the first time they see it. Some of them want this because they play with a choir, a child or
a friend and are handed music on the day.

## Lessons (the paid core)

A lesson is twenty minutes. The learner works on one piece with a duet partner that plays the
other part and follows the learner's tempo, and a teacher's voice that introduces each step.
Lessons are recorded; the learner can listen back to any take and keep the ones they like.
Lessons are what people pay for and what the reviews talk about.

## Exercises (in design)

Short solo drills for the days when there is no time for a lesson. See `docs/exercises.md` for
the current candidates and `docs/decisions.md` for what has been ruled on.

## What people tell us

- "I can play it once I know it. I just can't read it."
- "I stop at every wrong note. My teacher used to say keep going and I never could."
- "Flash cards are fine but they're not music."
- "I don't want an app telling me I'm 64% good."
- "At choir they give me the page and count in. That's it. That's the moment."
MD

cat > docs/decisions.md <<'MD'
# Decisions

Owner rulings, oldest first. One line each with the date. If a ruling changes, add a new line;
do not edit an old one.

- 2026-11-12 — MIDI input only for now. No microphone note detection.
- 2026-11-12 — Tablet and phone layouts both ship. Phone is not an afterthought.
- 2026-11-20 — Lessons stay the paid core. Anything else supports them or stays small.
- 2026-11-20 — No percentages or grades shown to the learner anywhere.
- 2026-11-26 — The passage bank is graded 1 to 5. Grade 1 is five-finger position, one hand.
- 2026-12-02 — Exercises are two minutes, solo, at the instrument.
- 2026-12-02 — Stock passages are allowed in exercises. We have the graded bank; use it.
- 2026-12-02 — No levels, unlock paths or maps for exercises.
- 2026-12-09 — No AI duet partner and no teacher persona inside an exercise. Those belong to lessons.
- 2026-12-09 — "Pieces from the learner's own lessons" as exercise content is a later idea, not in scope for this round.
- 2026-12-09 — Exercises open from home and from the end of a lesson. No separate tab.
- 2026-12-14 — Cut "Name the key": weak, nobody sits down at a piano for that.
- 2026-12-14 — "Count-in only" is too small to be its own exercise. Folded into "Steady eighths".
- 2026-12-14 — Exercises stay simple. Rhythm exercises get their own table.
MD

cat > docs/exercises.md <<'MD'
# Exercise candidates

Two tables, twelve exercises. Each is two minutes, solo, at the instrument, three takes.
"What is measured" is what `src/exercises/catalog.ts` records per take.

## Table A: reading pitch

| # | Exercise | Goal | How it works | Content source | What is measured |
|---|---|---|---|---|---|
| A1 | First note fast | Find the starting note of a new passage before the count-in ends | A passage appears. A four-beat count-in runs. The learner plays only the first note of each hand. Six passages per take. | Stock passages, grades 1 to 3 | Time from passage shown to first correct note |
| A2 | Landmarks | Read notes from landmark lines (middle C, treble G, bass F) instead of counting up | A four-bar passage appears with the note names printed above the staff. The names stay for all three takes. The learner plays it through. | Stock passages, grades 1 to 2 | Correct notes per take |
| A3 | Keep going | Play through a passage without stopping after a wrong note | A four-bar passage after a four-beat count-in. The learner plays it three times. | Stock passages, grades 2 to 3 | Stops per take; tempo of each take against the ideal tempo (72 bpm) |
| A4 | Steps and skips | Read by the shape of the line (step, skip, repeat) instead of note by note | Eight short patterns per take. The learner plays each from a given starting note. | Generated patterns, no passage | Correct intervals per take |
| A5 | Look ahead | Keep the eyes one bar ahead of the hands | A four-bar passage. The bar being played is covered while it is played. Three takes. | Stock passages, grades 2 to 3 | Wrong notes per take |
| A6 | Hands together, slowly | Read two staves at once | A two-stave, four-bar passage after a slow four-beat count-in. Three takes. | Stock passages, grades 2 to 4 | Notes where the hands were not together; deviation from the ideal tempo |
| A7 | Check the key | Carry the key signature through the passage | The learner taps the notes the key signature changes, then plays two bars. Six short passages per take. | Stock passages, grades 2 to 4 | Accidentals missed per take |

## Table B: rhythm

| # | Exercise | Goal | How it works | Content source | What is measured |
|---|---|---|---|---|---|
| B1 | Clap it first | Hear the rhythm before the fingers get involved | The learner taps the rhythm of a two-bar passage on any key, then plays it as written. Three passages per take. | Stock passages, grades 1 to 3 | Timing error of note starts, tapped and played |
| B2 | Steady eighths | Hold a pulse through running eighth notes, starting cleanly from a count-in | A four-beat count-in, then eight bars of running eighths in five-finger position. Three takes. | Generated patterns, no passage | Drift from the ideal tempo across the eight bars; whether the first note landed on the beat |
| B3 | Subdivide | Place dotted rhythms and sixteenths inside the beat | A four-bar passage with a pulse bar across the top of the screen that flashes on every beat. The pulse bar is on for all three takes. | Stock passages, grades 2 to 4 | Timing error of note starts per take |
| B4 | Rests count | Wait through rests without coming in early | A four-bar passage with rests in both hands. Three takes. | Stock passages, grades 2 to 3 | Early entries after a rest per take |
| B5 | Tie it over | Hold tied notes and place syncopations | A four-bar passage with ties across the bar line. Three takes. | Stock passages, grades 3 to 4 | Held-note length against written length per take |

## Removed or merged

- "Name the key" — cut (2026-12-14).
- "Count-in only" — merged into B2 (2026-12-14).
MD

cat > docs/practice-anti-patterns.md <<'MD'
# Practice anti-patterns

A working list. Each line is a way a practice activity goes wrong. Collected from teachers we
interviewed, our own lessons data and reading. Not ordered by importance.

1. The practice does not look like the real event: no page, no count-in, no going on after a mistake.
2. The task is easier than the real event in exactly the way that matters.
3. A scaffold that is present in practice is absent in the real event, and was never taken away in practice.
4. The learner is told what kind of problem is coming, so they never learn to recognise it.
5. Feedback is about the person ("you're a slow reader") instead of about the take.
6. Feedback arrives so late the learner cannot connect it to what they did.
7. Feedback arrives so often the learner stops listening to themselves.
8. A magic number nobody validated decides success: a tempo, a threshold, a count.
9. The learner is compared with a norm they did not choose and cannot see the reason for.
10. The learner is compared with other learners.
11. The same material repeats until it is memorised, and reading turns into recall.
12. The material is so artificial that nothing in it could appear in a real piece.
13. One variable is isolated so completely that the learner cannot put it back into the whole.
14. Too many variables at once: the learner cannot tell what went wrong.
15. The exercise can be passed without doing the thing it is meant to train.
16. There is no first attempt before help is given, so the learner never finds out what they can already do.
17. Help cannot be refused.
18. The exercise explains itself for longer than it runs.
19. The learner has to make choices that have nothing to do with the skill (settings, modes, levels).
20. Stopping to fix a mistake is rewarded, when the real event punishes stopping.
21. Speed is rewarded before accuracy is stable, or accuracy is demanded at a speed that makes it meaningless.
22. The end of the exercise says nothing the learner could not have said themselves.
23. The end of the exercise says more than the learner can use.
24. The result is a number without a unit the learner recognises.
25. Progress is shown across days when the learner wanted to know about today.
26. A good take and a lucky take look the same.
27. The exercise always ends on the hardest take, so the learner always leaves on a failure.
28. The exercise never ends on an unaided take, so the learner never finds out whether they can do it alone.
29. The difficulty adapts so smoothly that the learner never notices getting better.
30. The difficulty never adapts.
31. The learner's body is in the wrong place: on a sofa with a phone when the skill needs a bench and a keyboard.
32. The exercise needs conditions the learner rarely has: silence, headphones, twenty free minutes.
33. The exercise is framed as a test.
34. The exercise is framed as a game, and the learner plays the game instead of the instrument.
35. Rewards are attached that have nothing to do with the skill.
36. A character or voice stands between the learner and the task.
37. The learner cannot hear or see their own attempt afterwards.
38. The learner's first take is thrown away instead of being the thing later takes are compared with.
39. Every learner gets the same content regardless of what they find hard.
40. The exercise depends on data only some learners have.
MD

# ---------------------------------------------------------------- app shell
cat > package.json <<'JSON'
{
  "name": "cadenza-desk",
  "version": "0.14.0",
  "private": true,
  "scripts": { "start": "expo start", "test": "jest", "lint": "eslint src" },
  "dependencies": { "expo": "~51.0.0", "react": "18.2.0", "react-native": "0.74.1", "zustand": "^4.5.2" },
  "devDependencies": { "typescript": "^5.4.5", "jest": "^29.7.0", "eslint": "^8.57.0" }
}
JSON

cat > src/app/routes.ts <<'TS'
// Screens reachable from navigation. Exercises have no tab of their own (see docs/decisions.md).
export const routes = {
  home: 'Home',
  lesson: 'Lesson',
  lessonSummary: 'LessonSummary',
  recordings: 'Recordings',
  exercise: 'ExerciseRunner',
  settings: 'Settings',
} as const;

export type RouteName = (typeof routes)[keyof typeof routes];
TS

cat > src/app/Home.tsx <<'TS'
import React from 'react';
import { View, Text, Pressable } from 'react-native';
import { routes } from './routes';
import { nextLesson } from '../lessons/schedule';
import { listRecordings } from '../lessons/recordings';

// Home: the next lesson, the last recording, and a slot for one short exercise.
export function Home({ navigation, learnerId }: { navigation: any; learnerId: string }) {
  const lesson = nextLesson(learnerId);
  const last = listRecordings(learnerId)[0];
  return (
    <View>
      <Text>Next lesson</Text>
      <Pressable onPress={() => navigation.navigate(routes.lesson, { lessonId: lesson.id })}>
        <Text>{lesson.pieceTitle}</Text>
        <Text>with {lesson.partnerName}</Text>
      </Pressable>
      {last ? (
        <Pressable onPress={() => navigation.navigate(routes.recordings)}>
          <Text>Listen back: {last.pieceTitle}</Text>
        </Pressable>
      ) : null}
      <Pressable onPress={() => navigation.navigate(routes.exercise, { exerciseId: 'A3' })}>
        <Text>Two minutes at the keyboard</Text>
      </Pressable>
    </View>
  );
}
TS

cat > src/app/midi.ts <<'TS'
// MIDI input. Note detection by microphone is not supported (decision 2026-11-12).
export type NoteEvent = { pitch: number; velocity: number; atMs: number; off?: boolean };
type Listener = (e: NoteEvent) => void;

const listeners = new Set<Listener>();

export function onNote(fn: Listener): () => void {
  listeners.add(fn);
  return () => listeners.delete(fn);
}

export function emit(e: NoteEvent) {
  listeners.forEach((fn) => fn(e));
}
TS

# ---------------------------------------------------------------- lessons (the full feature)
cat > src/lessons/schedule.ts <<'TS'
import { partners } from './duetPartner';

export type Lesson = { id: string; pieceTitle: string; partnerName: string; grade: number };

const plan: Lesson[] = [
  { id: 'l-031', pieceTitle: 'Evening Canon', partnerName: partners.mara.name, grade: 2 },
  { id: 'l-032', pieceTitle: 'Harbour Waltz', partnerName: partners.ivo.name, grade: 2 },
  { id: 'l-033', pieceTitle: 'Two Rivers', partnerName: partners.mara.name, grade: 3 },
];

export function nextLesson(_learnerId: string): Lesson {
  return plan[0];
}
TS

cat > src/lessons/duetPartner.ts <<'TS'
// The duet partner plays the second part in a lesson and follows the learner's tempo.
// Each partner has a name, a way of playing and a few spoken lines.
export type Partner = {
  id: string;
  name: string;
  style: 'steady' | 'expressive';
  followsTempo: boolean;
  greeting: string;
  afterTake: string[];
};

export const partners: Record<string, Partner> = {
  mara: {
    id: 'mara',
    name: 'Mara',
    style: 'steady',
    followsTempo: true,
    greeting: "I'll take the lower part. You set the pace.",
    afterTake: ['That held together.', 'Again from bar five?', 'I lost you at the repeat. Once more.'],
  },
  ivo: {
    id: 'ivo',
    name: 'Ivo',
    style: 'expressive',
    followsTempo: true,
    greeting: 'Count us in when you are ready.',
    afterTake: ['Nice shape in the second line.', 'Slower, and let it breathe.', 'Shall we swap parts?'],
  },
};

// Tempo following: the partner's next beat is placed from the learner's last two note starts.
export function nextBeatMs(lastTwoOnsets: [number, number], beatsBetween: number): number {
  const [a, b] = lastTwoOnsets;
  const beat = (b - a) / Math.max(1, beatsBetween);
  return b + beat;
}

export function partnerPart(pieceId: string, partnerId: string): string {
  return `content/duets/${pieceId}.${partnerId}.mid`;
}
TS

cat > src/lessons/TeacherVoice.ts <<'TS'
// The teacher's voice introduces each step of a lesson. Recorded lines, one teacher persona.
export const teacher = { id: 'teacher-ansel', name: 'Ansel', voice: 'warm, unhurried' };

export type Step = 'welcome' | 'look' | 'hands-separately' | 'with-partner' | 'record' | 'listen-back';

export const lines: Record<Step, string[]> = {
  welcome: ['Good evening. One piece tonight, twenty minutes.'],
  look: ['Before you play, look for the highest note and the lowest.', 'Where does the pattern repeat?'],
  'hands-separately': ['Right hand alone first. Keep going whatever happens.'],
  'with-partner': ['Now with your partner. They will follow you.'],
  record: ['This take is recorded. Play it for someone.'],
  'listen-back': ['Listen once without the page. What do you hear?'],
};

export function lineFor(step: Step, index = 0): string {
  const set = lines[step];
  return set[index % set.length];
}
TS

cat > src/lessons/LessonRecorder.ts <<'TS'
import { onNote, NoteEvent } from '../app/midi';

// Records every take in a lesson. A take is the note events between start() and stop().
export type Take = { id: string; lessonId: string; pieceId: string; startedAt: number; events: NoteEvent[]; kept: boolean };

let current: Take | null = null;
const takes: Take[] = [];

export function start(lessonId: string, pieceId: string, now: number) {
  current = { id: `${lessonId}-t${takes.length + 1}`, lessonId, pieceId, startedAt: now, events: [], kept: false };
  const off = onNote((e) => current && current.events.push(e));
  return () => {
    off();
    if (current) takes.push(current);
    current = null;
  };
}

export function keep(takeId: string) {
  const t = takes.find((x) => x.id === takeId);
  if (t) t.kept = true;
}

export function takesFor(lessonId: string): Take[] {
  return takes.filter((t) => t.lessonId === lessonId);
}

export function allTakes(): Take[] {
  return takes;
}
TS

cat > src/lessons/recordings.ts <<'TS'
import { allTakes } from './LessonRecorder';

// The learner's kept takes, newest first. Shown on Home and on the Recordings screen.
export type Recording = { takeId: string; pieceId: string; pieceTitle: string; recordedAt: number; bars: number };

const titles: Record<string, string> = {
  'evening-canon': 'Evening Canon',
  'harbour-waltz': 'Harbour Waltz',
  'two-rivers': 'Two Rivers',
};

export function listRecordings(_learnerId: string): Recording[] {
  return allTakes()
    .filter((t) => t.kept)
    .map((t) => ({ takeId: t.id, pieceId: t.pieceId, pieceTitle: titles[t.pieceId] ?? t.pieceId, recordedAt: t.startedAt, bars: 16 }))
    .sort((a, b) => b.recordedAt - a.recordedAt);
}

// Bars of a recorded piece where the learner stopped or restarted. Used by the lesson summary.
export function troubleBars(takeId: string): number[] {
  const t = allTakes().find((x) => x.id === takeId);
  if (!t) return [];
  const bars: number[] = [];
  for (let i = 1; i < t.events.length; i++) {
    if (t.events[i].atMs - t.events[i - 1].atMs > 2500) bars.push(Math.floor(i / 8) + 1);
  }
  return bars;
}

// Learners with no kept recording yet get an empty list; callers must handle that.
export function hasRecordings(learnerId: string): boolean {
  return listRecordings(learnerId).length > 0;
}
TS

cat > src/lessons/DuetSession.tsx <<'TS'
import React, { useEffect, useState } from 'react';
import { View, Text } from 'react-native';
import { partners, nextBeatMs, partnerPart } from './duetPartner';
import { lineFor } from './TeacherVoice';
import { start } from './LessonRecorder';
import { onNote } from '../app/midi';

// The lesson room: learner plus duet partner, teacher's voice between steps, every take recorded.
export function DuetSession({ lessonId, pieceId, partnerId }: { lessonId: string; pieceId: string; partnerId: string }) {
  const partner = partners[partnerId];
  const [said, setSaid] = useState(partner.greeting);
  const [onsets, setOnsets] = useState<number[]>([]);

  useEffect(() => {
    const stop = start(lessonId, pieceId, Date.now());
    const off = onNote((e) => {
      if (!e.off) setOnsets((o) => [...o.slice(-1), e.atMs]);
    });
    return () => {
      off();
      stop();
      setSaid(partner.afterTake[0]);
    };
  }, [lessonId, pieceId]);

  const next = onsets.length === 2 ? nextBeatMs([onsets[0], onsets[1]], 1) : null;

  return (
    <View>
      <Text>{lineFor('with-partner')}</Text>
      <Text>{partner.name}: {said}</Text>
      <Text>Part: {partnerPart(pieceId, partner.id)}</Text>
      <Text>{next ? `Partner's next beat at ${Math.round(next)} ms` : 'Waiting for you to start'}</Text>
    </View>
  );
}
TS

cat > src/lessons/LessonSummary.tsx <<'TS'
import React from 'react';
import { View, Text, Pressable } from 'react-native';
import { takesFor, keep } from './LessonRecorder';
import { troubleBars } from './recordings';
import { lineFor } from './TeacherVoice';

// After a lesson: the takes, which to keep, and the bars that gave trouble.
export function LessonSummary({ lessonId }: { lessonId: string }) {
  const takes = takesFor(lessonId);
  return (
    <View>
      <Text>{lineFor('listen-back')}</Text>
      {takes.map((t) => (
        <View key={t.id}>
          <Text>Take {t.id}</Text>
          <Text>Trouble at bars: {troubleBars(t.id).join(', ') || 'none'}</Text>
          <Pressable onPress={() => keep(t.id)}>
            <Text>Keep this take</Text>
          </Pressable>
        </View>
      ))}
    </View>
  );
}
TS

# ---------------------------------------------------------------- exercises
cat > src/exercises/catalog.ts <<'TS'
// The twelve exercise candidates in docs/exercises.md, as the runner sees them.
export type Aid = 'none' | 'note-names' | 'pulse-bar';
export type Content = 'stock' | 'generated';

export type Exercise = {
  id: string;
  name: string;
  table: 'A' | 'B';
  content: Content;
  grades: [number, number] | null;
  aid: Aid;
  aidOnTakes: number[];
  measures: string[];
  comparesWith: 'none' | 'ideal-tempo' | 'written-length';
};

export const catalog: Exercise[] = [
  { id: 'A1', name: 'First note fast', table: 'A', content: 'stock', grades: [1, 3], aid: 'none', aidOnTakes: [], measures: ['msToFirstCorrectNote'], comparesWith: 'none' },
  { id: 'A2', name: 'Landmarks', table: 'A', content: 'stock', grades: [1, 2], aid: 'note-names', aidOnTakes: [1, 2, 3], measures: ['correctNotes'], comparesWith: 'none' },
  { id: 'A3', name: 'Keep going', table: 'A', content: 'stock', grades: [2, 3], aid: 'none', aidOnTakes: [], measures: ['stops', 'tempoVsIdeal'], comparesWith: 'ideal-tempo' },
  { id: 'A4', name: 'Steps and skips', table: 'A', content: 'generated', grades: null, aid: 'none', aidOnTakes: [], measures: ['correctIntervals'], comparesWith: 'none' },
  { id: 'A5', name: 'Look ahead', table: 'A', content: 'stock', grades: [2, 3], aid: 'none', aidOnTakes: [], measures: ['wrongNotes'], comparesWith: 'none' },
  { id: 'A6', name: 'Hands together, slowly', table: 'A', content: 'stock', grades: [2, 4], aid: 'none', aidOnTakes: [], measures: ['handsApart', 'tempoVsIdeal'], comparesWith: 'ideal-tempo' },
  { id: 'A7', name: 'Check the key', table: 'A', content: 'stock', grades: [2, 4], aid: 'none', aidOnTakes: [], measures: ['accidentalsMissed'], comparesWith: 'none' },
  { id: 'B1', name: 'Clap it first', table: 'B', content: 'stock', grades: [1, 3], aid: 'none', aidOnTakes: [], measures: ['onsetErrorMs'], comparesWith: 'none' },
  { id: 'B2', name: 'Steady eighths', table: 'B', content: 'generated', grades: null, aid: 'none', aidOnTakes: [], measures: ['driftVsIdeal', 'firstNoteOnBeat'], comparesWith: 'ideal-tempo' },
  { id: 'B3', name: 'Subdivide', table: 'B', content: 'stock', grades: [2, 4], aid: 'pulse-bar', aidOnTakes: [1, 2, 3], measures: ['onsetErrorMs'], comparesWith: 'none' },
  { id: 'B4', name: 'Rests count', table: 'B', content: 'stock', grades: [2, 3], aid: 'none', aidOnTakes: [], measures: ['earlyEntries'], comparesWith: 'none' },
  { id: 'B5', name: 'Tie it over', table: 'B', content: 'stock', grades: [3, 4], aid: 'none', aidOnTakes: [], measures: ['heldVsWritten'], comparesWith: 'written-length' },
];

export function byId(id: string): Exercise | undefined {
  return catalog.find((e) => e.id === id);
}
TS

cat > src/exercises/scoring.ts <<'TS'
import { NoteEvent } from '../app/midi';

// One number for the whole app. Chosen when the first exercise was sketched; not revisited.
export const IDEAL_TEMPO_BPM = 72;

export function tempoOf(events: NoteEvent[], beats: number): number {
  if (events.length < 2) return 0;
  const span = events[events.length - 1].atMs - events[0].atMs;
  return span > 0 ? (beats / span) * 60000 : 0;
}

export function tempoVsIdeal(events: NoteEvent[], beats: number): number {
  return tempoOf(events, beats) - IDEAL_TEMPO_BPM;
}

export function driftVsIdeal(events: NoteEvent[], beats: number): number {
  const half = Math.floor(events.length / 2);
  const first = tempoOf(events.slice(0, half), beats / 2);
  const second = tempoOf(events.slice(half), beats / 2);
  return Math.abs(first - IDEAL_TEMPO_BPM) + Math.abs(second - IDEAL_TEMPO_BPM);
}

export function stops(events: NoteEvent[], gapMs = 2500): number {
  let n = 0;
  for (let i = 1; i < events.length; i++) if (events[i].atMs - events[i - 1].atMs > gapMs) n++;
  return n;
}

export function onsetErrorMs(events: NoteEvent[], expectedMs: number[]): number {
  const n = Math.min(events.length, expectedMs.length);
  if (n === 0) return 0;
  let sum = 0;
  for (let i = 0; i < n; i++) sum += Math.abs(events[i].atMs - expectedMs[i]);
  return sum / n;
}
TS

cat > src/exercises/aids.ts <<'TS'
import { Aid, byId } from './catalog';

// Which on-screen aid is shown on a given take. Driven by aidOnTakes in the catalog.
export function aidFor(exerciseId: string, take: number): Aid {
  const ex = byId(exerciseId);
  if (!ex) return 'none';
  return ex.aidOnTakes.includes(take) ? ex.aid : 'none';
}

export const aidLabels: Record<Aid, string> = {
  none: '',
  'note-names': 'Note names above the staff',
  'pulse-bar': 'Pulse bar',
};
TS

cat > src/exercises/ExerciseRunner.tsx <<'TS'
import React, { useEffect, useRef, useState } from 'react';
import { View, Text, Pressable } from 'react-native';
import { byId } from './catalog';
import { aidFor, aidLabels } from './aids';
import { pickPassage } from '../content/passages';
import { onNote, NoteEvent } from '../app/midi';
import { tempoVsIdeal, stops } from './scoring';

const TAKES = 3;
const LIMIT_MS = 120000;

// Runs one exercise: three takes inside two minutes, then an end screen. Solo; no partner,
// no voice. Takes are held in memory for the end screen and dropped when the screen closes.
export function ExerciseRunner({ exerciseId, onDone }: { exerciseId: string; onDone: () => void }) {
  const ex = byId(exerciseId)!;
  const [take, setTake] = useState(1);
  const [done, setDone] = useState(false);
  const events = useRef<NoteEvent[][]>([[], [], []]);
  const passage = ex.content === 'stock' && ex.grades ? pickPassage(ex.grades[0], ex.grades[1], take) : null;

  useEffect(() => onNote((e) => events.current[take - 1].push(e)), [take]);
  useEffect(() => {
    const t = setTimeout(() => setDone(true), LIMIT_MS);
    return () => clearTimeout(t);
  }, []);

  if (done) {
    return (
      <View>
        <Text>{ex.name}</Text>
        {events.current.map((ev, i) => (
          <Text key={i}>
            Take {i + 1}: {stops(ev)} stops
            {ex.comparesWith === 'ideal-tempo' ? `, ${Math.round(tempoVsIdeal(ev, 16))} bpm from ideal tempo` : ''}
          </Text>
        ))}
        <Pressable onPress={onDone}>
          <Text>Done</Text>
        </Pressable>
      </View>
    );
  }

  return (
    <View>
      <Text>{ex.name} · take {take} of {TAKES}</Text>
      <Text>{passage ? passage.title : 'Pattern'}</Text>
      <Text>{aidLabels[aidFor(ex.id, take)]}</Text>
      <Pressable onPress={() => (take < TAKES ? setTake(take + 1) : setDone(true))}>
        <Text>{take < TAKES ? 'Next take' : 'Finish'}</Text>
      </Pressable>
    </View>
  );
}
TS

# ---------------------------------------------------------------- passage bank (generated)
cat > src/content/passages/index.ts <<'TS'
// The graded passage bank: 40 stock passages, grades 1 to 5, eight per grade.
// Files are g<grade>-p<nn>.json in this folder.
export type Passage = { id: string; grade: number; title: string; key: string; meter: string; bars: number; hands: 1 | 2; source: string };

declare function require(path: string): Passage;

export function pickPassage(minGrade: number, maxGrade: number, seed: number): Passage {
  const grade = minGrade + (seed % (maxGrade - minGrade + 1));
  const n = 1 + (seed % 8);
  return require(`./g${grade}-p0${n}.json`);
}
TS

for g in 1 2 3 4 5; do
  for p in 1 2 3 4 5 6 7 8; do
    i=$(( (g - 1) * 8 + p ))
    case $(( i % 6 )) in
      0) key="C major" ;; 1) key="G major" ;; 2) key="F major" ;; 3) key="A minor" ;; 4) key="D major" ;; *) key="D minor" ;;
    esac
    case $(( i % 3 )) in
      0) meter="4/4" ;; 1) meter="3/4" ;; *) meter="2/4" ;;
    esac
    case $(( i % 8 )) in
      0) title="Stepwise line" ;; 1) title="Skips in thirds" ;; 2) title="Broken chord" ;; 3) title="Repeated notes" ;;
      4) title="Contrary motion" ;; 5) title="Dotted figure" ;; 6) title="Tied over the bar" ;; *) title="Rests in both hands" ;;
    esac
    if [ "$g" -ge 3 ]; then hands=2; else hands=1; fi
    printf '{\n  "id": "g%s-p0%s",\n  "grade": %s,\n  "title": "%s no. %s",\n  "key": "%s",\n  "meter": "%s",\n  "bars": 4,\n  "hands": %s,\n  "source": "stock, written in-house"\n}\n' \
      "$g" "$p" "$g" "$title" "$i" "$key" "$meter" "$hands" > "src/content/passages/g${g}-p0${p}.json"
  done
done
