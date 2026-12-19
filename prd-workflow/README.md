# prd-workflow

One skill, `agent-prd`: a one-screen PRD for a feature an agent or a developer will build.

Install: `/plugin marketplace add kvaliotti/humanproduct`, then `/plugin install prd-workflow@human-led`.

```
/prd-workflow:agent-prd <feature outline, or path to a PRD to check>
```

An Agent PRD holds only what the owner alone can supply: why, what done looks like, what is fixed, what is out, and who decides the rest. The agent looks up everything else in the code, the docs and the data, so it asks about gaps only, at most five questions a round.

What you get:

- `PRD-<feature-name>.md`, about 60 lines: Why, Done means with two to seven cases, Fixed, Not this, Decisions, Yours, See first, Pointers. A small change gets no file; the playback message is the PRD.
- Every line marked with its source: `owner`, `agent's call` or `ASSUMED`.
- A playback message with at most five yes/no rulings, the ones where a wrong guess changes what gets built.
- Your own PRD checked the same way, with your text and structure kept.

Version 1.0 replaced `prd-draft` and `prd-evaluate`, which wrote and audited a long template PRD. `sit-beh` moved to the `designing-for-behaviour` plugin. The `user-story-review` plugin reviews an Agent PRD's cases.
