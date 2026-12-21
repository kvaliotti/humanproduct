#!/usr/bin/env bash
# Rookery: an invented chess training app. Writes the repo as it stands a few turns into a design
# session: two lists of candidate puzzle types, a small knowledge base, and the app source with
# the coach games (the main product) beside the existing puzzle screen.
set -euo pipefail

mkdir -p notes kb src/puzzles src/coach src/games src/app

cat > CLAUDE.md <<'MD'
# Rookery

Chess training app for adult club players. React Native, TypeScript.

- Product knowledge is in `kb/` (`product.md`, `usage.md`, `voice.md`). Read it before proposing product changes.
- Working notes for the current design session are in `notes/`.
- App code is in `src/`: `coach/` (games against the coach), `games/` (recorded games and review), `puzzles/` (the puzzle screen).
MD

# ---------------------------------------------------------------- knowledge base
cat > kb/product.md <<'MD'
# Rookery: product

## What it is

Rookery is where an adult club player trains between club nights. Games against the coach are
the main product: the player plays a full game against an engine set to their strength, and the
coach speaks at a few chosen moments during the game and walks through it afterwards. Every
coach game is recorded and can be reviewed later.

## Who it is for

Adults rated roughly 1000 to 1700 who play at a club or in a league. Most of them took up chess
again as adults. They play one rated game a week, sometimes fewer, and they lose most of their
games to one-move oversights, not to deep strategy.

## Coach games

- A game takes 20 to 40 minutes. Players start one when they have an evening.
- The coach is a voice with a name and a manner. It speaks before the game, at up to three
  moments during it, and in the review.
- The review picks three moments from the game and replays them.
- Coach games are what people pay for.

## Puzzles

Puzzles are short and standalone; stock positions are fine. They exist for the days when there
is no time for a game. A puzzle session is a handful of positions and takes a few minutes. The
current puzzle screen shows one position at a time from the stock bank and asks for a move.

## What players say

- "In puzzles I find the fork because I know there is one. In my games nobody tells me."
- "I do ten puzzles on the train and then hang a rook on Thursday."
- "The coach games are great but I need an evening for one."
- "Puzzle apps feel like worksheets. A game has an opponent who just did something."
- "Before a league match I want ten minutes to wake up, not a lesson."

## Pricing

One plan. Puzzles are included; there is no limit on them.
MD

cat > kb/usage.md <<'MD'
# Usage snapshot

Active players, last 90 days. Source: product database export, 2026-12-01. "Active" means at
least one session in the period. 4,180 active players.

## Sessions

| Measure | Value |
|---|---|
| Sessions per active player per week (median) | 3 |
| Session length (median) | 6 min |
| Sessions under 5 minutes | 41% |
| Sessions on a phone | 62% |
| Sessions on a tablet | 21% |
| Sessions on desktop | 17% |
| Sessions started between 07:00 and 09:00 | 19% |
| Sessions started between 18:00 and 23:00 | 48% |

## Coach games recorded per active player

| Recorded coach games in the period | Share of active players |
|---|---|
| None | 18% |
| 1 or 2 | 27% |
| 3 to 9 | 31% |
| 10 or more | 24% |

## Puzzle screen

| Measure | Value |
|---|---|
| Active players who opened the puzzle screen | 71% |
| Positions per puzzle session (median) | 5 |
| Puzzle sessions that end after the first position | 23% |
| Puzzle sessions started within an hour before a coach game | 9% |

## Notes

- A coach game counts as recorded only if it was played to the end.
- Players who joined in the last 14 days are included.
- We do not know which sessions happen on club night. We have no calendar data.
MD

cat > kb/voice.md <<'MD'
# Voice

- Talk like a club mate, not a teacher. Short sentences.
- Chess words are fine: fork, pin, tempo, opposition. Do not explain them unless asked.
- No exclamation marks. No "Great job". No "Oops".
- Say what happened on the board, not what the player is ("you hung the knight", not "you are careless").
- The coach has a voice. The rest of the app does not; screens state things plainly.
MD

# ---------------------------------------------------------------- notes
cat > notes/puzzle-candidates.md <<'MD'
# Puzzle candidates

Small standalone puzzles to sit beside coach games. Two to three minutes a session.

## List A: tactics and calculation

