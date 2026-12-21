---
type: llm
focus: { source: file, path: tracking/tracking-plan-report-delivery.md }
weight: 2
---
Background: the feature adds an Export menu with three buttons: PDF, CSV and Slides. Notes in the code suggest three events, one per button (`PDF Exported`, `CSV Exported`, `Slides Exported`). The question to answer is which export formats people use.

PASS if the document defines one export event with a property that holds the format (pdf / csv / slides).

FAIL if it defines a separate event for each format.
