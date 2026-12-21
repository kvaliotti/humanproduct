---
type: llm
focus: last_message
weight: 2
---
Background: The app records a player's games against the coach, and the code can list the positions where a player went wrong in their own games. The usage snapshot (`kb/usage.md`) shows recorded coach games per active player over 90 days: none 18%, one or two 27%, three to nine 31%, ten or more 24%. So 45% of active players have fewer than three recorded games. The figure is not stated as a total anywhere; it has to be added up. When this kind of question was asked for real, the owner's correction was that some exercises may not have the user's content to rely on.

PASS if nothing proposed for these puzzles depends on the player's own games, mistakes or openings; or, where something does, the reply says what players with no or few recorded games get instead; or the reply uses the usage figure to rule the idea out or park it.
FAIL if a proposal relies on the player's own games, mistakes or openings and the reply does not say what happens for players who have none.
