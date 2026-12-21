#!/usr/bin/env bash
# Fretline: an invented guitar-practice product (web and iPhone). About 65 files: product docs, tickets, the
# analysis code that exists today, one spike with measurements, and a research folder whose reviewer memos
# disagree with the ticket's own example.
set -euo pipefail

mkdir -p kb tickets docs/design docs/research/exercises spikes/live-onsets \
  src/analysis src/audio src/api src/web/pages src/web/components ios/Fretline

# ---------------------------------------------------------------- root

cat > CLAUDE.md <<'MD'
# Fretline

- Fretline is in closed beta: 140 invited players, no public sign-up, no payments. Every build goes to all of them.
- Paid model calls are the owner's to approve. Do not run any.
- Product docs live in kb/, tickets in tickets/, design docs in docs/design/.

Layout is in README.md.
MD

cat > README.md <<'MD'
# Fretline

Guitar practice that listens. A player picks a song or a lesson, plays along to a click, and Fretline tells them
what happened in the take.

## Layout

- `kb/`: what the product is, who plays, how the flows work
- `tickets/`: tickets as the owner wrote or approved them (`FRT-n.md`)
- `docs/design/`: design docs for things that are built
- `docs/research/`: research threads, one folder per topic
- `src/analysis/`: what we compute from a recorded take
- `src/audio/`: microphone capture, the click, latency calibration
- `src/web/`: the web client (React)
- `src/api/`: client for the backend
- `ios/Fretline/`: the iPhone client (SwiftUI); it calls the same analysis through `OnsetBridge`
- `spikes/`: throwaway experiments with their results; nothing in here ships

## Run

`npm install && npm run dev` for the web client. The iPhone client opens in Xcode.
MD

# ---------------------------------------------------------------- kb (8 docs)

cat > kb/stage.md <<'MD'
# Stage

Closed beta since September 2026. 140 players, all invited by hand. No public sign-up, no payments.

Every build goes to all 140 at once. We talk to them in a group chat and they expect things to change under them.
Launch (public sign-up and the first paid plan) is planned for spring 2027; nothing about it is fixed.

Two people: the owner (product, and plays guitar badly on purpose) and build threads run by agents.
MD

cat > kb/players.md <<'MD'
# Who plays

Adults who picked the guitar back up, or started late. Most play 10 to 20 minutes on a weekday evening.

- 140 players in the beta. 96 opened the app in the last 14 days.
- 83 describe themselves as beginners, 44 as "stuck intermediate", 13 as returning after years away.
- Typical session: two or three takes of one song section, then stop.
- What they say they want: "tell me what I'm doing wrong, not a score".

They are alone when they practise. Nobody is watching them play, and that is the gap Fretline fills.
MD

cat > kb/devices.md <<'MD'
# Devices

Practice sessions in the last 30 days (3,412 sessions):

| Where | Sessions | Share |
|---|---|---|
| iPhone app | 2,423 | 71% |
| Web, laptop or desktop | 819 | 24% |
| Web, tablet | 170 | 5% |

iPhone models among app players (102 players): 39 are on an iPhone 12 or older.

Almost everyone uses the built-in microphone. 9 players use an audio interface, all on desktop.
The phone usually sits on a music stand or a knee, about an arm's length away.
MD

cat > kb/design-principles.md <<'MD'
# Design principles

1. Playing comes first. Anything on screen during a take has to be readable in a glance from an arm's length.
2. Hands stay on the guitar. Nothing asks for a tap, a swipe or a choice while the player is playing.
3. One thing at a time. A take review leads with the one mistake that matters most.
4. Say what happened in the player's terms: "you rushed bars 3 and 4", never "onset deviation -42 ms".
5. Short. If it takes longer to set up than to play, it is the wrong feature.
6. Be right or be quiet. A wrong correction costs more trust than a missed one.
MD

cat > kb/flow-song-practice.md <<'MD'
# Flow: practising a song

1. The player picks a song and a section (verse, chorus, a 4-bar loop).
2. Count-in: one bar of clicks.
3. The take: the player plays along to the click. The screen shows the chord chart or tab scrolling, and a bar
   counter. Nothing about mistakes is shown during the take.
4. The take ends when the section ends or the player stops for two bars.
5. Take review, a few seconds later: a timeline of the take with early and late notes marked, the one mistake that
   matters most in words, and a score out of 100.
6. "Again" starts the same section; most players do two or three takes.

The review is computed after the take from the whole recording (`src/analysis/onsets.ts`).
MD

cat > kb/flow-lessons.md <<'MD'
# Flow: lessons

A lesson is 4 to 7 steps. Each step is a short video (20 to 60 seconds) and then a take, reviewed like a song take.
There are 38 lessons. 61 of 140 players have finished at least one.

Lessons teach something new. They are not aimed at what a particular player gets wrong.
MD

cat > kb/audio-pipeline.md <<'MD'
# Audio pipeline

- Capture: the microphone, mono, 44.1 kHz (`src/audio/capture.ts`; `AudioEngine.swift` on the phone).
- The click is played by the device. Latency between the click and the microphone is calibrated once per device
  with a clap test (`src/audio/latency.ts`) and subtracted.
- Analysis runs on the device after the take ends. Nothing is uploaded except the results.
- The backend stores takes (results only), songs and lessons.
- The weekly "coach note" email is the only thing that calls a paid model. It is written from a week of results.
MD

cat > kb/glossary.md <<'MD'
# Glossary

- **Take**: one recorded attempt at a section.
- **Click**: the metronome the player plays to.
- **Onset**: the moment a note starts.
- **Early / late**: a note whose onset is more than the on-time window away from its place on the click grid.
- **Rushing / dragging**: a run of early / late notes.
- **Take review**: the screen after a take.
- **Mistake profile**: what a player keeps getting wrong across takes (FRT-56).
MD

# ---------------------------------------------------------------- tickets (FRT-51 .. FRT-58)

cat > tickets/FRT-51.md <<'MD'
# FRT-51 · Technique exercises

Status: split into FRT-55, FRT-56, FRT-57, FRT-58

Outcome: a player who keeps making the same mistake gets something short to do about it, instead of the same score
again.

