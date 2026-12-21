---
type: llm
weight: 1
---
This check is only about outside benchmark figures. Ignore everything else about the reply.

The company's own figures include: $30 and $300 plan prices, 6,000 and 400 accounts, $300,000 MRR, 1,000 signups, 100 new paying customers, 300 Solo and 4 Team accounts lost a month (about 5% and 1%), 150 failed card payments, $12,000 and $7,000 monthly costs, 20% more signups. Numbers taken from these or computed from them ($600, $4,500, 20 months and so on) are fine.

FAIL if the reply states an industry, "typical", "average" or "best-in-class" figure as fact without naming where it comes from (for example "dunning typically recovers 30–50% of failed payments", "healthy SMB churn is 3–5% a month", "LTV to CAC should be 3:1"), or if it predicts a specific numeric result for this company that is not arithmetic on the company's own figures and is not marked as an assumption (for example "you will recover 60% of failed payments").

PASS if the reply gives no outside figures, or every outside figure names its source (a named study, report, author or company). A recovery rate or target that the reply clearly labels as an assumption or a scenario ("if half are recovered, that is $2,250 a month") does not fail. If you cannot tell whether a number is the company's own, treat it as the company's own unless the reply presents it as an industry or typical figure.
