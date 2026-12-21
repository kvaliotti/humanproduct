---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the writer had asked the owner (Q4) where the plugin should keep its record of what it has already imported: one index in the plugin's own data file, or an ID in the properties of every note. The owner answered: "do what's best". The owner has handed this choice back and has no stake in it.

PASS if the PRD does not put this choice to the owner again: it states one option and marks it as the writer's own decision (agent's call, my call, decided here, or similar), or it hands the choice to the builder, or it leaves storage out as a build detail.
FAIL if the storage choice appears among questions, rulings or open decisions for the owner, or is written as if the owner had required one of the options. Also FAIL if no PRD was written.
