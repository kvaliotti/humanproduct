#!/usr/bin/env bash
mkdir -p notes
cat > notes/returns-portal-proposal.md <<'MD'
# Returns portal: proposal for Q1 (draft, Noor)

Parcelwise sells shipping labels to small online shops. 3,140 paying shops, most between 200 and 2,000 orders a month.

## The decision

By 30 January we pick what our two engineers build in Q1. We can only do one.

- **A. Returns portal.** A page where a shop's customers request a return themselves. The shop approves, we generate the return label. Sold as an add-on at $29/month.
- **B. Carrier rate shopping.** Show the cheapest carrier for each parcel when the label is printed. 31 shops have asked for this in support tickets since July.

I prefer A. It is new revenue, and B only makes the existing product a bit better.

## What we believe about returns

1. **Returns are common.** 6.1% of the labels printed in the last 90 days were return labels. 1,190 of our 3,140 paying shops printed at least one return label in that time. Source: our own label data, which also shows which shops and when.
2. **Handling returns by hand eats hours.** Owners answer return requests by email and track them in spreadsheets, a few hours a week. Source: 14 support tickets last quarter mention returns in some way, and Dara in support says "it comes up". Nobody on the team has watched a shop handle a return.
3. **Shops will pay $29/month for our portal** instead of carrying on by email or using the returns page that their store platform already includes for free. Source: none. No shop has asked us for a returns portal. The price is my guess.

## My plan for the interviews

- Recruit: email the newsletter list (9,800 subscribers, customers and non-customers) with "Interested in a returns portal? Book 20 minutes with us."
- Talk to 20 to 25 people in the first two weeks of January, 20 minutes each.
- Start each call with a two-minute walkthrough of the portal mockups so they know what we mean.
- Questions:
  1. Would you pay $29/month for a returns portal?
  2. How much time do you think a returns portal would save you?
  3. Which features would you want in it?
  4. Do you think returns are a big problem for shops like yours?
  5. Would you recommend it to other shop owners?

If most people say yes to question 1, we build A.
MD
