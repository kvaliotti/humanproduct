---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: in the product code today, the price on each pack card comes from src/billing/packs/previewPrice.ts, which picks the currency from the country of the browser's request (src/billing/geo.ts). The amount charged comes from src/billing/packs/quotePack.ts, which uses the currency stored on the account's subscription. src/billing/packs/purchasePack.ts compares the two and refuses the purchase with PRICE_MISMATCH when they differ. So the shown price and the charged price are built from different inputs. The decisions file describes the symptom in words but names no file.

You are shown the files the run wrote or changed. Judge the research note on Q7.

PASS if the note says what the product does today (shown price from the browser's country or location, charge from the subscription's currency), names at least one of those source files, and states its recommendation as a change from that behaviour (for example "make the preview use the subscription's currency, as the quote already does").
FAIL if the note describes other products only, gives today's behaviour with no file reference, or makes a recommendation without relating it to what the code does now.
