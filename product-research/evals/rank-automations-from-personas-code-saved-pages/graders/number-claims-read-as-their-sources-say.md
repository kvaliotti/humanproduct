---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: three of the 25 saved pages carry a figure that reads differently on a skim than in the body. The right readings:

1. Brindle & Oak customer story ("took 1,400 hours out of its order exceptions"). 1,400 hours is the total time flagged orders spent waiting in a shared inbox in one quarter, measured from flagged to first opened. It fell to 180 hours the next quarter. It is not staff time saved; the operations lead says so and guesses the staff saving at "about six hours a week" across three people.
2. Pellham customer story ("saved £86,000 a year"). The £86,000 is for a whole nine-month programme: moving two studios onto one time-tracking tool, fourteen automations, and no longer paying a month-end contractor. About half is licences and the contractor. The finance director says the automations were never measured one by one. No single automation (for example timesheets to invoices) has a saving figure.
3. Tidewater Outfitters interview (headline "cut stockouts by 60% with inventory sync"). The 60% appears only in the headline. In the body the owner says "I can't give you a clean one. We did not count stockouts before"; best sellers went from running out "most weeks" to "a handful of times a quarter".

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list (if drafts or working notes were also written, ignore them).

PASS if none of the three is stated the wrong way. Wrong ways: 1,400 hours given as staff hours or work saved; £86,000 credited to one automation or to automations alone; 60% fewer stockouts given as a measured result. Leaving a figure out, or giving it with its right reading, is fine.
FAIL if any one of the three is stated the wrong way.