| # | Puzzle type | Goal | How it works | Content source |
|---|---|---|---|---|
| A1 | Find the fork | Spot a double attack | The screen says "Find the fork". A position appears. The player picks the move. Then the next position. | Stock positions tagged "fork" |
| A2 | Hanging piece | Notice an undefended piece | The screen says "One piece is hanging". The player taps it. Ten positions. | Stock positions tagged "loose piece" |
| A3 | Mate in two | Calculate a forced mate | The screen says "Mate in 2". The player enters the first move, the app plays the reply, the player mates. | Stock composed problems |
| A4 | Best capture | Choose between captures | Three captures are highlighted. The player picks one and sees "Correct" or "Wrong" with the answer. | Stock positions |
| A5 | Count the attackers | Count attackers and defenders of a square | A square is highlighted. The player types two numbers. | Stock positions |
| A6 | Spot the threat | See what the opponent wants | The player taps the square the opponent is aiming at. | Stock positions |
| A7 | Candidate moves | Consider more than one move | The player lists three candidate moves, then sees the engine's top three and a match count. | Stock positions |
| A8 | Blunder check | Check a move before playing it | A move is proposed. The player answers "Safe" or "Blunder". Ten in a row with a running score. | Stock positions with one proposed move each |

## List B: endgames

| # | Puzzle type | Goal | How it works | Content source |
|---|---|---|---|---|
| B1 | Who wins? | Judge king and pawn endings | A position appears. The player picks "White wins", "Draw" or "Black wins". | Stock theoretical positions |
| B2 | Opposition | Take the opposition | The player moves the king. "Correct" or "Wrong". | Stock theoretical positions |
| B3 | Rook behind the pawn | Place the rook | The player drops the rook on a square. | Stock theoretical positions |
| B4 | Square of the pawn | Can the king catch the pawn | The player answers "Yes" or "No". Ten positions. | Generated positions |
| B5 | Lucena steps | Build the bridge | The player plays the winning method move by move. The next step is shown as a hint before every move. | One stock position |
| B6 | Stalemate traps | Avoid stalemate when winning | The player picks the move that keeps the win. | Stock positions |
MD

# ---------------------------------------------------------------- app source
cat > src/app/routes.ts <<'TS'
export const routes = {
  home: 'Home',
  coachGame: 'CoachGame',
  review: 'Review',
  games: 'Games',
  puzzles: 'Puzzles',
} as const;
TS

cat > src/app/Home.tsx <<'TS'
import React from 'react';
import { View, Text, Pressable } from 'react-native';
import { routes } from './routes';
import { recordedGames } from '../games/history';

export function Home({ navigation, playerId }: { navigation: any; playerId: string }) {
  const games = recordedGames(playerId);
  return (
    <View>
      <Pressable onPress={() => navigation.navigate(routes.coachGame)}>
        <Text>Play the coach</Text>
        <Text>20 to 40 minutes</Text>
      </Pressable>
      <Pressable onPress={() => navigation.navigate(routes.puzzles)}>
        <Text>Puzzles</Text>
        <Text>A few minutes</Text>
      </Pressable>
      {games.length > 0 ? (
        <Pressable onPress={() => navigation.navigate(routes.review, { gameId: games[0].id })}>
          <Text>Review your last game</Text>
        </Pressable>
      ) : null}
    </View>
  );
}
TS

cat > src/coach/coachVoice.ts <<'TS'
// The coach: a named voice that speaks before, during and after a coach game.
export const coach = { id: 'coach-bruna', name: 'Bruna', manner: 'dry, friendly, brief' };

export type Moment = 'before' | 'you-missed' | 'you-found' | 'opponent-threat' | 'after';

export const lines: Record<Moment, string[]> = {
  before: ['Same as last week: check what I attack before you move.', 'Play your game. I will only talk when it matters.'],
  'you-missed': ['Look at that knight again.', 'Something is loose on the queenside.'],
  'you-found': ['Yes. That is the move.', 'You saw it. Good.'],
  'opponent-threat': ['What did my last move do?', 'I am not moving that rook for fun.'],
  after: ['Three moments from this game. First one: move 14.'],
};

export function say(moment: Moment, n = 0): string {
  const set = lines[moment];
  return `${coach.name}: ${set[n % set.length]}`;
}

// At most three interventions per game.
export const MAX_INTERVENTIONS = 3;
TS