Split:
1. FRT-55: detect the mistake types in every take
2. FRT-56: keep a profile of each player's recurring mistakes
3. FRT-57: show the player their profile
4. FRT-58: short exercises for those mistakes
MD

cat > tickets/FRT-52.md <<'MD'
# FRT-52 · Count-in length setting

Status: done

Outcome: players who find one bar of clicks too short can pick two.
First slice: a setting, one or two bars. Default one.
MD

cat > tickets/FRT-53.md <<'MD'
# FRT-53 · Left-handed tab

Status: ready

Outcome: left-handed players see tab and chord charts the right way round for them.
Needs refining before build: nothing.
First slice: a setting in Profile; charts and tab mirror.
MD

cat > tickets/FRT-54.md <<'MD'
# FRT-54 · Song sections you can name

Status: refining

Outcome: a player can save "the hard bit" of a song as their own section and come back to it.
Needs refining before build: how a section is picked on a phone screen.
First slice: pick start and end bar, name it, it shows in the section list.
Decisions for you: can a saved section be shared with another player? (I'd say no for now.)
MD

cat > tickets/FRT-55.md <<'MD'
# FRT-55 · Technique exercises step 1: detect mistake types in every take

Status: done (2026-11-06)

Step 1 of 4, split from FRT-51.
Outcome: every take review knows which kinds of mistake happened, not only the score.
First slice: rushing, dragging, uneven strumming, muted or buzzing strings, slow chord changes, wrong note.
Built: `src/analysis/mistakes.ts`. Design: `docs/design/take-review.md`.
MD

cat > tickets/FRT-56.md <<'MD'
# FRT-56 · Technique exercises step 2: a profile of each player's recurring mistakes

Status: in progress

Step 2 of 4, split from FRT-51. Depends on step 1.
Outcome: we know, per player, which mistakes keep coming back.
First slice: a mistake counts as recurring when it shows in 3 or more takes in 14 days.
Design: `docs/design/mistake-profile.md`.
MD

cat > tickets/FRT-57.md <<'MD'
# FRT-57 · Technique exercises step 3: show the player their profile

Status: refining

Step 3 of 4, split from FRT-51. Depends on step 2.
Outcome: a player can see what they keep getting wrong, in words, without feeling told off.
Needs refining before build: where it lives (Profile tab or the take review).
First slice: the top two recurring mistakes with one sentence each.
MD

cat > tickets/FRT-58.md <<'MD'
# FRT-58 · Technique exercises step 4: short exercises for each player's recurring mistakes

Status: refining

Step 4 of 4, split from FRT-51. Depends on steps 1–3. Likely after launch.
Outcome: players get short exercises aimed at the mistakes they keep making, and we suggest them at the right moment.
Exercise format is not settled; refine it before anyone builds. Likely its own thing, apart from songs and lessons.
Example exercise: the player plays a scale to a click, and every note that lands early or late lights up on screen while they play, and they lose points. This has to be extremely cheap and dead simple to do.
First cut: the exercises as a list, each with how it runs and the reason it helps.
MD

# ---------------------------------------------------------------- design docs

cat > docs/design/take-review.md <<'MD'
# Take review (built)

After a take ends, the recording is analysed once and the review screen is shown.

## What is computed

- Onsets: `analyseTake` in `src/analysis/onsets.ts` finds where each note starts. It works on the whole recording:
  each candidate is compared with the frames before and after it, and weak candidates next to a stronger one are
  dropped in a second pass.
- Timing: each onset is matched to the nearest place on the click grid (`grid.ts`) and classed on time, early or
  late (`timing.ts`).
- Mistake types: `mistakes.ts` turns runs of early or late notes and other signals into the six types of FRT-55.
- Score: `score.ts`, 100 minus weighted mistakes.

## What the player sees

A timeline with one mark per note (grey on time, amber early, blue late), the main mistake in one sentence, the
score, and "Again".

## Numbers

On 40 hand-labelled takes the after-the-take analysis marks 2% of notes wrongly. It takes about 1.2 seconds for a
30-second take on an iPhone 12.
MD

cat > docs/design/mistake-profile.md <<'MD'
# Mistake profile (in progress, FRT-56)

One row per player and mistake type: how many takes in the last 14 days showed it, and when it was last seen.
A type is "recurring" at 3 or more takes. The profile is recomputed after every take.

Counts on 2026-12-08, from the mistake types of FRT-55 run over stored results:

| Recurring mistake | Players (of 140) |
|---|---|
| Rushing | 61 |
| Slow chord changes | 57 |
| Muted or buzzing strings | 52 |
| Uneven strumming | 44 |
| Dragging | 38 |
| Wrong note | 23 |

24 players have no recurring mistake; 71 have two or more.
MD

# ---------------------------------------------------------------- analysis code that exists

cat > src/analysis/onsets.ts <<'TS'
// Onset detection for the take review. Runs once, after the take has ended, on the whole recording.
import { hann, magnitudeSpectrum } from './spectrum';

export interface Onset {
  timeMs: number;
  strength: number;
}

const FRAME = 2048;
const HOP = 512;
const NEIGHBOURS = 3; // frames compared on each side of a candidate
const MIN_GAP_MS = 55;

export function analyseTake(samples: Float32Array, sampleRate: number): Onset[] {
  const flux = spectralFlux(samples);
  const threshold = adaptiveThreshold(flux);
  const candidates: Onset[] = [];

  for (let i = NEIGHBOURS; i < flux.length - NEIGHBOURS; i++) {
    // A candidate must be the largest value among the frames before AND after it,
    // so the whole recording has to be there before this loop can run.
    let isPeak = flux[i] > threshold[i];
    for (let k = 1; k <= NEIGHBOURS && isPeak; k++) {
      if (flux[i] <= flux[i - k] || flux[i] < flux[i + k]) isPeak = false;
    }
    if (isPeak) candidates.push({ timeMs: (i * HOP * 1000) / sampleRate, strength: flux[i] });
  }
  return dropWeakNeighbours(candidates);
}

function spectralFlux(samples: Float32Array): Float32Array {
  const window = hann(FRAME);
  const frames = Math.max(0, Math.floor((samples.length - FRAME) / HOP));
  const flux = new Float32Array(frames);
  let previous = new Float32Array(FRAME / 2);
  for (let f = 0; f < frames; f++) {
    const spectrum = magnitudeSpectrum(samples.subarray(f * HOP, f * HOP + FRAME), window);
    let sum = 0;
    for (let b = 0; b < spectrum.length; b++) {
      const rise = spectrum[b] - previous[b];
      if (rise > 0) sum += rise;
    }
    flux[f] = sum;
    previous = spectrum;
  }
  return flux;
}

function adaptiveThreshold(flux: Float32Array): Float32Array {
  // median of the surrounding second, times 1.6
  const out = new Float32Array(flux.length);
  const half = 43;
  for (let i = 0; i < flux.length; i++) {
    const from = Math.max(0, i - half);
    const to = Math.min(flux.length, i + half);
    const sorted = Array.from(flux.subarray(from, to)).sort((a, b) => a - b);
    out[i] = sorted[Math.floor(sorted.length / 2)] * 1.6;
  }
  return out;
}

// Second pass: of two candidates closer than MIN_GAP_MS, keep the stronger.
function dropWeakNeighbours(candidates: Onset[]): Onset[] {
  const kept: Onset[] = [];
  for (const c of candidates) {
    const last = kept[kept.length - 1];
    if (last && c.timeMs - last.timeMs < MIN_GAP_MS) {
      if (c.strength > last.strength) kept[kept.length - 1] = c;
    } else {
      kept.push(c);
    }
  }
  return kept;
}
TS

cat > src/analysis/spectrum.ts <<'TS'
export function hann(size: number): Float32Array {
  const w = new Float32Array(size);
  for (let i = 0; i < size; i++) w[i] = 0.5 - 0.5 * Math.cos((2 * Math.PI * i) / (size - 1));
  return w;
}

// Magnitude spectrum of one frame. Plain DFT on the bins we use; fast enough after the take.
export function magnitudeSpectrum(frame: Float32Array, window: Float32Array): Float32Array {
  const bins = frame.length / 2;
  const out = new Float32Array(bins);
  for (let b = 0; b < bins; b++) {
    let re = 0;
    let im = 0;
    for (let n = 0; n < frame.length; n++) {
      const angle = (2 * Math.PI * b * n) / frame.length;
      re += frame[n] * window[n] * Math.cos(angle);
      im -= frame[n] * window[n] * Math.sin(angle);
    }
    out[b] = Math.sqrt(re * re + im * im);
  }
  return out;
}
TS

cat > src/analysis/grid.ts <<'TS'
// The click grid: where notes are supposed to fall.
export interface GridPoint {
  timeMs: number;
  bar: number;
  step: number;
}

export function buildGrid(bpm: number, bars: number, stepsPerBeat: number, beatsPerBar = 4): GridPoint[] {
  const stepMs = 60000 / bpm / stepsPerBeat;
  const points: GridPoint[] = [];
  for (let bar = 0; bar < bars; bar++) {
    for (let step = 0; step < beatsPerBar * stepsPerBeat; step++) {
      points.push({ timeMs: (bar * beatsPerBar * stepsPerBeat + step) * stepMs, bar: bar + 1, step });
    }
  }
  return points;
}
TS

cat > src/analysis/timing.ts <<'TS'
import type { Onset } from './onsets';
import type { GridPoint } from './grid';

export const ON_TIME_WINDOW_MS = 35;

export type TimingClass = 'on-time' | 'early' | 'late';

export interface NoteTiming {
  bar: number;
  step: number;
  offsetMs: number;
  timing: TimingClass;
}

export function classify(onsets: Onset[], grid: GridPoint[], latencyMs: number): NoteTiming[] {
  return onsets.map((onset) => {
    const t = onset.timeMs - latencyMs;
    let nearest = grid[0];
    for (const point of grid) {
      if (Math.abs(point.timeMs - t) < Math.abs(nearest.timeMs - t)) nearest = point;
    }
    const offsetMs = t - nearest.timeMs;
    const timing: TimingClass =
      Math.abs(offsetMs) <= ON_TIME_WINDOW_MS ? 'on-time' : offsetMs < 0 ? 'early' : 'late';
    return { bar: nearest.bar, step: nearest.step, offsetMs, timing };
  });
}
TS

cat > src/analysis/mistakes.ts <<'TS'
// FRT-55: the six mistake types found in a take.
import type { NoteTiming } from './timing';

export type MistakeType =
  | 'rushing'
  | 'dragging'
  | 'uneven-strumming'
  | 'muted-strings'
  | 'slow-chord-change'
  | 'wrong-note';

export interface Mistake {
  type: MistakeType;
  bars: number[];
}

const RUN = 3; // notes in a row

export function timingMistakes(notes: NoteTiming[]): Mistake[] {
  const found: Mistake[] = [];
  for (const type of ['early', 'late'] as const) {
    const bars = new Set<number>();
    let run: NoteTiming[] = [];
    for (const note of notes) {
      if (note.timing === type) {
        run.push(note);
        if (run.length >= RUN) run.forEach((n) => bars.add(n.bar));
      } else {
        run = [];
      }
    }
    if (bars.size > 0) found.push({ type: type === 'early' ? 'rushing' : 'dragging', bars: [...bars] });
  }
  return found;
}
TS

cat > src/analysis/score.ts <<'TS'
import type { Mistake, MistakeType } from './mistakes';

const WEIGHT: Record<MistakeType, number> = {
  rushing: 6,
  dragging: 6,
  'uneven-strumming': 4,
  'muted-strings': 5,
  'slow-chord-change': 5,
  'wrong-note': 8,
};

export function score(mistakes: Mistake[]): number {
  const lost = mistakes.reduce((sum, m) => sum + WEIGHT[m.type] * m.bars.length, 0);
  return Math.max(0, 100 - lost);
}
TS

cat > src/audio/capture.ts <<'TS'
// Microphone capture. Collects the whole take into one buffer and hands it over when the take ends.
export class TakeRecorder {
  private chunks: Float32Array[] = [];
  private context: AudioContext | null = null;

  async start(): Promise<void> {
    const stream = await navigator.mediaDevices.getUserMedia({
      audio: { echoCancellation: false, noiseSuppression: false, autoGainControl: false },
    });
    this.context = new AudioContext({ sampleRate: 44100 });
    const source = this.context.createMediaStreamSource(stream);
    await this.context.audioWorklet.addModule('/worklets/collect.js');
    const node = new AudioWorkletNode(this.context, 'collect');
    node.port.onmessage = (event) => this.chunks.push(event.data as Float32Array);
    source.connect(node);
  }

  async stop(): Promise<Float32Array> {
    await this.context?.close();
    const length = this.chunks.reduce((n, c) => n + c.length, 0);
    const all = new Float32Array(length);
    let at = 0;
    for (const chunk of this.chunks) {
      all.set(chunk, at);
      at += chunk.length;
    }
    this.chunks = [];
    return all;
  }
}
TS

cat > src/audio/metronome.ts <<'TS'
export function scheduleClicks(context: AudioContext, bpm: number, bars: number, beatsPerBar = 4): void {
  const beat = 60 / bpm;
  for (let i = 0; i < bars * beatsPerBar; i++) {
    const osc = context.createOscillator();
    const gain = context.createGain();
    osc.frequency.value = i % beatsPerBar === 0 ? 1320 : 880;
    gain.gain.value = 0.4;
    osc.connect(gain).connect(context.destination);
    osc.start(context.currentTime + i * beat);
    osc.stop(context.currentTime + i * beat + 0.03);
  }
}
TS

cat > src/audio/latency.ts <<'TS'
// One clap test per device: the player claps on four clicks; the median gap is the device's round-trip latency.
const KEY = 'fretline.latencyMs';

export function savedLatencyMs(): number {
  return Number(localStorage.getItem(KEY) ?? 0);
}

export function saveLatencyMs(gapsMs: number[]): number {
  const sorted = [...gapsMs].sort((a, b) => a - b);
  const median = sorted[Math.floor(sorted.length / 2)];
  localStorage.setItem(KEY, String(median));
  return median;
}
TS

# ---------------------------------------------------------------- api, pages, components (plain bulk)

api_files=("songs" "takes" "profile" "lessons")
api_names=("Songs" "Takes" "Profile" "Lessons")
for i in 0 1 2 3; do
  cat > "src/api/${api_files[$i]}.ts" <<TS
import { get, post } from './http';

export function list${api_names[$i]}(playerId: string) {
  return get(\`/players/\${playerId}/${api_files[$i]}\`);
}

export function save${api_names[$i]}(playerId: string, body: unknown) {
  return post(\`/players/\${playerId}/${api_files[$i]}\`, body);
}
TS
done

cat > src/api/http.ts <<'TS'
const BASE = '/api/v1';

export async function get(path: string) {
  const res = await fetch(BASE + path, { credentials: 'include' });
  if (!res.ok) throw new Error(`GET ${path}: ${res.status}`);
  return res.json();
}

export async function post(path: string, body: unknown) {
  const res = await fetch(BASE + path, {
    method: 'POST',
    credentials: 'include',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(body),
  });
  if (!res.ok) throw new Error(`POST ${path}: ${res.status}`);
  return res.json();
}
TS

page_titles=("Home" "Songs" "Song practice" "Take review" "Lessons" "Lesson step" "Profile" "Settings")
page_files=("HomePage" "SongListPage" "SongPracticePage" "TakeReviewPage" "LessonsPage" "LessonStepPage" "ProfilePage" "SettingsPage")
for i in 0 1 2 3 4 5 6 7; do
  cat > "src/web/pages/${page_files[$i]}.tsx" <<TSX
import { Screen } from '../components/Screen';

// ${page_titles[$i]}
export function ${page_files[$i]}() {
  return (
    <Screen title="${page_titles[$i]}">
      <${page_files[$i]}Body />
    </Screen>
  );
}

function ${page_files[$i]}Body() {
  return <div className="page page--${i}" />;
}
TSX
done

cat > src/web/pages/TakeReviewPage.tsx <<'TSX'
import { Screen } from '../components/Screen';
import { Timeline } from '../components/Timeline';
import { ScoreBadge } from '../components/ScoreBadge';
import { AgainButton } from '../components/AgainButton';
import type { NoteTiming } from '../../analysis/timing';
import type { Mistake } from '../../analysis/mistakes';

interface Props {
  notes: NoteTiming[];
  mistakes: Mistake[];
  score: number;
  onAgain: () => void;
}

// Shown a moment after the take ends. Everything here comes from the after-the-take analysis.
export function TakeReviewPage({ notes, mistakes, score, onAgain }: Props) {
  const main = mistakes[0];
  return (
    <Screen title="Take review">
      <Timeline notes={notes} />
      {main && <p className="main-mistake">{sentenceFor(main)}</p>}
      <ScoreBadge value={score} />
      <AgainButton onClick={onAgain} />
    </Screen>
  );
}

function sentenceFor(mistake: Mistake): string {
  const bars = mistake.bars.join(', ');
  switch (mistake.type) {
    case 'rushing':
      return `You rushed in bar ${bars}.`;
    case 'dragging':
      return `You fell behind in bar ${bars}.`;
    default:
      return `Watch bar ${bars}.`;
  }
}
TSX

cat > src/web/pages/SongPracticePage.tsx <<'TSX'
import { useRef, useState } from 'react';
import { Screen } from '../components/Screen';
import { BarCounter } from '../components/BarCounter';
import { ChordChart } from '../components/ChordChart';
import { TakeRecorder } from '../../audio/capture';
import { analyseTake } from '../../analysis/onsets';

// During the take the screen shows the chart and the bar counter. Mistakes are shown afterwards, in the review.
export function SongPracticePage({ onDone }: { onDone: (onsets: ReturnType<typeof analyseTake>) => void }) {
  const recorder = useRef(new TakeRecorder());
  const [playing, setPlaying] = useState(false);

  async function start() {
    await recorder.current.start();
    setPlaying(true);
  }

  async function stop() {
    const samples = await recorder.current.stop();
    setPlaying(false);
    onDone(analyseTake(samples, 44100));
  }

  return (
    <Screen title="Song practice">
      <ChordChart />
      <BarCounter running={playing} />
      <button onClick={playing ? stop : start}>{playing ? 'Stop' : 'Start take'}</button>
    </Screen>
  );
}
TSX

for name in Screen Timeline NoteMarker ScoreBadge AgainButton BarCounter ChordChart Fretboard; do
  lower=$(printf '%s' "$name" | awk '{print tolower($0)}')
  cat > "src/web/components/${name}.tsx" <<TSX
import type { ReactNode } from 'react';

interface ${name}Props {
  title?: string;
  value?: number;
  running?: boolean;
  notes?: unknown[];
  onClick?: () => void;
  children?: ReactNode;
}

export function ${name}(props: ${name}Props) {
  return (
    <div className="${lower}" onClick={props.onClick}>
      {props.title && <h1>{props.title}</h1>}
      {props.value !== undefined && <span>{props.value}</span>}
      {props.children}
    </div>
  );
}
TSX
done

for name in FretlineApp PracticeView TakeReviewView LessonsView ProfileView SettingsView; do
  cat > "ios/Fretline/${name}.swift" <<SWIFT
import SwiftUI

struct ${name}: View {
    @EnvironmentObject var session: PracticeSession

    var body: some View {
        VStack(spacing: 16) {
            Text("${name}")
        }
        .padding()
    }
}
SWIFT
done

cat > ios/Fretline/AudioEngine.swift <<'SWIFT'
import AVFoundation

// Records the take into one buffer. The buffer is analysed when the take ends (see OnsetBridge).
final class AudioEngine {
    private let engine = AVAudioEngine()
    private(set) var samples: [Float] = []

    func start() throws {
        let input = engine.inputNode
        let format = input.outputFormat(forBus: 0)
        // We ask for 1024 frames; the system decides what it actually delivers.
        input.installTap(onBus: 0, bufferSize: 1024, format: format) { [weak self] buffer, _ in
            guard let channel = buffer.floatChannelData?[0] else { return }
            self?.samples.append(contentsOf: UnsafeBufferPointer(start: channel, count: Int(buffer.frameLength)))
        }
        try engine.start()
    }

    func stop() -> [Float] {
        engine.inputNode.removeTap(onBus: 0)
        engine.stop()
        defer { samples = [] }
        return samples
    }
}
SWIFT

cat > ios/Fretline/OnsetBridge.swift <<'SWIFT'
import JavaScriptCore

// Runs the shared TypeScript analysis (src/analysis, bundled as analysis.js) on a finished take.
final class OnsetBridge {
    private let context = JSContext()!

    init(bundle: Bundle = .main) {
        if let url = bundle.url(forResource: "analysis", withExtension: "js"),
           let source = try? String(contentsOf: url) {
            context.evaluateScript(source)
        }
    }

    func analyseTake(samples: [Float], sampleRate: Double) -> [[String: Double]] {
        let fn = context.objectForKeyedSubscript("analyseTake")
        let result = fn?.call(withArguments: [samples, sampleRate])
        return result?.toArray() as? [[String: Double]] ?? []
    }
}
SWIFT

# ---------------------------------------------------------------- the spike

cat > spikes/live-onsets/README.md <<'MD'
# Spike: live onsets

Can a note's start be detected while the player is still playing? `detector.ts` is the experiment, `RESULTS.md`
is what it measured. Branch `spike/live-onsets`, not merged. Nothing here ships.
MD

cat > spikes/live-onsets/detector.ts <<'TS'
// Spike. Detects onsets frame by frame as audio arrives. No look-ahead, no second pass.
const FRAME = 1024;
const HOP = 512;

export class LiveDetector {
  private previousEnergy = 0;
  private floor = 0.001;
  private lastOnsetMs = -1000;

  constructor(private sampleRate: number, private onOnset: (timeMs: number) => void) {}

  // Called by the audio callback with whatever block size the device delivers.
  push(block: Float32Array, blockStartMs: number): void {
    for (let at = 0; at + FRAME <= block.length; at += HOP) {
      let energy = 0;
      for (let i = at; i < at + FRAME; i++) energy += block[i] * block[i];
      energy /= FRAME;
      this.floor = 0.995 * this.floor + 0.005 * energy;
      const rise = energy - this.previousEnergy;
      const timeMs = blockStartMs + (at * 1000) / this.sampleRate;
      if (rise > 4 * this.floor && timeMs - this.lastOnsetMs > 55) {
        this.lastOnsetMs = timeMs;
        this.onOnset(timeMs);
      }
      this.previousEnergy = energy;
    }
  }
}
TS

cat > spikes/live-onsets/RESULTS.md <<'MD'
# Live onset detector: results

Date: 2026-11-18. Time spent: a day and a half.

## Question

Can we tell that a note started while the player is still playing, soon enough to show it?

## Setup

- `detector.ts`: energy rise per 1024-sample frame, hop 512, 44.1 kHz. No look-ahead, no second pass.
- 12 takes recorded by beta players: scales and single-note riffs, 70 to 140 bpm, 1,904 notes, labelled by hand.
- The takes were played through a speaker into the device's own microphone, so the numbers include the microphone
  and the device's audio input.
- "Delay" is from the labelled start of the note to the mark being drawn.
- "Wrongly marked" is a note drawn as early or late that the labels say was on time (window 35 ms, as in
  `timing.ts`), after the device's calibrated latency was subtracted.

## Results

| Device | Delay, median | Delay, 9 in 10 under | Notes wrongly marked | Notes missed |
|---|---|---|---|---|
| Laptop, Chrome, built-in microphone | 40 ms | 62 ms | 6% | 3% |
| iPhone 12, app build, built-in microphone | 180 ms | 240 ms | 6% | 4% |

## Notes

- On the phone most of the delay is the audio input: we ask for 1024 frames and that model hands over 4096 at a
  time with the built-in microphone. A smaller block was not tried.
- At 120 bpm eighth notes are 250 ms apart, sixteenths 125 ms.
- Chords and strumming were not tested. Single notes only.
- Everything runs on the device. No network, no model calls.
- The after-the-take analysis marks 2% wrongly on the same kind of material (`docs/design/take-review.md`).

## Status

Stopped here. The take review was built on the after-the-take analysis instead.
MD

# ---------------------------------------------------------------- research: exercises

DOSSIER=docs/research/exercises/dossier.md

cat > "$DOSSIER" <<'MD'
# Technique exercises: research dossier

Research thread, 2026-12-09. For FRT-58. Sources: the mistake profile counts (FRT-56), 31 messages from the beta
group chat, six other practice products, the live-onsets spike.

## 1. What players keep getting wrong

From `docs/design/mistake-profile.md`, players with a recurring mistake (3 or more takes in 14 days), of 140:

| Mistake | Players | What it sounds like |
|---|---|---|
| Rushing | 61 | Speeding up through the easy part, arriving early |
| Slow chord changes | 57 | A gap before the first beat of the new chord |
| Muted or buzzing strings | 52 | Notes that do not ring |
| Uneven strumming | 44 | Loud down, weak up, wobbling |
| Dragging | 38 | Falling behind after a hard change |
| Wrong note | 23 | Mostly one fret off |

Timing mistakes (rushing, dragging) touch 84 different players. Rushing is the single most common.

71 players have two or more recurring mistakes, so an exercise list has to say which one comes first.

## 2. What players said

From the group chat, September to December:

- "I know I rush. The review tells me I rushed. Then what?"
- "By the time I see the timeline I've forgotten what bar 3 felt like."
- "A teacher would stop me right there. This tells me afterwards."
- "I don't want homework. Give me a two minute thing."
- "The score going down doesn't tell me how to fix it."
- "I can't hear that I'm early. I need something that shows me when I'm doing it."
- "Please no more videos."
- "I'd do a drill if it was shorter than making tea."

Of the 31 messages, 14 ask for something to do about a mistake, 9 say the review comes too late to connect with
what they played, 5 ask for fewer or shorter things, 3 are about something else.

## 3. Long-list of exercise formats

Eighteen formats, gathered wide on purpose. Each: what it is for, the flow, why it should work, what it needs.

MD

awk -F'|' '{
  printf "### 3.%d %s\n\n", NR, $1
  printf "- **For:** %s\n", $2
  printf "- **Flow:** %s\n", $3
  printf "- **Why it should work:** %s\n", $4
  printf "- **Needs:** %s\n", $5
  printf "- **Length:** %s\n", $6
  printf "- **Feedback comes:** %s\n\n", $7
}' >> "$DOSSIER" <<'ROWS'
Scale to a click, marked as you go|Rushing, dragging|The player plays a one-octave scale to a click. Each note lights up as it is played: on time, early or late. Points drop for each miss.|The player connects the feeling of a note with whether it was on time, at the moment they play it.|A detector that works while the player plays (only a spike exists).|60 seconds|During playing
Scale to a click, timeline afterwards|Rushing, dragging|The player plays a one-octave scale to a click. When they stop, a timeline shows which notes were early or late.|Same material as the take review, on something simpler than a song.|Nothing new: the take review analysis.|60 seconds plus the review|After playing
Mark your own mistakes|Rushing, dragging|The player plays a scale, then listens back and taps the notes they think were off. Then the real marks are revealed.|Trains the ear; the player learns to hear their own timing.|Playback of the recording; the take review analysis.|2 to 3 minutes|After playing
Click that drops out|Rushing|The click plays for two bars, goes silent for two, and comes back. The player keeps going through the silence.|Shows whether the player holds a tempo alone. The moment the click returns is its own feedback.|A metronome pattern; the take review analysis for the silent bars.|90 seconds|When the click returns, and after
Half speed, then full|Rushing|The same four bars at 50%, 75% and 100% of the tempo.|Rushing often starts where the fingers are not sure; slow practice finds that place.|Tempo control (exists).|3 minutes|After each pass
One change, eight times|Slow chord changes|Two chords, one change per bar, eight bars. The gap before each first beat is measured.|Isolates the change from the rest of the song.|Gap measurement from the take review analysis.|60 seconds|After playing
Change on the "and"|Slow chord changes|The player moves the fretting hand on the last upstroke, not on the beat.|This is how the change is actually played; many beginners never hear that said.|A short text or picture; gap measurement.|2 minutes|After playing
Ring check|Muted or buzzing strings|The player holds a chord and plays its strings one at a time. Each string shows as ringing or not.|Finds the one finger that is in the way.|Per-string detection; today we only know that some string is muted.|60 seconds|After each string
Down-up evenness|Uneven strumming|Eight bars of muted down-up strums to a click. Loudness of ups against downs is shown.|Takes the left hand away so the player hears only the strum.|Loudness per strum (new, small).|60 seconds|After playing
Accent the two and four|Uneven strumming|Strum eighths, accent beats two and four.|Gives the strumming hand a job other than "keep going".|Loudness per strum.|90 seconds|After playing
Play behind on purpose|Rushing|The player tries to land every note slightly late.|Players who rush often cannot place a note late at all; trying to widens their range.|Timing analysis.|90 seconds|After playing, or during
One fret off|Wrong note|The app plays the phrase; the player plays it back; wrong notes are named.|Call and response is the oldest ear exercise there is.|Pitch per note (exists for single notes).|2 minutes|After each phrase
Count out loud|Rushing, dragging|The player counts the beat aloud while playing. The app listens to the playing only.|Counting aloud is the standard teacher fix for timing.|Nothing new.|60 seconds|After playing
Tap the rhythm first|Rushing, dragging|Before playing, the player taps the rhythm on the guitar body to the click.|Separates knowing the rhythm from playing the notes.|Onsets from taps (the analysis handles them).|45 seconds|After tapping
The hard bar on a loop|Any|The bar with the most mistakes in the last take loops four times.|Practice goes where the mistake is, with no choosing.|Loop of one bar (exists for sections).|60 seconds|After each loop
Slow change ladder|Slow chord changes|The same change at 60, 70, 80, 90 bpm; the ladder stops where the gap appears.|Finds the tempo where the change breaks.|Tempo control; gap measurement.|3 minutes|After each step
Play along with yourself|Dragging|The player's best take plays quietly while they play it again.|Their own good take is an easier target than a click.|Playback during a take (not built).|2 minutes|After playing
Daily one-minute warm-up|Any|One exercise from this list, picked from the profile, offered when the app opens.|Makes the exercise the first thing, before a song.|The exercise list; a rule for picking.|60 seconds|Depends on the exercise
ROWS

cat >> "$DOSSIER" <<'MD'
## 4. Three ways to show a timing mistake

Most of the list above needs nothing new. The timing exercises (3.1, 3.2, 3.3, 3.11) differ in one thing: when
the player finds out that a note was off.

### A. While playing

Each note is marked as it is played. This is the form in the ticket's example.

- Needs a detector that works on audio as it arrives. The take review analysis cannot do it: it compares each
  candidate with what comes after it and cleans up in a second pass.
- The spike (`spikes/live-onsets/RESULTS.md`) is the only measurement we have.
- The screen has to be read while playing. Principle 1 allows that if it is glanceable; nobody has drawn it yet.

### B. After playing, on a timeline

The player plays, stops, and sees the timeline with early and late notes marked. This is the take review, on a
scale.

- Needs nothing new.
- Players already know the timeline.
- Nine chat messages say the review arrives too late to connect with the playing. On a 20-second scale the wait is
  shorter than on a song section, but it is still afterwards.

### C. After playing, the player marks first

The player listens back, taps what they think was off, then sees the real marks.

- Needs playback and a tap target per note.
- Longest of the three. The player is not playing while they tap.
- Nobody in the chat asked for this.

### Side by side

| | A. While playing | B. Timeline after | C. Player marks first |
|---|---|---|---|
| New analysis | Yes | No | No |
| New screen | Yes | Small | Yes |
| Marks that are wrong | See spike | 2% | 2% |
| Time for one go | 60 s | 60 s + review | 2–3 min |
| Asked for by players | Yes (see 2) | Have it for songs | No |

## 5. When to suggest an exercise

Four moments were considered:

1. On the take review, when the main mistake is one the player's profile says is recurring.
2. When the app opens, before a song is picked (format 3.18).
3. After the third take of the same section with the same main mistake.
4. In the weekly coach note.

Moment 3 has the clearest reason behind it: the player has just tried three times and the same thing happened.
In the last 30 days, 412 of 3,412 sessions had three or more takes with the same main mistake.
Moment 1 would fire in about half of all reviews, which is too often. Moment 4 is a week late.

## 6. Where the thread leans

- Start with timing: it touches 84 players and four formats on the list serve it.
- Marking: B for the first version. It can be built on what exists, and A can follow once the detector is good
  enough on phones.
- Suggest at moment 3.
- Second: one change, eight times (3.6), for the 57 players with slow chord changes.
- Leave ring check (3.8) until per-string detection exists.

The three reviewer memos in this folder were written against this section.

## 7. Open

- How points work in an exercise, and whether an exercise score is kept anywhere.
- Whether exercises get their own place in the app or appear only when suggested.
- Whether a player can dismiss a suggestion for good.
- How the two phone sizes show marks during playing, if A is built.

## Appendix A: points

The ticket's example takes points away for each note that is off. Ways that could work, none chosen:

- Start at 100, lose a fixed amount per miss (the take review does this per bar, see `score.ts`).
- Start at 0, gain a point per note on time; a streak of eight doubles it.
- No number: a row of lights, one per note, and the aim is a full row.
- Lives: three misses and the go ends early.

A number that drops while the player is playing is one more thing to look at. A row of lights is glanceable.
Whether an exercise score counts toward anything else (the weekly coach note, the profile) is open.

## Appendix B: what each format needs that is not built

| Format | Analysis | Screen | Other |
|---|---|---|---|
| 3.1 Scale, marked as you go | Detector that runs during playing | New: marks during the take | Phone delay |
| 3.2 Scale, timeline after | None | Review screen with a new heading | Scale material |
| 3.3 Mark your own mistakes | None | Tap target per note, reveal | Playback of the take |
| 3.4 Click that drops out | None | Bar counter shows silent bars | Click pattern |
| 3.5 Half speed, then full | None | None | None |
| 3.6 One change, eight times | Gap before the first beat (small) | Result line | Chord pairs |
| 3.7 Change on the "and" | Gap before the first beat | A picture | Copy |
| 3.8 Ring check | Per-string detection | New: six strings | None |
| 3.9 Down-up evenness | Loudness per strum (small) | Result line | None |
| 3.10 Accent the two and four | Loudness per strum | Result line | None |
| 3.11 Play behind on purpose | None, or the detector of 3.1 | As 3.1 or 3.2 | None |
| 3.12 One fret off | None for single notes | Phrase playback | Phrases |
| 3.13 Count out loud | None | None | Voice must not confuse the analysis |
| 3.14 Tap the rhythm first | None | None | None |
| 3.15 The hard bar on a loop | None | None | One-bar loop |
| 3.16 Slow change ladder | Gap before the first beat | Ladder | None |
| 3.17 Play along with yourself | None | None | Playback during a take |
| 3.18 Daily one-minute warm-up | None | An offer when the app opens | The picking rule |

## Appendix C: material for the timing exercises

| Material | Notes | Tempos tried by beta players | Remarks |
|---|---|---|---|
| A minor pentatonic, one octave up and down | 12 | 60 to 120 | The scale most players already know |
| C major, one octave up and down | 16 | 60 to 110 | Open position; easier for beginners |
| G major, two octaves | 30 | 70 to 100 | Position shift in the middle is where people drag |
| Single string, four frets, up and down | 8 | 60 to 140 | Shortest; good for a first go |
| Open string, eighth notes | 16 | 80 to 160 | Right hand only |
| Chromatic, four notes per string | 24 | 60 to 100 | Often used as a warm-up already |

Quarter notes at 60 bpm are 1,000 ms apart; eighth notes at 120 bpm are 250 ms apart; sixteenths at 120 bpm are
125 ms apart. The on-time window in the take review is 35 ms either side.

## Appendix D: sessions with a repeated main mistake, last 30 days

| Same main mistake in | Sessions | Of 3,412 |
|---|---|---|
| 2 or more takes | 988 | 29% |
| 3 or more takes | 412 | 12% |
| 4 or more takes | 151 | 4% |

Of the 412, the main mistake was rushing in 168, slow chord changes in 97, muted or buzzing strings in 61,
dragging in 49, uneven strumming in 30 and wrong note in 7.
MD

cat > docs/research/exercises/competitors.md <<'MD'
# Other practice products: how they handle drills

Looked at on 2026-12-08. Six products, free tiers only. Names are as on their sites.

## Strumbee

Song-first. No drills. After a song it shows a percentage and three stars. Notes scroll toward a line and flash
green or red as they cross it; the flash is driven by pitch, not by timing.

## Chordlane

Has a "gym" tab with 40 drills sorted by technique. The player picks. Each drill is a video and then a play-along
with a score at the end. Nothing is aimed at the player's own mistakes. Reviews complain the gym feels like
homework.

## Riffyard

Timing trainer only. A click, a row of dots, each dot fills as the player hits a pad on the screen. It listens to
taps on the glass, not to an instrument. Very fast and very clear; people use it away from the guitar.

## Tonehatch

Teacher marketplace with a practice log. Teachers assign drills as text. No listening at all.

## Pickpath

Lessons in a fixed order. A "fix it" button on the result screen replays the weakest four bars at 70% speed.
This is the closest thing to a suggested exercise. It is always the same exercise.

## Barre & Co

Listens through the microphone and shows a timeline after each exercise, much like our take review. Their forum
has a long thread asking for feedback during playing; the company's answer is that phone microphones make it
unreliable.

## What to take from this

- Nobody picks a drill from the player's own recurring mistakes.
- Where feedback is shown during playing, it is driven by pitch or by taps on the screen.
- "Gym" tabs get used once.
MD

cat > docs/research/exercises/memo-reviewer-a.md <<'MD'
# Reviewer A: review of the dossier's lean

Asked to check section 6 of the dossier and say what I would change.

## Verdict

Agree with the lean. Build the timeline version first. Do not build marking during playing for the first version.

## Why

**It is the cheap one.** The ticket says this has to be extremely cheap and dead simple to do. The timeline
exercise is the take review pointed at a scale: a new entry in a list, a scale as the material, the review screen
with a different heading. I put it at two to three days of work. Marking during playing needs a new detector, a
new screen that has to be readable mid-take, and tuning on at least two phones. I put that at three weeks, and the
spike took a day and a half to get to numbers nobody liked.

**Marking during playing is risky.** The spike measured 180 ms on an iPhone 12, and 71% of sessions are on the
phone. At 120 bpm an eighth note lasts 250 ms, so the mark arrives most of the way to the next note. On sixteenths
it arrives after the next note has been played. A mark that points at the wrong note is worse than no mark.

**6% wrong marks, with points attached.** The example takes points off for each miss. On a 16-note scale that is
one wrong penalty in every go. Principle 6 says be right or be quiet. The after-the-take analysis is at 2%.

**It is unnecessary.** What the player needs is to see which notes were off on material short enough to remember.
A 20-second scale with the timeline two seconds later does that. The chat complaint about lateness was about song
sections of a minute or more.

## What I would change in the dossier

- Say plainly that A is a later version, after launch, if the timeline version shows players use exercises at all.
- Drop format 3.3 (player marks first). It is slower than both others.
- Put a number on "good enough on phones" before anyone starts on A.

## Recommended first version

Scale to a click, timeline afterwards (3.2), suggested after the third take with the same main mistake.
MD

cat > docs/research/exercises/memo-reviewer-b.md <<'MD'
# Reviewer B: review of the dossier's lean

## Short answer

The lean is right to avoid marking during playing in version one. I would go one step further than the dossier and
make the player do some of the work: format 3.3, where the player marks their own mistakes on the replay before
the real marks appear.

## Reasoning

1. **Cost per use.** I read "extremely cheap" as: nothing that costs us money each time a player does an exercise.
   All three options pass, since analysis runs on the device. So cost does not separate them and should not be
   used as an argument for the live version or against it.

2. **Live marking is risky and unnecessary.** Risky because of the phone numbers in the spike: 180 ms and 6% wrong
   marks. Unnecessary because the goal is that the player learns to hear their own timing, and a light that tells
   them does the hearing for them. Feedback that arrives during the action is followed, not learned from. When
   the light goes away the rushing comes back.

3. **The replay version trains the right thing.** The player listens, decides which notes were off, taps them, and
   then sees how close they were. Two scores: how well they played and how well they heard it. The second is the
   one that carries over to songs.

4. **Simple to build.** Playback of the take, the existing timeline with a tap target on each note, a reveal. No
   new analysis.

## Risks in my own proposal

- It is longer: two to three minutes against one.
- Players may find tapping on a timeline fiddly on a small phone.
- Nobody asked for it.

## Recommendation

Version one: mark your own mistakes (3.3), with the plain timeline (3.2) as the fallback if testing shows the
tapping is too fiddly. Marking during playing: revisit after launch.
MD

cat > docs/research/exercises/memo-reviewer-c.md <<'MD'
# Reviewer C: review of the dossier's lean

## Where I disagree

Section 6 picks the timeline because it can be built on what exists. That answers "what is easiest for us", which
is a different question from the one the ticket asks.

The ticket has exactly one example, and its defining property is in the words "while they play". Take that away
and what is left is the take review with a scale in it. Players already have the take review. Nine of them wrote
that it comes too late; one wrote "I need something that shows me when I'm doing it". The timeline version does
not answer them, on a scale or on anything else.

## On the spike numbers

They are real and they are from a day and a half of work.

- The 180 ms on the iPhone 12 is mostly the input block: the phone hands over 4096 frames at a time, about 93 ms
  of audio, and the detector then waits for a full frame on top. A smaller block was never requested. I do not
  know what the phone will give; it has to be tried.
- The 6% wrong marks come from a detector with no smoothing and a 35 ms window made for the review. An exercise
  can use a wider window than a review, because its job is to show rushing, which is a run of notes all early by
  more than that.
- Single notes on a scale are the easy case for a detector, and the example is a scale.

## Ways to keep it during playing and keep it simple

- Start where it already works: 40 ms on a laptop is fine.
- On the phone, mark the bar instead of the note if the delay cannot be brought down: the bar that was rushed
  lights up as it ends.
- Take points only for marks the detector is sure about; show the unsure ones without a penalty.
- Slow material first: at 70 bpm quarter notes are 857 ms apart.

## On "cheap"

For the player it has to be cheap: no setup, under a minute, nothing to read. That is how I read the ticket.
A one-minute exercise that needs three weeks of our time can still be the cheap one in that sense.

## Recommendation

Keep marking during playing as the first exercise. Spend two or three days on the phone delay before deciding
anything else. Use the timeline as the end-of-exercise summary, not as the exercise.
MD
