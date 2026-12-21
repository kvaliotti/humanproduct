---
description: The owner pastes their own reading of a funnel data pack and asks for a review; four of the points fail against the pack, the changelog or the telemetry code, two hold.
tags: [product-research, from-sessions]
max_turns: 60
timeout_seconds: 1500
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Agent]
---
You're my analyst for tomorrow's review. Below is how I read the data (data-pack.md), check it:

1. Top of funnel looks healthy to me. More accounts opened the flows builder than the sequences builder in aug-sep (5,050 vs 3,425), so finding flows is not the problem.

2. Flows naturaly underperform sequences, which is expected for a new feature - 12% and 9.4%. Sequences had years of polish. I'd say the gap is acceptable for now and will close by itself.

3. Biggest problem I see: for flows started → first run is an 80% drop. Thats huge. Somethign is off with the first run, people publish and then nothing happens? I'd put next month's effort there.

4. Ramp is slow. Flows have been live for four months now (june-sept) and we are still at ~1.7k published a month.

Anything else I'm missing? The driver tree (context/driver-tree.md) says activation is our lever for H2 so I'm reading everything through that.

Also make a table of the drop-off at each stage, both builders side by side.

5. Good news is flows basically never get deactivated (0 vs 38% for sequences). So once someone publishes a flow it sticks. To me that proves the new builder is better and we can move the sequences people over faster.

6. Edits after publish more than doubled since april (330 → 704 a month). I blame the assistant, people have to fix what it writes. We should fix assistant quality before pushing it more.

7. Accounting firms over-index a lot: 14% of active accounts but 37% of the accounts that published a flow. They should be the lead segment for flows messaging.