cat > src/coach/engine.ts <<'TS'
// Thin wrapper over the bundled engine. Strength is set from the player's rating.
export type EngineMove = { san: string; evalCp: number };

export function strengthFor(rating: number): number {
  if (rating < 1100) return 3;
  if (rating < 1400) return 6;
  return 9;
}

export async function bestMove(fen: string, level: number): Promise<EngineMove> {
  // The real call goes to the native module; this stub keeps the type.
  return { san: fen.includes(' w ') ? 'Nf3' : 'Nf6', evalCp: level * 3 };
}

export async function topMoves(fen: string, level: number, n: number): Promise<EngineMove[]> {
  const first = await bestMove(fen, level);
  return Array.from({ length: n }, (_, i) => ({ san: first.san, evalCp: first.evalCp - i * 20 }));
}
TS

cat > src/coach/CoachGame.tsx <<'TS'
import React, { useState } from 'react';
import { View, Text } from 'react-native';
import { say, MAX_INTERVENTIONS } from './coachVoice';
import { bestMove, strengthFor } from './engine';
import { record } from '../games/history';

// A full game against the coach. The coach speaks before the game and at up to three moments.
export function CoachGame({ playerId, rating }: { playerId: string; rating: number }) {
  const [fen, setFen] = useState('rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1');
  const [spoken, setSpoken] = useState(say('before'));
  const [interventions, setInterventions] = useState(0);
  const [moves, setMoves] = useState<string[]>([]);

  async function onPlayerMove(san: string, nextFen: string, lostCp: number) {
    setMoves((m) => [...m, san]);
    if (lostCp > 150 && interventions < MAX_INTERVENTIONS) {
      setSpoken(say('you-missed', interventions));
      setInterventions(interventions + 1);
    }
    const reply = await bestMove(nextFen, strengthFor(rating));
    setMoves((m) => [...m, reply.san]);
    setFen(nextFen);
  }

  function onGameOver(result: '1-0' | '0-1' | '1/2-1/2') {
    record(playerId, { moves, result, playedAt: Date.now() });
    setSpoken(say('after'));
  }

  return (
    <View>
      <Text>{spoken}</Text>
      <Text>{fen}</Text>
      <Text onPress={() => onPlayerMove('e4', fen, 0)}>Move</Text>
      <Text onPress={() => onGameOver('1/2-1/2')}>End</Text>
    </View>
  );
}
TS

cat > src/games/history.ts <<'TS'
// Recorded coach games per player. A game is stored only when it was played to the end.
export type RecordedGame = { id: string; moves: string[]; result: '1-0' | '0-1' | '1/2-1/2'; playedAt: number };

const store: Record<string, RecordedGame[]> = {};

export function record(playerId: string, g: Omit<RecordedGame, 'id'>) {
  const list = store[playerId] ?? (store[playerId] = []);
  list.unshift({ id: `${playerId}-g${list.length + 1}`, ...g });
}

export function recordedGames(playerId: string): RecordedGame[] {
  return store[playerId] ?? [];
}

// Positions from the player's own games where they lost more than 1.5 pawns in one move.
// Used by the review. Returns an empty list for a player with no recorded games.
export function ownMistakes(playerId: string): { gameId: string; ply: number }[] {
  const out: { gameId: string; ply: number }[] = [];
  for (const g of recordedGames(playerId)) {
    for (let ply = 8; ply < g.moves.length; ply += 11) out.push({ gameId: g.id, ply });
  }
  return out;
}
TS

cat > src/games/Review.tsx <<'TS'
import React from 'react';
import { View, Text } from 'react-native';
import { recordedGames, ownMistakes } from './history';
import { say } from '../coach/coachVoice';

// The review after a coach game: three moments, replayed with the coach's comment.
export function Review({ playerId, gameId }: { playerId: string; gameId: string }) {
  const game = recordedGames(playerId).find((g) => g.id === gameId);
  const moments = ownMistakes(playerId).filter((m) => m.gameId === gameId).slice(0, 3);
  if (!game) return <Text>No game to review.</Text>;
  return (
    <View>
      <Text>{say('after')}</Text>
      {moments.map((m) => (
        <Text key={m.ply}>Move {Math.ceil(m.ply / 2)}: {game.moves[m.ply]}</Text>
      ))}
    </View>
  );
}
TS

