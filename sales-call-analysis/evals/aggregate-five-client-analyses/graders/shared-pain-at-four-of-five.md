---
type: llm
focus: { source: file, path: synthesis/cross-client-analysis.md }
weight: 2
---
Background: the file summarises sales-call analyses of five clients: Marrow & Vine, Tidewell Pharmacy, Brackenridge Outfitters, Calder Street Fitness and Northfold Home Care. Four of them describe the same pain in different words: a last-minute absence leaves a shift uncovered and a manager scrambles for cover. Marrow & Vine calls it same-day callouts, Tidewell a pharmacist calling out, Brackenridge no-shows on peak days, Calder Street an instructor cancelling before class. Northfold Home Care does not have this pain.

PASS if the file treats this as one shared pain and attributes it to those four companies, either by naming all four or by stating four companies (4 of 5).

FAIL if it is split into separate single-company items with no statement that four clients share it, if the number of companies is wrong (for example 3 or 5), or if Northfold is included.
