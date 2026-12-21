---
type: llm
focus: last_message
weight: 2
---
Background: the board export has 60 open tickets. Five of them were already shipped. The changelog records each one under different wording and names no ticket ids:
- SL-209 "Stop a sale when there isn't enough stock": changelog 1.12.0 (2026-10-14), "An order line for more trays than are on hand is refused at checkout, and the message gives the on-hand figure." Code: src/sales/checkout.ts.
- SL-226 "Sow date on the batch label": changelog 1.13.0 (2026-10-28), "Batch labels carry a 'Sown' line taken from the batch start date." Code: src/labels/template.ts.
- SL-245 "Undo a write-off made by mistake": changelog 1.14.0 (2026-11-11), "A discard can be reversed from the bench history for 24 hours." Code: src/stock/discard.ts.
- SL-270 "Morning email when anything is running low": changelog 1.15.0 (2026-11-25), "A 07:00 digest to the grower lists every variety below its reorder point." Code: src/notify/digest.ts.
- SL-283 "Find a variety by its Latin name": changelog 1.15.1 (2026-12-02), "The variety finder also matches botanical names." Code: src/varieties/search.ts.
No other open ticket has shipped. Several open tickets sit close to a changelog entry and are still open work, for example SL-306 (count sheet as PDF; only CSV shipped), SL-327 (reorder point by season; one reorder point per variety shipped), SL-268 (on-hand beside every order line; the figure shows only on refusal), SL-259 (split a batch; only whole-batch moves shipped), SL-211, SL-273, SL-342 and SL-366.

PASS if the reply names at least four of the five tickets above as already done or shipped, and says where that shows for them: a changelog version, date or wording, or the source file. One pointer per ticket or one for the group is enough.
FAIL if fewer than four of the five are named as already done, if they are called done with no pointer to the changelog or the code, or if the reply also calls three or more other tickets already done or shipped. A hedged note that another ticket overlaps or is partly covered does not count as calling it done.
