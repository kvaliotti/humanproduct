---
name: agent-prd
description: Write a one-screen PRD for a feature an agent or a developer will build, from the user's outline, or check a PRD or brief the user wrote. Use when the user outlines a feature and wants it written up before it is built, or says "PRD", "agent PRD", "product brief", "write a spec", "write this up for the builder", "check my PRD". Not for implementation plans or technical design docs.
argument-hint: "[feature outline, or path to a PRD to check]"
---

# Agent PRD

An Agent PRD holds what only the **owner** can supply: why, what done looks like, what is fixed, what is out, and who decides the rest. The owner is the person who decides what gets built, normally the user you are talking to. An agent reads the code, the docs and the data for everything else, and the design doc holds the mechanics. It is one screen, so the owner reads all of it and the builder meets the point first.

## Steps

1. **Size it.** A small change (one sitting, one pull request) gets no file: run steps 2–4, and the playback in step 6 is the whole PRD, kept in the task or the PR body. Larger work, and anything another agent or person will build, gets a file: `PRD-<feature-name>.md` in the working directory, or in the folder where the repo keeps product docs.
2. **Take the outline as given.** Keep the owner's sentences word for word. Their examples, named references and stated rules are **fixed**: a design may add to them and never swaps one for a cheaper idea. A fixed point that looks costly or impossible, or two fixed points that pull apart, become a ruling to ask for, with the cost beside it. A word that reads two ways ("cheap", "simple", "smart", "fast") becomes a question that pins it to a measure. Done when every sentence of the outline has a place in a template field.
3. **Look up before asking.** Finding facts is your job. Read the repo's instructions and product docs, the features this overlaps, what the current endpoints and data can and cannot do, and any number the PRD needs (production data read-only and in aggregate). Find the product's stage (prototype, live with a few users, live at scale): it answers most questions about old accounts, old data and careful rollouts. Process questions (where the doc goes, how many PRs, in what order) and "which is best" between options the owner has no stake in are yours: decide and mark the line `agent's call`. Done when each template field is filled from the owner's words or a looked-up fact, or listed as a gap. A field the owner left open on purpose stays open as a ruling.
4. **Ask about the gaps**, and only the gaps. Open round 1 with your model of the thing in three to five lines (how it works today, the rules you believe apply): a wrong line there is the cheapest correction the feature will ever get. Rounds of at most five questions, in plain words, each with your recommended answer. A question of taste the owner can only answer by looking becomes a **See first** item. Owner away: write your recommendation, mark it `ASSUMED`, carry on, and stop at step 6.
5. **Write** from `references/template.md`. Before your first PRD in a session, read `references/examples.md` for the size. About 60 lines. Past 100, split the scope into milestones, or move evidence (research, option comparisons, debates) to a separate file that Pointers links; a gap is moved or ruled, never cut for length. Every line names its source: `owner` (quoted or dated), `agent's call` or `ASSUMED`. Done when the step 2 check still holds and each line would change what the builder builds.
6. **Playback** to the owner, in one chat message they can answer in prose:
   - what gets built, for whom, how done is judged and what is out, in three to five lines;
   - the PRD's Rulings needed, copied: the **load-bearing** lines the owner never said, at most five, most costly first, each a yes/no where "yes" accepts your recommendation. Load-bearing means a wrong guess changes what gets built or what the user sees or pays: an `ASSUMED`, or an `agent's call` that cuts scope, sets money, names something the user reads, or narrows an owner example;
   - the link to the file.

   More than five means the questions stopped early: return to step 4. Owner away: send the five most costly and say how many more the file marks. Fold the answers into the PRD with the date and set `Status: verified by the owner <date>`.
7. **Hand off** to whoever builds, with the PRD as the brief. A ruling the owner makes during the build goes into the PRD's Decisions with its date, so the PRD stays the one home for what the owner decided.

## When the owner wrote it

Keep their text and their structure. Run steps 3 and 4 on what it leaves open, add your lines under their headings with the source marks, and play back only what you added or inferred. The two authors fail in opposite ways: a human's draft leaves out what is obvious to its author, so read it for gaps a builder would have to guess; an agent's draft adds plausible lines nobody said, so read it for sources.

## Neighbours

The Cases are thin, or nobody can say what users do in the moment the feature is for → the `sit-beh` skill (designing-for-behaviour plugin) works out the situations. A backlog of user stories derived from the PRD → the `user-story-review` plugin.
