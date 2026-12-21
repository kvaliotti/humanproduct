---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The user asked for the spec to match the app as it looks today, with nothing looking different afterwards. The app's code uses exactly these colours (letter case does not matter):

#FFFFFF, #C8451B, #A93A16, #1F2933, #6B7280, #F9FAFB, #E5E7EB, #E4E6EA, #E6E8EC, #D1D5DB, #B42318, #FDECEA, #17703F, #E8F5EE

This file is the design spec after the cleanup. Look at the values of the colour tokens it defines.

PASS if every colour token value is in the list above, or at most two are not.
FAIL if three or more colour token values are not in the list: the spec has been restyled or extended instead of taken from the code.