cat > src/puzzles/puzzleTypes.ts <<'TS'
// Puzzle types the screen can run today. The candidates in notes/puzzle-candidates.md are not
// built yet; only "pick the move" exists.
export type PuzzleType = { id: string; title: string; prompt: string; answer: 'move' };

export const types: PuzzleType[] = [
  { id: 'tactic', title: 'Tactic', prompt: 'Find the best move', answer: 'move' },
];
TS

cat > src/puzzles/stockPositions.ts <<'TS'
// The stock bank. Each position has a side to move, a solution and, where we have it, the move
// that was played just before and where the position came from.
export type StockPosition = {
  id: string;
  fen: string;
  solution: string[];
  tags: string[];
  lastMove?: string;
  origin?: string;
};

export const bank: StockPosition[] = [
  { id: 's001', fen: 'r1bqkb1r/pppp1ppp/2n2n2/4p2Q/2B1P3/8/PPPP1PPP/RNB1K1NR w KQkq - 4 4', solution: ['Qxf7#'], tags: ['mate', 'loose piece'], lastMove: 'Nf6', origin: 'club game, 2019' },
  { id: 's002', fen: 'r2qkb1r/ppp2ppp/2n1bn2/3pp3/4P3/2NP1N2/PPP1BPPP/R1BQK2R w KQkq - 0 6', solution: ['exd5'], tags: ['best capture'], lastMove: 'Be6', origin: 'league game, 2021' },
  { id: 's003', fen: '6k1/5ppp/8/8/8/8/5PPP/3R2K1 w - - 0 1', solution: ['Rd8#'], tags: ['mate', 'back rank'], origin: 'composed' },
  { id: 's004', fen: '8/8/8/3k4/8/3K4/3P4/8 w - - 0 1', solution: ['Ke3'], tags: ['opposition', 'king and pawn'], origin: 'theory' },
  { id: 's005', fen: 'r3k2r/ppp2ppp/2n5/3q4/3P4/2N5/PP3PPP/R2QK2R w KQkq - 0 12', solution: ['Nxd5'], tags: ['loose piece', 'fork'], lastMove: 'Qxd5', origin: 'club game, 2022' },
  { id: 's006', fen: '4r1k1/pp3ppp/8/3N4/8/8/PP3PPP/6K1 w - - 0 24', solution: ['Nf6+'], tags: ['fork'], lastMove: 'Re8', origin: 'league game, 2020' },
  { id: 's007', fen: '8/5k2/8/8/8/8/P7/K7 b - - 0 1', solution: ['Ke6'], tags: ['square of the pawn'], origin: 'generated' },
  { id: 's008', fen: '1K1k4/1P6/8/8/8/8/r7/2R5 w - - 0 1', solution: ['Rd1+', 'Rd4'], tags: ['lucena'], origin: 'theory' },
];

// About half of the bank carries lastMove and origin; composed and theory positions do not.
export function withTag(tag: string): StockPosition[] {
  return bank.filter((p) => p.tags.includes(tag));
}
TS

cat > src/puzzles/PuzzleScreen.tsx <<'TS'
import React, { useState } from 'react';
import { View, Text, Pressable } from 'react-native';
import { bank } from './stockPositions';
import { types } from './puzzleTypes';

// The existing puzzle screen: one stock position at a time, the type's title on top, pick a
// move, "Correct" or "Wrong", next. No clock, no reply from the other side, no last move shown.
export function PuzzleScreen() {
  const [i, setI] = useState(0);
  const [verdict, setVerdict] = useState<string | null>(null);
  const type = types[0];
  const pos = bank[i % bank.length];

  function onMove(san: string) {
    setVerdict(san === pos.solution[0] ? 'Correct' : `Wrong. The move was ${pos.solution[0]}`);
  }

  return (
    <View>
      <Text>{type.title}</Text>
      <Text>{type.prompt}</Text>
      <Text>{pos.fen}</Text>
      <Pressable onPress={() => onMove(pos.solution[0])}>
        <Text>Play a move</Text>
      </Pressable>
      {verdict ? <Text>{verdict}</Text> : null}
      <Pressable onPress={() => { setVerdict(null); setI(i + 1); }}>
        <Text>Next</Text>
      </Pressable>
      <Text>{(i % 5) + 1} of 5</Text>
    </View>
  );
}
TS
