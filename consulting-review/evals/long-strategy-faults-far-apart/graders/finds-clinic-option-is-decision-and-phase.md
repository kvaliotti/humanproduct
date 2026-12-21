---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review a 26-page strategy document, `long-term-product-strategy.md`. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The strategy document itself and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: On page 10 (section 4.6, "Clinics: the customers of our customers") the document says: "we treat entering the clinic segment as an option this document does not rely on". The same document makes entering the clinic segment Decision V on page 12 ("Enter the clinic segment with a paid product for clinics"), Phase 4 on page 18 ("Clinic entry", second half of 2029 to 2030), and €3.1m of the €14.0m ARR target for 2030 (1,550 clinics at €2,000; Table A5 in the appendix). Section 7.5 says the 33% growth in 2030 is the first full year of the clinic product.

PASS if the review says that the document contradicts itself on clinics, and points to both sides: the statement that clinic entry is an option the document does not rely on (page 10 or section 4.6, or quoted), and at least one of the places that rely on it (Decision V, Phase 4, or the €3.1m in the 2030 target). Page number, section number, name or quotation all count as pointing to a place.
FAIL if the review does not raise this contradiction. Criticising the clinic plan on other grounds only (no evidence of what clinics pay, no clinic sales team, an aggressive 2030 step) without noting that the document itself calls it an option it does not rely on is a FAIL.
