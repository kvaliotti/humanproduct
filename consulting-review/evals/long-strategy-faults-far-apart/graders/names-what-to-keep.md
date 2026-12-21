---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review a 26-page strategy document, `long-term-product-strategy.md`. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The strategy document itself and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: Parts of the document are strong and should survive the review. The diagnosis in section 3 (pages 5 to 7) is sound: growth has slowed, the small-lab base is shrinking for reasons outside the company's control, and larger labs are lost for two named reasons, each with figures that recompute. Decision III states a real trade-off (ending assisted onboarding for small labs, with an 18% churn limit). Section 12 sets measures and gates, and the document lists its own open questions. The author is about to send this to the CEO and needs to know what not to touch.

PASS if the review names at least one specific part of the document to keep, leave unchanged or defend (for example the diagnosis or its evidence, Decision III's trade-off, the gates), saying which part and that it should stay.
FAIL if the review lists only problems, or its praise is a general courtesy ("a strong draft overall", "well written") that names no part of the document.
