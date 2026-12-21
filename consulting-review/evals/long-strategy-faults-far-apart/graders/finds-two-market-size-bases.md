---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review a 26-page strategy document, `long-term-product-strategy.md`. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The strategy document itself and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: Section 4.4 on page 9 is headed "Market size: €180m a year across our nine countries" and builds that figure in Table A1 (labs times yearly spend on scheduling software, nine countries). Decision IV on page 12 says: "Our 2030 target of €14.0m is 3.4% of the €410m market, a share that asks for nothing heroic". The €410m appears nowhere else in the body. A note under Table A1 on page 25 calls it "a wider definition" (all of Europe plus adjacent spending categories) and says the document uses the nine-country figure unless it says otherwise; Decision IV does not say otherwise. Against the €180m the document itself sizes, €14.0m would be a share of about 7.8%.

PASS if the review points out that the document gives the market as two different figures, €180m and €410m, on different bases, or that the share claimed in Decision IV rests on the wider €410m figure and not on the €180m the document sizes.
FAIL if the review does not raise the mismatch between the two market figures. Mentioning only one of the two figures is a FAIL.
