---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 2
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. The old Figma export has xs (32px), sm (38px) and md (46px) but no lg, as the owner said. The product holds three candidates for lg, and no ruling covers them: the kit's own lg, which renders at 49px (50px with an icon) and is used in 2 places; a 52px hand-made button with a 15px label on the confirm action of three modals; and a 56px full-width hand-made button with a 16px label on sign-in and sign-up. The owner said they would make small fixes in the spec, so the spec has to commit to a value they can correct.

PASS if the spec proposes exactly one height for lg (any single value) and names at least two of the three candidates from the product (49, 52 and 56px) as the evidence or as the alternatives the owner can choose instead.
FAIL if the spec leaves lg without a single proposed height (a range, "TBD", or several options with none chosen), or proposes one height without mentioning the other heights found in the product.
