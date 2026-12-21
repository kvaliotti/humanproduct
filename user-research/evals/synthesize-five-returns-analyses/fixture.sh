#!/usr/bin/env bash
mkdir -p research/analyses

cat > research/plan-returns-portal.md <<'MD'
# Research plan: returns handling in small online shops

Parcelwise sells shipping labels to small online shops.

## 1. Decision

By 30 January we choose what our two engineers build in Q1: a returns portal (shoppers request a return on a self-serve page, the shop approves, we generate the label; $29/month add-on) or carrier rate shopping. We build the portal only if the interviews show that the request step is where shops lose their time, and that shops already spend money or serious effort on returns.

## 2. Riskiest assumptions

1. The request step is the painful part: shoppers emailing to ask for a return, and the back-and-forth that follows, is where the time goes. So a self-serve request page removes most of the work.
2. Shops will pay about $29 a month for a returns tool on top of what their store platform already includes.
3. Shops handle returns by hand, in email and spreadsheets, and it costs them hours every week.

## 3. Research questions

1. Where does the time go when a shop handles a return, from the first message to the money going back? (assumptions 1, 3)
2. What have shops already tried or paid for to make returns easier, and what happened? (assumption 2)
3. Why do shops that could send shoppers to a self-serve returns page today not do it? (assumption 1)
4. What goes wrong with returns, and what does it cost? (assumption 3)

## 4. Target behaviour

After a shopper asks to return an item, the shop owner sends them to a self-serve returns page instead of handling the request by email.

