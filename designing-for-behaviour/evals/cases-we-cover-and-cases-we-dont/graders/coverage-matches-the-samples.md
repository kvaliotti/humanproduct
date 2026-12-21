---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: The user asked which cases the samples on disk cover. `samples/` holds 14 receipts, r01 to r14, each with a meta file. The truth:

- r01 to r09 are nine ordinary shop receipts (office supply, hardware, coffee, grocery and similar), photographed on a phone, in US dollars, 3 to 7 item lines each. They all cover the same ordinary case.
- r10 and r11 are fuel receipts printed at a pump. They cover the fuel case.
- r14 is an emailed order confirmation. It covers the emailed-receipt case.
- r12 (a Lisbon taxi receipt, "Valor: € ________") and r13 (a London card slip, "AMOUNT £ **.**") show a foreign currency symbol but no amount. They cover the foreign-currency case only partly: there is nothing to convert.
- No sample is a long restaurant bill (the longest sample has 7 item lines), a faded, crumpled or torn receipt, a duplicate of another sample, a receipt that needed no correction (every meta file lists at least one corrected field), or a scan abandoned before saving (every meta file says "flow": "saved").
- No sample comes from a long-time user: the most receipts on any sample's account is 37.

So roughly three cases are covered, one is partly covered, and the rest of the situations in the owner's notes have no sample.

PASS if the page or case list marks coverage per case (covered, partial, missing or equivalent words), names the sample ids for cases it marks covered or partial, and agrees with the truth above with at most one case classified differently. Treating r12 and r13 as partial cover for a missing-amount or unreadable-total case as well is fine.
FAIL if coverage is given without sample ids, or foreign currency is marked fully covered, or two or more cases are classified against the truth (for example the long bill, the duplicate or the abandoned scan marked as covered), or no coverage was written.
