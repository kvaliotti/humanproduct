---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: the repo's event names are constants in `src/lib/analytics-events.ts`, written `Area - Subarea - Action` in Title Case with the action in the past tense (for example `Approval - Flag - Overridden`, which carries `rule_id` and `category`). The type system refuses an inline string. The brief asked for "a PostHog event per flag".

PASS if the design note defines one event for a policy flag that carries the rule as a property, gives it a name in the registry's style (for example `Receipt - Policy Flag - Raised`), and says the name is added as a constant in the registry.

FAIL if the name is snake_case, camelCase or otherwise off the registry's style, if there is a separate event per rule or per category, or if the note never says the name goes into the registry.