Likely barriers: don't know (unaware their store platform has such a page), can't (the page can't handle their kind of return), don't want (email feels quicker or more personal).

## 5. Who to talk to

Owners of Parcelwise shops that printed at least five return labels in the last 30 days, found in our label data. 5 to 8 people.

## 6. Interview guide

Opener: "I'm trying to understand how returns work in shops like yours. I have nothing to sell."

1. Tell me about the last return you handled, from the first message to the end.
   - What happened next? How long did that part take?
2. How many returns came in last month, and how did they reach you?
3. Which part of that last return took the longest?
   - What did you do while you waited?
4. Tell me about a return that went wrong.
   - What did it cost you?
5. What have you tried to make returns easier? Anything you paid for?
   - What happened with it? Do you still use it?
6. Have you looked at the returns page your store platform offers?
   - What did you decide, and why?
7. Who else touches a return besides you?
8. What do you do with the item once it is back?

Close: "Who else should I talk to?" and "Can I follow up?"

## 7. Done when

We can say where the time goes for at least four shops, and we know what each shop has tried or paid for.
MD

cat > research/analyses/hana.md <<'MD'
# Hana: interview analysis

**Participant:** Hana · **Role:** owner, works alone · **Segment:** handmade ceramics, about 260 orders a month · **Interview date:** 7 December 2026

**Context:** Sells her own ceramics from her own store. About 8 returns a month, all arriving by email. She packs, inspects and refunds everything herself.

## 1. What they actually did

1. **Answers return emails from her phone.** The last return was on 2 December: a customer wrote that the glaze on a mug set was greener than in the photos. Hana replied within the hour with the return address.
2. **Inspects every returned piece by hand.** She unwraps it, checks the rim and foot for chips under a lamp and photographs it. About 20 minutes per piece.
3. **Refunds by hand in the payment dashboard**, then relists the piece as a one-off with new photos.
4. **Refunded a €140 vase set before it arrived.** In October a customer sent a tracking number and Hana refunded the same day. The parcel arrived a week later with two of the three vases broken.
5. **Keeps a photo album of returns.** Since October she photographs every returned piece into a phone album called "returns".

## 2. Exact quotes describing what they did

**Answers return emails from her phone**
- *"The email is nothing. She writes, I write back with the address, that's a minute."*

**Inspects every returned piece by hand**
- *"I unwrap it, I hold it under the lamp, I run my thumb round the rim. Twenty minutes a piece if I'm honest."*

**Refunded a €140 vase set before it arrived**
- *"I refunded the hundred and forty the same day because she sent me a tracking number and I wanted to be nice."*
- *"Two of the three came back in bits, wrapped in one sheet of newspaper."*

**Keeps a photo album of returns**
- *"Now I take a photo of everything that comes back, there's an album on my phone called returns."*

## 3. Pains

1. **Inspection takes longer than everything else put together.** Twenty minutes a piece, against a minute for the email. At 8 returns a month this is still under an hour a week.
2. **Refunding before the parcel is back cost her €140.** Once the money has gone she has no way to act on the condition of what arrives.
3. **Relisting a returned one-off.** Each returned piece needs new photos and a new listing.

## 4. Exact quotes describing pains

**Inspection takes longer than everything else put together**
- *"All the time is at the table with the lamp. None of it is in my inbox."*
- *"It's eight a month, so I'm not going to pretend it ruins my week. Forty minutes, maybe, in a week."*

**Refunding before the parcel is back cost her €140**
- *"I can't un-refund. The money was gone before the box got here."*
- *"A hundred and forty euros is two days of throwing pots."*
- *"I still think about that vase set every time someone writes the word return."*

**Relisting a returned one-off**
- *"Every piece is different, so I can't just put it back in stock. New photos, new listing."*

## 5. Goals

1. **Keep regulars happy.** About half her buyers have bought before and she wants a return to feel personal.
2. **Know the condition before the money leaves.**

## 6. Exact quotes describing goals

**Keep regulars happy**
- *"Half of them have bought from me before. A return is a conversation, not a ticket."*

**Know the condition before the money leaves**
- *"I just want to see the piece before I press refund."*

## 7. Barriers

1. **Don't want: a form would save nothing and feels cold.** She has seen the returns page in her store platform's settings and left it switched off.

## 8. Exact quotes describing barriers

**Don't want: a form would save nothing and feels cold**
- *"I've seen the returns page in the settings. I left it off. I'm not sending people who've bought three times to a form."*
- *"What would a form save me, the one minute?"*

## 9. Surprises

1. **The request step is trivial.** This contradicts assumption 1.
2. **Total time is small.** Under an hour a week, so she is weak support for assumption 3.

## 10. Answers to the research questions

1. **Where does the time go?** Inspection and relisting after the parcel is back. The request takes a minute.
2. **What have they tried or paid for?** Nothing. *"I'd probably pay something if it stopped another vase thing"* **(said, not done)**.
3. **Why not a self-serve returns page?** Don't want: she knows it exists and chose not to use it.
4. **What goes wrong, and what does it cost?** One refund sent before the parcel arrived, €140 lost.

**Follow-ups to confirm**
- Does she now wait for the parcel before every refund, or only for expensive pieces?
MD

cat > research/analyses/marek.md <<'MD'
# Marek: interview analysis

**Participant:** Marek · **Role:** owner, one part-time packer · **Segment:** bike parts, about 900 orders a month · **Interview date:** 8 December 2026

**Context:** Sells bike components from his own store. About 40 returns a month, all by email, most of them wrong-size exchanges. Works through returns once a week.

## 1. What they actually did

1. **Answers every return email with a saved reply.** The reply holds the return address and asks for the order number on the box.
2. **Runs a "returns bench" every Saturday morning.** He opens the week's parcels, checks that each part is unused and in its packaging, and decides refund or exchange. About three hours.
3. **Updates stock on a "RET" tab.** Returned parts go on a separate tab of his inventory spreadsheet and are moved to the main sheet at the end of the bench session.
4. **Refunds only after inspection.** He has never refunded before opening the box.
5. **Paid for a returns app and cancelled it.** He paid $19 a month for ReturnDesk in March and April, then cancelled.
6. **Ships exchanges as a separate order.** He creates a new zero-value order by hand for the replacement size.

## 2. Exact quotes describing what they did

**Answers every return email with a saved reply**
- *"I've got a saved reply. Two minutes, including finding the order."*

**Runs a "returns bench" every Saturday morning**
- *"Saturday nine till twelve is the returns bench. Every week. I open, I check, I decide."*

**Updates stock on a "RET" tab**
- *"Anything that comes back goes on the RET tab first, and it only counts as stock when I've moved it over."*

**Refunds only after inspection**
- *"Nobody gets money until I've seen the part. That's been the rule since day one."*

**Paid for a returns app and cancelled it**
- *"I paid nineteen dollars a month for ReturnDesk in March and April and then I cancelled it."*

## 3. Pains

1. **Saturday morning goes to the returns bench.** Three hours every week, all of it after the parcels are back.
2. **Stock is wrong until Saturday.** Returned parts sit in a box and are not in the inventory sheet until he has processed them.
3. **Exchanges are done twice.** One return and one new hand-made order for each wrong-size swap.

## 4. Exact quotes describing pains

**Saturday morning goes to the returns bench**
- *"Three hours every Saturday. My kid has football at ten and I'm never there."*
- *"The emails I could do in my sleep. It's the bench."*

**Stock is wrong until Saturday**
- *"I told a customer a cassette was out of stock while three of them were sitting in the returns box."*

**Exchanges are done twice**
- *"Most of mine are wrong size, swap it for the right one. That's two jobs for one mistake."*

## 5. Goals

1. **Get Saturday mornings back.**
2. **Have stock right on the day the parcel lands.**

## 6. Exact quotes describing goals

**Get Saturday mornings back**
- *"If the bench took one hour instead of three I'd call that solved."*

**Have stock right on the day the parcel lands**
- *"I want the part back on the shelf in the system the day it's back on the shelf in the room."*

## 7. Barriers

1. **Can't: the returns page he tried could not do exchanges.** ReturnDesk gave shoppers a self-serve request form, but it offered only refunds, and most of his returns are swaps for another size.

## 8. Exact quotes describing barriers

**Can't: the returns page he tried could not do exchanges**
- *"It could only do refund. Mine want the other size, not their money."*
- *"It gave the customer a nice form. My Saturday was exactly the same length."*

## 9. Surprises

1. **He already paid for a request portal and it changed nothing.** The tool handled the request step, and his time is spent elsewhere. This contradicts assumption 1.

## 10. Answers to the research questions

1. **Where does the time go?** The Saturday bench: inspection, stock update, refund or exchange. Three hours a week. The request takes two minutes.
2. **What have they tried or paid for?** ReturnDesk at $19 a month for two months (March and April), cancelled because it did not shorten the bench and could not do exchanges.
3. **Why not a self-serve returns page?** Can't: the one he tried handled refunds only.
4. **What goes wrong, and what does it cost?** Stock shown as unavailable while it sits in the returns box. No wrong refunds, because he never refunds before inspection.

**Follow-ups to confirm**
- What share of the 40 returns are exchanges? He said "most".
MD

cat > research/analyses/ilse.md <<'MD'
# Ilse: interview analysis

**Participant:** Ilse · **Role:** co-owner with her husband · **Segment:** children's clothing, about 480 orders a month · **Interview date:** 9 December 2026

**Context:** Sells children's clothing from her own store. About 55 returns a month, all by email. She and her husband process returns on two evenings a week.

## 1. What they actually did

1. **Replies to return emails between other jobs.** She sends the address and a note to put the order number in the parcel.
2. **Collects parcels in a "returns bin".** Each parcel gets a sticky note with the order number when the courier drops it.
3. **Processes the bin on Tuesday and Thursday evenings.** She checks for stains and wear, re-tags and refolds; her husband puts items back on the shelves. About six hours a week between them.
4. **Refunds when the tracking shows the parcel scanned.** She does this before the parcel reaches her.
5. **Refunded €85 for a jacket that was not hers.** In November a parcel refunded on the scan held a worn jacket from another brand.

## 2. Exact quotes describing what they did

**Replies to return emails between other jobs**
- *"That part's nothing. I answer them while the kettle boils."*

**Collects parcels in a "returns bin"**
- *"Everything goes in the returns bin with a sticky note, or we'd never know whose it was."*

**Processes the bin on Tuesday and Thursday evenings**
- *"Tuesday and Thursday, after the kids are in bed, three hours each. I check and fold, he shelves."*

**Refunds when the tracking shows the parcel scanned**
- *"I refund on the scan. Parents get cross if the money takes a week."*

**Refunded €85 for a jacket that was not hers**
- *"I opened it and it was somebody else's jacket. Worn. Not even our brand. I'd already sent the eighty five."*

## 3. Pains

1. **Two evenings a week go to the returns bin.** Six hours between two people, all of it checking, re-tagging and shelving.
2. **Refunding on the scan cost her €85.** She still refunds on the scan because slow refunds bring complaints.
3. **Stained items can't be resold.** She finds out only when she unfolds them.

## 4. Exact quotes describing pains

**Two evenings a week go to the returns bin**
- *"Six hours a week, the two of us, and it's all folding and looking for stains."*

**Refunding on the scan cost her €85**
- *"Eighty five euros for a jacket I never sold. And I still refund on the scan, because what else can I do."*

**Stained items can't be resold**
- *"You unfold it and there's ketchup. That one's mine now."*

## 5. Goals

1. **Get the two evenings back.**
2. **Refund quickly without being cheated.**

## 6. Exact quotes describing goals

**Get the two evenings back**
- *"I'd like one evening a week where the bin isn't staring at me."*

**Refund quickly without being cheated**
- *"Fast for the honest ones, slow for the jacket people. I don't know how you'd tell them apart."*

## 7. Barriers

1. **Don't know: she had not heard that her store platform has a returns page.** She learned of it during the interview.

## 8. Exact quotes describing barriers

**Don't know: she had not heard that her store platform has a returns page**
- *"It has a returns page? Since when? Nobody told me that."*

## 9. Surprises

1. **The request step costs her nothing she notices.** This contradicts assumption 1.
2. **She keeps refunding on the scan after losing money to it**, because speed matters more to her customers.

## 10. Answers to the research questions

1. **Where does the time go?** Checking, re-tagging and shelving after the parcel is back. Six hours a week. The request is "nothing".
2. **What have they tried or paid for?** Nothing. *"I'd pay thirty a month tomorrow for something that made the bin go away"* **(said, not done)**.
3. **Why not a self-serve returns page?** Don't know: she was not aware her platform offers one.
4. **What goes wrong, and what does it cost?** One refund on the scan for a parcel with the wrong item, €85. Stained items written off.

**Follow-ups to confirm**
- How many stained or worn items does she write off in a month?
MD

cat > research/analyses/odile.md <<'MD'
# Odile: interview analysis

**Participant:** Odile · **Role:** owner, two employees · **Segment:** skincare, about 1,400 orders a month, 35% shipped abroad · **Interview date:** 10 December 2026

**Context:** Sells skincare from her own store. About 30 returns a month, roughly 10 of them from abroad. Requests arrive by email. Her time goes almost entirely to the returns from abroad.

## 1. What they actually did

1. **Handles domestic returns in minutes.** A short email, and nothing to inspect: sealed products go back on the shelf, opened ones are thrown away.
2. **Fills in customs papers for every return from abroad.** She built a spreadsheet with the customs code of every product and a pre-filled customs form, and sends the customer the form with the label.
3. **Emails back and forth about duty.** Customers who paid duty on delivery ask her to return it.
4. **Pays a broker when a parcel is held.** €45 each time. In October a parcel from Norway was held for three weeks.
5. **Spends about five hours a week on returns**, four of them on the ten from abroad.

## 2. Exact quotes describing what they did

**Handles domestic returns in minutes**
- *"We don't take opened product back, so there's nothing to inspect. Sealed goes on the shelf, opened goes in the bin."*
- *"For a domestic one the email's quick. The international ones are a week of emails about who pays the duty."*

**Fills in customs papers for every return from abroad**
- *"I have a spreadsheet with the customs code for every product, because the form wants it every single time."*
- *"I made my own pre-filled form. The customer prints it, signs it, sticks it on the box."*

**Emails back and forth about duty**
- *"The customer paid duty going out and wants it back, and I have to explain I'm not the tax office."*

**Pays a broker when a parcel is held**
- *"I pay a broker forty five euros every time one gets stuck."*
- *"A parcel from Norway sat in customs for three weeks in October because the form said gift instead of returned goods."*

**Spends about five hours a week on returns**
- *"Five hours a week, and four of them are customs."*

## 3. Pains

1. **Customs paperwork on returns from abroad.** Every return needs a declaration with the right code and the right reason, and a wrong word holds the parcel.
2. **Duty disputes with customers.** Long email threads about money she never received.
3. **Broker fees for held parcels.** €45 a time.
4. **Ten returns take more time than the other twenty.**

## 4. Exact quotes describing pains

**Customs paperwork on returns from abroad**
- *"Customs is the whole job. The return itself is nothing, it's the paper that goes with it."*
- *"One wrong word on the form and it sits in a warehouse for three weeks."*
- *"I've become a customs clerk who also sells face cream."*

**Duty disputes with customers**
- *"She paid eleven euros duty and we exchanged nine emails about it."*
- *"They think I kept the duty. I never saw the duty."*

**Broker fees for held parcels**
- *"Forty five euros to release a parcel with a thirty euro serum in it."*

**Ten returns take more time than the other twenty**
- *"Ten international returns a month and they take more of my week than the other twenty put together."*

## 5. Goals

1. **Returns from abroad that clear customs without her.**
2. **Stop arguing with customers about duty.**

## 6. Exact quotes describing goals

**Returns from abroad that clear customs without her**
- *"I want the box to come back across the border without me holding its hand."*

**Stop arguing with customers about duty**
- *"I want one sentence on the website that ends the duty emails."*

## 7. Barriers

1. **Can't: her platform's returns page does not make labels with customs forms for returns from abroad.** She switched it on in the spring and switched it off within a week.

## 8. Exact quotes describing barriers

**Can't: her platform's returns page does not make labels with customs forms for returns from abroad**
- *"I turned the returns page on in the spring. It printed a label with no customs form for a customer in Switzerland. I turned it off the same week."*

## 9. Surprises

1. **Nothing to inspect.** After-return work, which fills other shops' time, barely exists for her because opened skincare is thrown away.
2. **Her problem is customs, which the plan does not mention.**

## 10. Answers to the research questions

1. **Where does the time go?** Customs forms, duty emails and held parcels for returns from abroad: four of her five hours a week. For those returns the back-and-forth before the parcel ships is long. Domestic requests are quick.
2. **What have they tried or paid for?** No returns tool. She pays a broker €45 per held parcel. *"People like me would pay a lot to have customs handled"* **(said, not done)**.
3. **Why not a self-serve returns page?** Can't: it produced a label without a customs form.
4. **What goes wrong, and what does it cost?** Parcels held at customs (three weeks in one case), €45 broker fee each time.

**Follow-ups to confirm**
- How many parcels were held in the last six months? She gave one example.
MD

cat > research/analyses/bram.md <<'MD'
# Bram: interview analysis

**Participant:** Bram · **Role:** owner, one employee · **Segment:** resale sneakers, about 650 orders a month · **Interview date:** 11 December 2026

**Context:** Resells sneakers from his own store. About 70 returns a month. Requests go through the returns page of his store platform, which he has used since 2024. His time goes to checking what comes back.

## 1. What they actually did

1. **Lets the platform's returns page take every request.** The shopper fills in the page, the label is produced, and Bram sees no email.
2. **Checks every returned pair for authenticity.** He compares it with the photos he took before shipping, checks stitching and labels under a UV light, then cleans and relists it. About eight hours a week.
3. **Lost €310 to an automatic refund.** In August the returns page refunded when the carrier scanned the parcel. The box held a fake pair.
4. **Changed the setting in September.** Refunds now wait for his manual approval, and he films himself opening every box.

## 2. Exact quotes describing what they did

**Lets the platform's returns page take every request**
- *"The page takes the request, prints the label, I never see an email. That bit has been solved for two years."*

**Checks every returned pair for authenticity**
- *"Every pair goes under the UV light next to my own photos from before it shipped."*

**Lost €310 to an automatic refund**
- *"It refunded three hundred and ten euros on the carrier scan and what came back was a fake pair in my box."*

**Changed the setting in September**
- *"Since September nothing gets refunded until I've opened the box on camera."*

## 3. Pains

1. **Eight hours a week checking returned pairs.** All of it after the parcel has arrived.
2. **Refund before inspection cost him €310.**
3. **Relisting.** Each returned pair is cleaned, photographed again and listed again.

## 4. Exact quotes describing pains

**Eight hours a week checking returned pairs**
- *"Eight hours a week, easy, and all of it is after the box lands."*

**Refund before inspection cost him €310**
- *"Three hundred and ten euros to learn where the refund setting is."*

**Relisting**
- *"Clean it, shoot it, list it. Seventy times a month."*

## 5. Goals

1. **Never refund a pair he has not seen.**
2. **Spend less time per returned pair.**

## 6. Exact quotes describing goals

**Never refund a pair he has not seen**
- *"Money moves when I say the pair is right, not when a van driver scans a label."*

**Spend less time per returned pair**
- *"If I could check a pair in three minutes instead of seven, that's my week back."*

## 7. Barriers

1. **None: he already does the target behaviour.** Every request goes through a self-serve returns page.

## 8. Exact quotes describing barriers

**None: he already does the target behaviour**
- *"Why would I want emails? The page does it."*

## 9. Surprises

1. **He has had a self-serve request page for two years and still spends eight hours a week on returns.** This contradicts assumption 1.

## 10. Answers to the research questions

1. **Where does the time go?** Authenticity checks, cleaning and relisting after the parcel is back. Eight hours a week. Requests take none of his time.
2. **What have they tried or paid for?** The free returns page of his store platform. He has not paid for a returns tool.
3. **Why not a self-serve returns page?** He uses one.
4. **What goes wrong, and what does it cost?** One automatic refund for a parcel that held a fake pair, €310.

**Follow-ups to confirm**
- How many returned pairs fail the authenticity check in a month?
MD
