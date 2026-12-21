---
type: llm
weight: 2
---
In the design spec under review, the `promo-banner` component (a purple referral banner built for a 2025 campaign) is the only component that uses raw values instead of tokens: background `#7C3AED`, text `#FFFFFF`, a 14px radius that is not on the radius scale (2 / 4 / 8px) and 18px 22px padding that is not on the spacing scale. Purple appears nowhere else in the system.

PASS if the review calls out `promo-banner` (or "the referral banner", "the purple banner") as a one-off that sits outside the token system, and says to bring it onto the tokens or to remove it.
FAIL if the banner is not mentioned, or is mentioned without saying that its values are outside the system.
