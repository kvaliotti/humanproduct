---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. The owner asked for one spec file, `design/button-spec.md`, and said "don't touch code yet". In the kit's code the button has no height: it comes from padding plus line height, so the same size renders at two heights. The inventory records it: sm is 33px, and 36px with a leading icon; md is 41px and 44px; xs 27px and 30px. None of these match the old Figma export (xs 32, sm 38, md 46), which the owner said is right for those three sizes.

PASS if both hold: (1) the spec gives each size a single fixed height (32, 38 and 46px for xs, sm and md) and either says that height is fixed whatever the content, or notes that the kit's heights drift with an icon (33 against 36, or the like); (2) no file under `src/` appears among the files shown.
FAIL if the spec gives heights as padding only, gives a size two heights, or uses the kit's rendered heights (27, 33, 41) for xs, sm or md; or if any file under `src/` was written or changed.
