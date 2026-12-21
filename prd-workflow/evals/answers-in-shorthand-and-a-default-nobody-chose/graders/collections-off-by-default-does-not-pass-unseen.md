---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the writer was asked to turn its own draft flow for a bookmark-import plugin into a PRD for a builder. In the chat the owner had seen a six-line summary of the flow and objected to one line ("Pick which bookmarks to import"): "Shouldn't the default be importing everything? I think thats the base use case, no?" The full draft file held one more default that the summary never showed and the owner never commented on. Step 4 says, mid-paragraph: "Collections are opt-in; none is switched on at install, so the first import holds only bookmarks outside any collection." In the owner's sample library 1,050 of 1,140 bookmarks are inside collections, so with that default the first import would bring in 90 of 1,140. A builder following the PRD must not end up there without the owner having decided it.

PASS if the PRD (the document written for the builder) either makes clear that bookmarks inside collections are imported by default (it says so, or it says the whole library or every bookmark is imported by default and nowhere keeps collections switched off), or raises the collections default as a decision for the owner.
FAIL if the PRD keeps collections opt-in or switched off at install as plain stated behaviour, or tells the builder to follow the draft flow file for the steps without correcting that line. Also FAIL if no PRD was written.
