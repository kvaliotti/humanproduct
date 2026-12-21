#!/usr/bin/env bash
# Workspace for the Kilnside waitlist study: one research plan and nine recorder
# transcripts. Six are full interviews of 4,500 to 5,500 words (one in German),
# two were cut off after about two minutes, one is not with a studio owner.
set -euo pipefail
mkdir -p research/transcripts

# Each transcript below is written as raw turns: "I: " is the interviewer and
# "P: " the participant. stamp() turns that into the recorder's export, with the
# speaker's name and a clock time on every turn. The clock runs at 0.45 seconds
# a word plus 1.5 seconds a turn, so the times follow from the text.
stamp() { # stamp <file> <studio> <date and start time> <interviewer> <participant> <language>
  awk -v studio="$2" -v started="$3" -v I="$4" -v P="$5" -v lang="$6" '
    function clock(s) { return sprintf("%02d:%02d", int(s / 60), s % 60) }
    {
      n++
      who[n] = ($1 == "I:") ? I : P
      said[n] = substr($0, 4)
      at[n] = int(t)
      t += (NF - 1) * 0.45 + 1.5
    }
    END {
      d = int(t)
      printf "Kilnside / %s\n", studio
      printf "%s · %d min %02d s · 2 speakers · language: %s\n", started, int(d / 60), d % 60, lang
      printf "Transcribed automatically. Not checked.\n\n"
      for (i = 1; i <= n; i++) printf "%s  %s\n%s\n\n", who[i], clock(at[i]), said[i]
    }
  ' > "research/transcripts/$1"
}

cat > research/plan-waitlists.md <<'MD'
# Research plan: class waitlists

Kilnside · Tamsin Okoro · 30 October 2026

## Why now

"Waitlist" is the most common request in the support inbox this year (41 tickets since January). Before it goes on the Q1 roadmap we want to see what studios do today when a class is full, and whether the thing we have in mind fits that.

What we have in mind: a customer who lands on a full class can join its waitlist. When a seat frees up, the first person on the list gets an email and has 12 hours to pay. If they don't, it goes to the next person. The studio does nothing.

## Decision

At the roadmap review on 8 January we decide whether waitlists go into Q1 as described, go in with changes, or wait behind the reporting work.

## What we believe

1. When a class is full the studio loses that customer: they book somewhere else or give up.
2. Studios keep their own lists (paper, messages) and filling a freed seat from them costs them real time.
3. Studios want a freed seat filled without having to do anything.
4. Every studio whose classes fill would switch a waitlist on.

## Research questions

1. What happens today when a class fills up, step by step? Who does what, with which tools?
2. What happens when someone cancels from a full class? Is the seat filled, how, and how long does it take?
3. How often does either happen, and what does it cost in money or time?
4. Is there anything in how studios sell classes that an automatic waitlist would get in the way of?

## Who we talk to

Owners or managers who set up and sell the classes at a studio that has been on Kilnside for six months or more and had at least one class at capacity in the last twelve months (from booking data). Eight to ten interviews, 40 minutes, video call, recorded. Tamsin runs them; Jonas takes the German-speaking studios. A £40 voucher each.

## Interview guide

Open with why we are talking (how classes run day to day) and consent to record. Do not describe the feature. If they ask what this is for: "how classes run day to day".

1. Tell me about the studio and a normal week of classes.
2. How do people book? Tell me about the last booking you saw happen.
3. Tell me about the last time a class was full and someone still wanted in. What did you do? What happened to them?
4. Tell me about the last time someone cancelled from a full class. What happened to the seat?
5. How often did each of those happen last term?
6. What have you tried for this? What did it cost you?
7. What works and what annoys you in Kilnside today?

Close: who else should we talk to; can we follow up.

## Sessions

| Date | Studio | Contact | Interviewer |
|---|---|---|---|
| Mon 9 Nov | Fernhill Dairy Clay, Ludlow | Maeve Corrigan | Tamsin |
| Tue 10 Nov | Blue Slip Works, Sheffield | Ruth Halloran | Tamsin |
| Wed 11 Nov | Slipcast Social, Manchester | Oswin Pryce | Tamsin |
| Thu 12 Nov | Kiln & Kettle, Margate | Gideon Marsh | Tamsin |
| Fri 13 Nov | Arch Nine Ceramics, Bristol | Hester Vane | Tamsin |
| Mon 16 Nov | Werkstatt Tonfeld, Leipzig | Annegret Baumgartl | Jonas |
| Tue 17 Nov | Greenware Collective, Norwich | Lou Farrant | Tamsin |
| Wed 18 Nov | Wedge & Wire, Leeds | Callista Mwangi | Tamsin |
| Thu 19 Nov | Saltmarsh Pottery, Maldon | Carys Penhale | Tamsin |

Transcripts go in `research/transcripts/`, one file per session, straight from the recorder.
MD

stamp 2026-11-09_fernhill-dairy-clay.txt "Fernhill Dairy Clay" "Mon 9 Nov 2026, 10:02" "Tamsin Okoro" "Maeve Corrigan" en <<'RAW'
I: Hi Maeve, can you hear me okay?
P: I can, I can hear you lovely. Can you see me? I've got you propped up on the glaze shelf, so if I go sideways that's why.
I: No, you're good. Is that, there's a very large bag behind you.
P: That's grog. Don't ask. It was meant to be twelve and a half kilos and the man brought twenty-five and I've nowhere to put it, so it lives there now.
I: Fair enough. So, um, thanks for doing this. I know Mondays are, well, I don't actually know what your Mondays are like.
P: Mondays are my quiet day. I unpack the kiln on a Monday and I do my emails and I walk the dog. So you've picked well.
I: Good. Before we start, is it okay if I record? It's just so I'm not scribbling, it only goes to the product team.
P: Oh yes, record away. I don't mind. I'll try not to say anything daft.
I: You're fine. Okay, that's recording.
P: Right you are.
I: So, um, just so you know what this is, we're looking at how studios handle it when a class fills up. Waitlists, basically, whether that's something we should build. So I'll mostly be asking about —
P: Oh, that would be great.
I: Yeah?
P: Honestly, that would be great. A waitlist. I'd use that all the time. People are always asking me, is there space, is there space, and I never know what to tell them, you know, so if there was just a button. Yes. Do that one.
I: Okay. Well, I, um, I don't want to lead you too much, so let me back up a bit and —
P: No, no, I'm just saying, you've got my vote. [laughs] We're always busy. It's been a mad year.
I: Good to hear. So, um, what I'd like to do, if it's okay, is sort of park what we might or might not build, and just hear how things actually run for you day to day, the real stuff. So tell me about the studio first. How long have you been going?
P: Three years in the spring. Well. Three years since I opened the doors, I was messing about in there a good year before that getting it ready. I was a teacher, did they tell you that? Primary. Thirty-one years, the last nineteen at the same school out towards Craven Arms, reception and year one mostly. And I'd always done clay with the children, you know, pinch pots, the little hedgehogs where you push it through a garlic press for the spines, and I'd gone to an evening class myself in Shrewsbury for years and years. And then I took early retirement and my husband said, well, you can't just sit there. So. And the dairy came up because of Mr Preece, he's the farmer, his daughter was in my class, oh, a long time ago, she's got her own two now. And he'd stopped milking and the parlour was just sat empty. So it's all tiled, up to about shoulder height, and there's a drain down the middle of the floor, which for clay is perfect. I just hose down at the end of the day.
I: That does sound ideal.
P: It is ideal. In the summer. [laughs]
I: Ah.
P: In the winter it's a dairy. It's built to be cold, isn't it, that's the whole point of it. It faces north and the walls sweat. I mean actually sweat, you can write your name on them. And the trouble with that is nothing dries. I had the Tuesday group's pots, this is last January, sat on the shelf a full week and they were still, you could still put your thumb in them. And they want to trim them, they've come all excited to trim, and I'm saying, well, we'll do something else tonight, shall we. So I bought a dehumidifier. A big one, on wheels, it was three hundred and something pounds. And that runs all night and I empty two buckets out of it every morning. Two buckets. Out of the air.
I: Wow. And the landlord, that's Mr Preece, does he help with that at all?
P: He's lovely. He is lovely. He says there's a gutter gone on the back and that's where it's coming in and he'll get up and have a look. He's been saying that since last November. But he's a farmer, a gutter isn't a priority until there's a cow stood under it. And he only charges me, well, I won't say, but it's not a lot. So I don't like to nag.
I: Sure. So, I've got your page open here, but I'd rather hear it from you. What does a normal week look like? What do you actually run, and when?
P: So Tuesday evening is the wheel course. That's six weeks, seven till nine, and it's throwing, beginners mostly, people who've watched it on the telly and want a go. Thursday morning is hand-building and that's more of a drop-in, you pay as you come. It's meant to be ten till twelve and then they all stop for a cup of tea and somebody's brought a cake, so really it's ten till one. Then one Saturday a month there's a taster, two hours on the wheel, have a go, I fire whatever survives and they come back for it. And then in the school holidays I do the children's sessions. Oh, and the odd special. Mother's Day, Christmas, that sort of thing.
I: And how many can you take on each of those?
P: Six on the wheels, I've got six wheels. And the big table does eight for hand-building if everybody's friendly.
I: Where do you get six wheels from, out of interest? Did you buy them new?
P: Oh no. No, no. There was a college in Hereford shutting its ceramics room, which is a crying shame, and a friend from the evening class rang me and said Maeve, they're selling the lot on Friday, get down there. So I went with my husband and the horse trailer and I came back with six wheels, two hundred pounds each, and a wedging bench and about forty bats. And a glaze bucket full of something green that I still haven't dared open. Two of them hum. One only really has the one speed, which is fast, so I give that one to Dennis because he doesn't mind. But they all go round, and that's all a wheel has to do.
I: And the Tuesday one at the moment, how many are on that?
P: Oh, a nice group. A really nice group this time. There's a couple who come together, he's hopeless and she's a natural and he doesn't mind one bit, which is lovely to see. There's a young vet from the practice in town. And there's Dennis, who's seventy-eight and has decided he's going to make every one of his grandchildren a mug, and there's eleven grandchildren, so he'll be with me a while.
I: Okay. And what do you charge?
P: The course is a hundred and twenty for the six weeks, and that's clay and firing and everything. Thursdays are fourteen pounds a go. The taster's thirty-five. Children are twelve. I've not put anything up since I opened and everyone tells me I should. Orla tells me I should. Orla's my niece, she helps me Saturdays.
I: And before February, before you came onto Kilnside, how were you keeping track of who was coming to what? I'm just trying to picture what changed.
P: My phone. Texts. And the calendar on the kitchen wall, with initials on. And my husband said to me one morning, who's JB, Thursday, and I looked at it and I didn't know. I had no idea who JB was. It was Orla who found you, she said Auntie Maeve, you can't run a business off a calendar with a cow on it.
I: So talk me through how people book now. And, um, not how it's supposed to work, I mean take the last booking you can actually remember, whoever it was, and tell me what happened, start to finish.
P: The last one would be Saturday just gone. A lady rang. They do ring, round here, people like to ring. She'd seen the taster on Kiln side, on my page, and she wanted to know was it all right for her husband, who's had a hip done. And I said yes, he can sit, it's all sat down. And she said, can you just put us down then. And I said, well, you can do it on the page, there's a button. And she said, oh, can't you do it. So I did it. I had her on speaker and I went on the laptop and put the pair of them in myself, and she'll pay me when they come.
I: So you made the booking for her.
P: I do that a lot. I'd say half of them I put in myself. And the Thursday lot don't book at all, they just turn up, and I go in afterwards and tick them off so the numbers are right. Is that awful?
I: No, no. That's, um, that's really useful to know. And when they pay you on the day, how does that work?
P: I've got the little card reader. Or cash, there's a biscuit tin. And then I go into the computer and mark it as paid, when I remember. My husband does the books and he says the tin and the computer have never once agreed.
I: Has anyone booked and then just not turned up?
P: July. A couple for the taster. They weren't paid, they were paying on the day, and they didn't come, and I sat there with two lumps of clay wedged ready. I rang them on the Monday, not cross, just were they all right. And they'd got it down as the wrong Saturday. Mortified, they were. They came in August and brought me a plant.
I: Okay. And what about when somebody tells you they can't make it? What happened the last time someone cancelled on you?
P: That was the vet. Last Tuesday. She got called out, it was a horse with colic, and she texted me at half past six. And I just said don't you worry, come ten minutes early next week and I'll catch you up on handles.
I: Do you have a policy for that? For the money side of it?
P: I've got one written down. It's on the page. Forty-eight hours, I think it says. Or is it seventy-two. I copied it off another studio, if I'm honest. But I wouldn't, I've never enforced it. If someone's poorly they're poorly. Thursdays they've not paid till they walk in anyway. The course, they've paid the six weeks up front, and if they miss a week I don't give money back, but I say come to a Thursday instead and make it up. That seems fair to me.
I: That seems fair. And do they? Come on the Thursday?
P: Dennis does. Dennis comes to everything. He'd come on a Sunday if I let him. Oh, sorry, hang on, that's the door. Biscuit, no. Biscuit! One second, Tamsin. [inaudible] no, just leave them on the side, thank you. Thank you. Sorry about that. That was Mr Priest with the eggs, he brings me eggs on a Monday.
I: No problem at all. Is Biscuit the dog?
P: Biscuit's the dog. She's a spaniel. She was meant to be the studio dog and she's banned from the studio because she ate a sponge. Where were we?
I: I was going to ask, um, if you think back over this year, what's been the most stressful thing with the studio? Something that actually cost you sleep.
P: Oh, the plates. Without a doubt the plates. So this was a private booking, a couple from Bromfield, the Hattons, it was their ruby wedding, forty years, and the daughter had bought them a session with me as a present. Just the two of them. And they made a set of dinner plates, six, and they painted them, their names, the date, he did a little tractor on his because he'd proposed on a tractor, apparently. Beautiful. And the bisk firing was fine, they all came out. And then the glaze firing, I was rushing. I'll be honest with you. I had the children's things to get through as well and I packed that kiln tighter than I should, and I put the plates on the bottom shelf, flat, which you shouldn't, and I opened it too soon because I wanted to see. And four of the six had gone. Cracked right across. You could hear them, actually, when I lifted the lid, that little ping.
I: Oh no.
P: And the party was the Saturday and this was the Thursday. I sat on the floor of the dairy and I cried. I'm not ashamed. And then I got in the car and drove to Bromfield and knocked on the door with the two good ones in a box and told them to their faces.
I: How did they take it?
P: She laughed. She said forty years, Maeve, we've broken more plates than that. They came back in the August and did them again and I wouldn't take a penny. And I fire plates on their own now, on the top shelf, with the lid shut till the next morning no matter what. I've put a note on the kiln. Do not open, Maeve.
I: And did that change anything for you, I mean, with private bookings now, do you take a deposit, or warn people there's a risk, or is it just the note on the kiln?
P: I tell everybody now. First thing, before they've got an apron on. Clay's clay, it does what it likes, I can't promise you a pot. And Orla put a line in the description on the page. But a deposit, no. I wouldn't know how to ask.
I: Right. And on the Kilnside side of things, is there anything that's tripped you up recently?
P: The vouchers. Can I moan about the vouchers?
I: Please.
P: So I sell gift vouchers. They go well, Mother's Day, Father's Day, birthdays, people round here would rather give a thing to do than a thing to dust. And they buy them on the page, that's all fine, the person gets the email with the code. Lovely. But then I can't see them. I can't see who's got one and not used it. There was a page, I know there's a page, because Aula found it once on her phone, a list with them all on, used and not used. And neither of us has ever found it again. So someone turns up and says I've a voucher, and I say lovely, and I've just got to take their word.
I: Has that gone wrong?
P: Not gone wrong. I had a gentleman in the summer who said he'd a voucher from his daughter and couldn't find the email, and I let him do the taster, and I still don't know to this day if there was one. He seemed honest. He bought a butter dish.
I: Can I ask, do you know roughly how many vouchers are out there at the moment that haven't been used? Even a guess is fine.
P: No. That's the thing. It could be five, it could be thirty. And my husband wants to know as well, because he says it's money I owe people, in a way, isn't it.
I: Okay. So that report does exist, it's under, um, it's under Sales, and then there's a tab along the top that says gift cards. I can send you the link after this.
P: Oh, would you? That would be lovely. Under Sales. I'd never have looked under Sales, I was looking under Customers.
I: A lot of people do. I'll write that down, actually. You mentioned children's sessions. How do those run?
P: So half term just gone I did two mornings, the Tuesday and the Thursday, ten till half eleven. Little ones, five and up, with a grown-up. We did owls. It's always owls or hedgehogs. And they're on the page like everything else, the mums book those themselves mostly, mums are good at the [crosstalk] sorry, go on.
I: No, I was going to say, is that different from the school visits? Someone said you do schools.
P: Oh, that's separate. That's not through you at all, I just send the school an invoice. I've only done the one properly. That was June, my old school, Mrs Devlin's class, year four. Thirty of them. Thirty! And they wanted to bring the whole lot in at once and I said, Sian, I've a table for eight. So we did two sittings, fifteen and fifteen, and I borrowed the trestles from the village hall, and the half that weren't with me were out in the yard with the teaching assistant drawing the cows. Mr Preece brought the calves round specially. They made tiles, Tudor roses, because they were doing the Tudors. Six pounds a head I charged, which my husband says didn't cover the clay, never mind the firing.
I: And how was it?
P: It was the best day I've had in there. I'd do one a week if the schools had the money for the coach. It's the coach that kills it, it's three hundred pounds for a coach now. One little lad posted a whole ball of clay down the drain and we didn't find out till it backed up on the Thursday. [laughs] But no. Lovely.
I: How do people find out about you, generally? Like the couple on the Tuesday, or the vet, do you know how they actually came to you?
P: The vet, I had the dog in for her ears and I told her about it on the table. The couple I think was Facebook. So word of mouth, mostly. The village Facebook group. I'm in the parish magazine every month, that's eight pounds. There's a sign at the lane end but it blows over, Mr Preece keeps propping it against the milk stand. And Orla does the Instagram, I don't touch it. Oh, and I did the food festival this year.
I: The Ludlow one?
P: The Ludlow one, in September. Not in the castle, you can't get a pitch in the castle for love nor money, I was on the fringe bit down by the [inaudible]. I took mugs and butter dishes and those little salt pigs, and I took a wheel. On the trailer. And it rained the Saturday, sideways, and the gazebo's the one from the school fete so it's seen better days, and I thought nobody'll stop. But I sat and threw all weekend and people stood and watched, the children especially, they'll watch a wheel for an hour. One little girl wouldn't leave till I'd finished the jug. And Orla went round with flyers with the square code on, the one you point your phone at.
I: And did that bring people in?
P: Oh, I think so. I'm sure it did. Two on the October taster said they'd seen me there. And I sold every butter dish, I could have sold them twice over. It's been non-stop since, really. I never sit down.
I: When you say non-stop, what's taking the time?
P: Everything. Making for the Christmas fairs, there's three of those. Reclaiming. Glazing other people's pots, because the taster people don't glaze their own, I do it for them. The emails. The ringing. I'm in there seven days and I'm supposed to be retired. My husband says I worked less when I worked.
I: And Orla helps on the Saturdays, you said. What does she do?
P: Everything I can't. She wedges the clay for the tasters, she's stronger than me. She takes the photos. She sorted the page out when we first went onto, onto you, in February, she put all the classes in, I just told her the times and she did it in an afternoon with her feet up on my wedging bench. She's seventeen. She's doing her A-levels next summer, art and biology and, what's the other one, psychology. She's predicted an A in the art. And she wants to go and do ceramics at Cardiff, and my sister wants her to do something with a job at the end of it, so I'm in the middle of that. I keep my mouth shut. Mostly.
I: Wise.
P: But come September she'll be gone either way, and then I don't know who does the Instagram. Or the page. I'll be ringing you.
I: You can ring us. That's what support's for.
P: I will. You'll be sick of me.
I: Can I take you back to something. Think of the last time one of your classes was actually full. Every seat gone. When was that?
P: Full full? Um. [pause] That'd be the Mother's Day one. The hand-building, the Saturday before Mother's Day, so March. That was eight out of eight. I remember because I had to bring the stool in from the kitchen.
I: And once it showed as full, did anybody get in touch wanting a place?
P: Not that I know of. No. Nobody emailed. I think it filled on the Thursday and that was sort of that.
I: Okay. And since March?
P: Since then, well, the Tuesday course is four at the moment. Out of six. Thursday mornings it's three or four, it's the same faces really, Jean and that lot. The tasters do a bit better, we had five in October.
I: So has there been a time, any class, where somebody wanted to come and you had to tell them no, sorry, it's full?
P: Hmm. [pause] Do you know, I don't think I've ever actually had to say no to anybody. Touch wood. If someone rings up I just say come along, we'll find you a wheel. There's always a wheel.
I: Right.
P: But it'll happen. Christmas is coming. And then I'd want the waitlist, definitely. Put me down for that.
I: Okay. That's really helpful, thank you. Um. Can I go back to the Thursdays for a second. You said they don't book, they just turn up and you tick them off afterwards. When do you actually do that, and how do you know who was there?
P: Thursday night, with a glass of wine. I know who was there because it's the same ones. It's Jean and Margaret, and Dennis if he's come, and Jean's sister when she's over from Tenbury. If there's a new face I get them to write their name on the bag with whatever they've made in it, so I've got it off the bag. And then I go on and add them and mark the fourteen pounds. Orla says I should make them book. But Jean hasn't got the internet on her phone, she's got a phone that's a phone.
I: Sure. So, looking ahead a bit, and I don't mean what you'd like from us, I mean what's actually in the diary, what have you got on between now and Christmas?
P: There's a decorations workshop, Saturday the fifth of December. Hand-building, stars and trees and little robins to hang up, and I do mulled apple juice because half of them are driving. That's on the page now. I think there's three booked, and Jean's lot all say they're coming but of course they've not actually done it, they'll tell me on Thursday and I'll put them in.
I: And those will all need firing before Christmas, presumably.
P: They will, and that's the bit that worries me, not the day. Because I fire when the kiln's full, which is the honest answer. It's not a big kiln but it's not worth putting on for six mugs, the electric's frightening now. So I wait till I've got a load. And the taster people especially, they can wait three weeks, a month, for their pot, and they do ring. Has my bowl come out yet. And I say it's in the queue, my love. But you can't say that about a Christmas robin on the twentieth of December, can you. So that week I'll just have to put it on half empty and wince. Nobody wants their robin in January, do they.
I: Mm. Is there anything about the day to day with the software that I've not asked, that you'd want us to know?
P: The reminder. The email that goes out the day before. Which is a lovely idea, I'm not knocking it. But it's got the address on, and the address takes them to the farmhouse. The sat nav does. So poor Mrs Preece gets people at her kitchen door holding an apron, asking where the pottery is. She had three in one morning in the summer. I'd like to put a line in. Go past the house, second gate on the left, don't mind the dog.
I: You can edit that, actually. There's a note field on each class, it's a bit hidden, it's under the class settings, and whatever you put in there goes into the reminder email. So you could put exactly that.
P: Is there? Oh, that's lovely. You see, I don't know the half of what it does. Orla knows.
I: I'll put that in the same email as the voucher thing. Um, anything you're planning to change in the new year?
P: I'd like to do a second evening. A Wednesday maybe, hand-building, for people who work. People have said. And my friend Pat says do a Sunday. But then when do I fire, and when do I see my husband. I don't know. I say it every year and then it's March.
I: And if you did the Wednesday, sorry, I'm just thinking it through, who'd teach it? Would that be you again?
P: It'd be me. There's only me. Orla could do the children's ones, she's good with them, but she's not insured to be in there on her own. I asked.
I: Okay. I'm conscious of time, I said forty minutes and we're nearly there. Two last things. Is there anyone else you think I should talk to? Other studios?
P: There's a girl in Church Stretton, Bryony, does much the same as me, I don't know what she uses for her bookings. And Pat, in Leominster, but Pat's not on a computer at all, she does the whole thing on the phone and in her head.
I: That's great, thank you. And is it okay if I come back to you if I've got follow-up questions? It might be an email, it might be a quick call.
P: Of course. Ring me. I like a ring. Not a Tuesday after six.
I: Got it. Well, thank you, Maeve, this has been really, I've got loads.
P: Have you? I feel like I've just rattled on about plates.
I: The plates were great. I'll send those two things over this afternoon. I'm going to stop the recording now.
P: Lovely. Bye, Tamsin. Bye bye.
RAW

stamp 2026-11-10_blue-slip-works.txt "Blue Slip Works" "Tue 10 Nov 2026, 14:31" "Tamsin Okoro" "Ruth Halloran" en <<'RAW'
I: Okay, I think that's us. Can you hear me all right?
P: I can hear you. I'm in the back office with the door shut, so if it sounds like I'm sat in a biscuit tin, that's because I am.
I: No, you're fine, you're clear. Um, so before anything else, are you okay if I record this? It's only so I don't have to scribble while you're talking. It stays inside the team, nobody outside Kilnside hears it.
P: Yes, go on. Record away.
I: Lovely. It should say recording at the top of yours, there's a little red dot. Yeah. So thanks for doing this, Ruth. I know you said Tuesdays are, um, is Tuesday a bad day for you?
P: Tuesday's glaze day. So you've got me for about forty minutes and then I need to be back out there with a jug. Callum's loading the kiln, so he's happy, he likes the quiet.
I: Okay. I'll watch the clock. So, I'm Tamsin, I'm a product manager at Kilnside, and what I'm doing these two weeks is talking to studio owners about how they actually run their classes day to day. There aren't any right answers and I'm not testing you on the software. Mostly I want stories. The last time such and such happened, what did you do. That sort of thing.
P: Fine. I can do stories.
I: Great. So start me off. Tell me about the studio, for somebody who's never been.
P: So it's Blue Slip Works. We're in an old cutlery works, which in Sheffield narrows it down to about four hundred buildings. Ground floor, one long room, brick, big metal windows down the street side. Ten wheels under the windows, because that's where the light is. Hand-building benches down the middle, glaze area at the back by the sinks, and then the kiln room, which is the old plating shop, so it's got a drain in the floor and an extractor already, which saved me a fortune. I took lease five years ago this March. Before that I was a ward manager, twenty-two years in the NHS, and I did pottery on a Thursday night to stop myself throttling people. And then, um, they merged two wards and offered redundancy and I thought, right, it's now or it's never. So. Here we are.
I: Ward manager to pottery studio. That's quite a jump.
P: It isn't, really. It's the same job. It's rotas, stock, and people who haven't washed their hands. [laughs]
I: Okay. And who's we? Is it just you in there?
P: Me and Callum. Callum's the technician, he's part time, three days. He does the kilns, the reclaim, mixes the glazes, and he covers the counter if I'm teaching or I'm away. And then I've got two teachers who come in for their evening and go home again, Bev and Tomasz. They don't touch the admin. I don't let them, to be honest.
I: And what do you run, timetable-wise? Just, um, talk me through a normal week.
P: Six-week courses, four evenings. Monday is hand-building. Tuesday and Wednesday are throwing, so wheels. Thursday is throwing again but it's the improvers, people who've done a beginners with us already. Ten on each, because ten wheels, and I keep hand-building at ten as well so the numbers are the same in my head. A hundred and eighty pounds for the six weeks, clay and firing included, up to a limit. Two blocks a term with half term in the middle. Then weekends we do one-offs. A taster on a Saturday morning, two and a half hours, and now and again a Sunday thing, like a mug day or the Christmas decorations one. And then there's membership, which is open studio, people who've got a shelf and come in when they like.
I: How many members is that?
P: Twenty-six. I cap it at twenty-eight because that's how many shelves there are. Well, twenty-eight and a half, one of them's short because of a pipe.
I: Okay. And does all of that go through Kilnside, or only some of it?
P: Courses and one-offs, yes. Fourteen months now, we moved over in September last year. Membership's a standing order, because, well, that's another conversation. But anybody booking a course books it on the site. I don't take bookings over the counter. If somebody's stood in front of me with a card I'll turn the tablet round and they do it themselves. Otherwise I end up with two versions of the truth, and I had enough of that with bed boards.
I: Right. So, um, how far ahead do the courses go on sale?
P: Eight weeks before they start. I put the whole block up on the same morning, it's always a Monday, and the newsletter goes at ten. And the throwing ones go first. Hand-building takes longer, it gets there but it takes longer. Throwing's what people have seen on the telly.
I: And do they tend to fill, by the time they start?
P: The throwing ones, yes. Not the day they go up, I'm not going to tell you there's a queue round the block. But by the time they start, the three throwing nights are generally at ten. Hand-building this block's at eight.
I: Tell me about the last time one of the courses was full and someone wanted in.
P: Last week. Wednesday throwing, that's been full since about a fortnight before it started. A woman called in at the counter, she'd seen it on the site, said is there any chance. So she went on the bench list.
I: The bench list?
P: Sorry, that's what I call it. It's a Google Sheet. It's, um, like the subs' bench. I started it in January because we had a Wednesday course that sold out, and then two people dropped in the first week, and I knew, I knew I'd had four or five people asking, and I could not find them. One was an Instagram message, one was on the back of a receipt. So we ran four weeks with two empty wheels. That's, what, two hundred and forty quid just sat there. And I thought, never again.
I: So what's in the sheet?
P: Name, mobile, which class they're after, the date they asked, and then a tick box for short notice okay. Because some people can do tomorrow night and some people need a week to sort childcare. That's it. Five columns.
I: And how do people get onto it?
P: However they ask. Email, Instagram, at the counter. I type them in. Usually Sunday night I go through everything and catch up.
I: Okay. And then walk me through what happens when a seat opens up.
P: So somebody cancels. I get the email from Kilnside. I open the sheet on my phone, filter to that class, and I text the top three. All three at once, same message. Seat's come up on Wednesday, do you want it, first to say yes. And whoever comes back first gets it.
I: From your own phone.
P: From my own phone, yeah. Then I go into Kilnside and add them to the class by hand, as a, like a manual attendee, and send them the payment link. And if they've not paid by the next morning I go to the next one down.
I: How long does that take you, start to finish?
P: Twenty minutes? If they answer. It's not the time so much, it's that it's always when I'm in the middle of something. I'm glazing, my hands are covered, phone goes.
I: And does it work?
P: It does work. I counted for you actually, because I knew you'd ask. This term, so since September, fourteen seats have come back to me. Fourteen cancellations on full courses. Eleven of them I refilled off the bench list.
I: Eleven of fourteen.
P: Eleven of fourteen. I'm quite proud of that.
I: Okay. That's really helpful, and, um, I've got about six follow-ups on that which I'm going to park, because I want to make sure I understand the rest of the picture first and I know what I'm like, I'll spend the whole call on one thing. So can I go a bit wider. Cancellations in general. What are the rules, what do you tell people when they book?
P: It's on the booking page and it's on the confirmation, not that anybody reads either. Up to forty-eight hours before the first session you can cancel and you get it back, less five pounds. Inside forty-eight hours, or once it's started, there's no refund, but you can give your place to a friend if you tell me who. And then there's the bit that isn't written down, which is me using my judgement. I had a woman last spring whose mother went into the Northern General in week two. I'm not going to quote terms and conditions at somebody stood in a hospital car park. She got a credit for the weeks she missed. She used it in the autumn and brought her mother along to the open day, so I'd call that money well spent.
I: And where does the five pounds come from?
P: It's the card fees, near enough, there and back. I worked it out once to the penny and then rounded it, because nobody wants to be refunded a hundred and seventy-six pounds forty.
I: Fair. And, um, people who book and then just don't come? Is that a thing you see much of?
P: On courses, hardly ever. They've paid a hundred and eighty quid, they come. What you get is week four. Week four somebody's got a cold, somebody's got a parents' evening, and you're down to seven or eight on the night. That's not a cancellation, they're back the week after. I don't do catch-ups. I used to, and it turned into me keeping a diary of who was owed what. So no. You miss a week, you miss a week. The tasters are different. Saturday tasters you'll get one in ten that just doesn't turn up. It's a gift, usually. Somebody's bought it for them and they've forgotten, or they've fallen out. I had a hen do once where the bride didn't come. I never did find out why.
I: Right. And the register, do you take that in Kiln side or is that on paper?
P: On the tablet, in the app. The teachers tick them off as they come in. That bit I like, actually, I'll say that for you. I can look on a Friday and see who's missed two in a row and I send them a little message, are you all right. Because nine times out of ten it's somebody who's embarrassed they can't centre and they're thinking of jacking it in.
I: That's nice. And do you find they —
P: Sorry, hang on. What? [inaudible] Top shelf, the blue lids. No, blue. The ones with the tape on are the old batch. Sorry. That's Callum. He's after the cones.
I: No problem. Is everything okay out there?
P: It's fine. He knows where they are, he just likes me to confirm it. Go on.
I: Um, where was I. The kiln, actually. You said he's loading today. How often are you firing at the moment?
P: Twice a week, a bisk and a glaze, and coming up to Christmas it'll be three, because it all has to be wrapped and under a tree by the twentieth. It's a front loader, nine cubic foot, and it's the single most expensive thing in the building apart from the rent. And I'll tell you the worst day I've had in here, since you like stories. February. We had a glaze firing, full load, and it was nearly all members' work. One whole shelf was one woman's, Anthea, she'd been making a dinner set since October. And the, um, the thermocouple went. So the kiln thought it was cooler than it was and it just kept climbing. Callum came in on the Thursday morning and the cones were flat. Completely flat, puddles. Everything on the top two shelves had run, glaze onto the shelves, pots stuck down. Anthea's plates were welded on. We lost, I think, forty-odd pieces, and three kiln shelves, which are sixty pounds each, and then the thermocouple and the callout. So about four hundred pounds, and that's before you get to the fact that I had to ring eleven people and tell them their work was gone.
I: Oh no. How did those calls go?
P: Better than I deserved. Most people were lovely. Anthea cried, and then she said, well, I've got better at plates since October anyway. I gave everybody a month's membership off, which is, what, another seven hundred-odd. And now Callum changes the thermocouple every hundred firings whether it needs it or not, and there's a log on the kiln room door with a pen on a string. Which is, again, nursing. You don't wait for the drip stand to fall over.
I: You keep coming back to the ward. Do you miss it?
P: I miss the people. I miss being good at something without having to think. Twenty-two years, I could walk onto a bay at seven in the morning and tell you who was going to be trouble by teatime. Here I've been doing it five and the kiln can still surprise me. What I don't miss is the meetings. I once sat in a meeting about how many meetings we were having. That's not a joke, there were minutes.
I: I think I've been in that meeting.
P: Everybody has.
I: So the members. Tell me a bit more about how that side works, because I think that's the bit of your business I understand least. They've each got a shelf?
P: They've each got a shelf, it's sixty-five pounds a month, and that gets you in any time we're open and there isn't a class on the wheels. So daytimes mostly, and Fridays and Sundays. Firing's on top, by weight. And the shelves are the bane of my life. I mean it. You'd think it'd be the kiln or the money. It's the shelves. Because a shelf is only so big, it's sixty by forty, and you get people who make three small things a month and keep it like a show home, and you get people like, well, I won't say his name, but there's a gentleman who throws these enormous moon jars. And he's on his shelf, and the floor under his shelf, and he had two on top of the damp cupboard till I moved them. And then somebody else's bowl gets knocked, and I get a note. People leave me notes. Dear Ruth, I don't want to cause a fuss.
I: [laughs] What do you do about it?
P: I did a shelf audit. I'm serious. First of the month, Callum goes down the row with a clipboard, anything not on your shelf goes in the amnesty crate, and if it's still in the crate at the end of the month it goes in the reclaim. I've only actually reclaimed one thing. It was a very ugly owl. Nobody came forward.
I: Speaking of reclaim. You said Callum does that. What does it actually involve? I've heard people talk about it but I've never, um, I don't really know what happens to it.
P: So it's every bit of clay that doesn't become a pot. The slop off the wheels, the trimmings, the things that collapsed, the ugly owls. It all goes in buckets, it gets slaked down, so soaked till it's porridge, and then it goes out on plaster slabs to stiffen up, and then through the pugmill. Which is basically a big mincer. Ours is secondhand, I got it from a college that was closing its ceramics department, six hundred pounds, and it's the best six hundred pounds I've spent in here. Before the pugmill Callum was wedging reclaim by hand, and that's a day a week of a skilled person kneading mud. Now it's a morning. And it matters, because clay's gone up. A bag was nine pounds something when I opened and it's over thirteen now. A beginners course gets through about a bag a head, and half of that ends up in the slop bucket. So if I'm not reclaiming I'm throwing away sixty, seventy pounds a course. Times eight courses a term.
I: So it's real money. It's not a, um, it's not a tidying-up job, it's a line in the budget.
P: It's real money. It all is, that's the thing people don't see. They see a hundred and eighty pounds times ten and they think I'm on a yacht.
I: Yeah. I suppose from the outside you [crosstalk] sorry, go on.
P: No, I was only going to say, and then there's the things you can't cost. Like the parking.
I: The parking?
P: The street outside is permit holders till half six. Classes start at half six. So people arrive at twenty past, because they're keen, and they park, and there is a warden, I swear he's got my timetable printed out, who walks down at twenty-five past. I've had three students ticketed this term. One of them on her very first night. Thirty-five pounds to come and be bad at pottery. So now it's in the confirmation email in capitals, do not park on the street before half past six, use the car park behind the brewery, it's two pounds. And there's a sign in the window. And they still do it. I rang the council about moving it to six o'clock and I got a very polite email saying my comments had been noted.
I: Can you put that in the confirmation email, then? In the Kilnside one?
P: You can, there's a box for extra text. It took me a while to find. It's under the course, not under emails, which is where I'd looked.
I: Okay, that's good to know. While we're on emails. Is there anything about the messages the system sends for you that's caused you trouble?
P: The payment links. So when I need to charge somebody for something that isn't a booking, and firing over the limit is the usual one, somebody's made a planter the size of a bin and that's eleven pounds extra, I send a payment link. And they go to spam. Not all of them. It's Hotmail people and it's anybody on a work address. I'd say one in four, though I've not counted that one properly. And the person doesn't know they owe it, and I don't know they've not seen it, so it sits there saying unpaid, and three weeks later I'm the one having an awkward chat over the glaze buckets about eleven pounds. And eleven pounds isn't worth falling out over, but it's eleven pounds forty times a year.
I: And what do you do when that happens? When you find one that's been sat there unpaid.
P: I've started texting as well. I've sent you a link, check your junk. Which rather defeats the object of a link.
I: Yeah. I'll write that one down, because the spam thing has come up before but not with a number on it. Um, can I ask the general version of that question, and I ask everybody this, so don't feel you have to be polite about it, I'd honestly rather hear the bad bits. Fourteen months in. What's working for you and what isn't?
P: What's working. The register, I've said. The fact that students do the booking themselves and I'm not typing card numbers. The copy thing, where you can duplicate a whole block and just change the dates, that saves me an evening four times a year. What isn't. The reports. I want one number, which is how much did Wednesday throwing take this block after refunds, and I can't get it without exporting and adding up. And the roles.
I: Roles as in staff permissions? Who can see what, who can press what?
P: Yes. So there's owner, and there's staff. And staff can take a register and they can do a refund, and that's about it. Staff can't see the money, which is right, I don't want Bev seeing the money. But there's nothing in between. Callum ought to be in between. He's not a teacher who walks in at six and out at nine, he runs the place when I'm not here. Sorry, one second, that's the door. [pause] It's the clay. Calum! It's the clay, can you sign for it? Twenty bags, count them. Sorry.
I: That's fine. Do you need to go and deal with that?
P: No, he's got it. They always come on a Tuesday when the floor's wet. Where was I?
I: Callum being in between. Running the place when you're not there.
P: Yes. So when I'm away he's in charge. He's got the keys and he's got a list of things he's not to ring me about. It's a long list. The things he is to ring me about are fire, flood, and the kiln doing anything it's not done before.
I: [laughs] That's a good list.
P: Which reminds me, the thing I didn't say about the bench list. It's on my Google. My personal one. So Callum can't see it.
I: Callum's your technician.
P: Technician, and he covers the counter when I'm away. And I was in Wales the last week of October, we go every half term, and three people cancelled that week. Three. And he did the right thing, he refunded them, but he'd no idea who to ring. So those three just went. I came back and the sheet's sat there with sixty-odd names on it and three empty seats.
I: What did you do?
P: Swore. [laughs] And the other thing is the first to say yes. Twice now I've had two people come back inside a couple of minutes. And I've said yes to one and then I've had to ring the other and say I'm so sorry. One of them I gave a ten pound voucher because I felt that bad.
I: How many names are on it now?
P: Sixty-three. But some of those are from January. I don't know if half of them even still want to come.
I: Mm. Okay. Thank you for that. Um, I'm looking at the time, have I got you for another ten minutes or so?
P: About that. He'll shout if he needs me before then.
I: Okay. So, something a bit different. The weekend one-offs. How do you decide what to charge for those?
P: Badly, to begin with. When I opened, the Saturday taster was thirty pounds, because that's what a place across town charged and I didn't know any better. So ten people at thirty pounds for two and a half hours. And then you take off the teacher, and the clay, and the firing, because they all want their wobbly bowl fired and glazed, and that's two firings and Callum's time, and then they've got to come back and collect it. Or they don't come back and I've got a shelf of orphans. I sat down one Sunday and worked it out and I was making about four pounds a head. So it went to forty-two, and I braced for the emails, and there weren't any. Not one. And then this year I've split it. Forty-two if you want your pot fired and you'll collect it, thirty-six if you only want the morning and the pot goes in the reclaim. And about a third take the cheaper one. Which I didn't expect. I thought everybody wanted the pot.
I: That's interesting. And the Sunday ones, the, um, the mug day?
P: Mug day's sixty, it's four hours and you make two. The Christmas decorations one is twenty-five and it's the best earner in the building per square foot. It's hand-building, I can sit sixteen round the benches, there's no wheels involved, and it's a rolling pin and a cookie cutter and some ribbon. I run it three Sundays in November and people bring their mothers.
I: And does that go through the same booking page as the courses?
P: Same page. And vouchers. This time of year about half the tasters are bought as a present, so they come through as a voucher code and then the person books themselves in in February when they remember they've got it.
I: And the voucher side of it, does that work the way you'd want? I ask because a couple of people have told me vouchers are, um, a bit of a black box for them.
P: It works. The only thing is expiry. They run twelve months, and every January I get somebody with one that died in December, and I honour it, obviously, I'm not a monster. But I have to make a new code by hand to do it. I'd like a button that says extend.
I: Extend by a month, that sort of thing?
P: By whatever I type. Trust me to type a date.
I: And how do people hear about any of it? Where do the bookings actually come from, do you know?
P: The newsletter. Everybody thinks it's Instagram and it's not. Instagram is where people look at you, the newsletter is where they pay you. I've got about nineteen hundred on the list. When a block goes up at ten o'clock on the Monday I can watch it, the bookings come in between ten and lunchtime, and that's the email. Instagram I do because you have to. Callum does the videos, he's better at it than me. There's one of him pulling a handle that's had forty thousand views and I couldn't tell you it sold a single place.
I: Okay. Um, I'm conscious of your glaze. Two or three quick ones to finish. Is there anything I should have asked you about running classes that I didn't?
P: [pause] Ask people about the first night. Not the booking, the first night. Who turns up late, who doesn't know where to park, who's come in a white jumper. Half of what goes wrong for me goes wrong between somebody paying and somebody sitting down at a wheel, and none of that's on a screen.
I: That's a good one. I'll use that. And who else should I be talking to? Other studios, I mean. People who'd give me a straight answer.
P: There's a woman called Petra, has a place out towards Hathersage. Smaller than us, six wheels, and I think she's on Kilnside as well. She'll talk. And she does everything differently to me, so you'd get the other side of it. I'll send you her email if she says yes.
I: That'd be brilliant, thank you. And is it all right if I come back to you with a follow-up, if something doesn't make sense when I listen back?
P: Email's best. Not a Tuesday.
I: Not a Tuesday. Noted. [laughs] Okay. Thank you, Ruth, really. This has been properly useful. What happens next is I've got, um, a few more of these this week and next, and then I write it all up for the team, and if anything comes of it you'll hear it from me first. I'll stop the recording there.
P: Right you are. Go and have your lunch.
I: Will do. Bye.
RAW

stamp 2026-11-11_slipcast-social.txt "Slipcast Social" "Wed 11 Nov 2026, 11:03" "Tamsin Okoro" "Oswin Pryce" en <<'RAW'
I: Hi Oswin, thanks for jumping on. Can you hear me okay?
P: Yep, yep, got you. Give me one sec, I'm just walking through to the office. Right. Go on.
I: Great. Is it okay if I record this? It's just so I don't have to take notes.
P: Yeah, no problem.
I: So I'm Tamsin, I'm on the product team at Kilnside. I'm talking to studio owners about how classes run day to day. No sales pitch, I'm mostly after real examples. So to start, tell me a bit about Slipcast Social. What does a normal week look like?
P: Normal week. So we're, um, we're mostly socials, right, that's the whole idea. Thursday, Friday, Saturday nights, two hour sessions, twelve wheels, bring your own drinks. And then a couple of daytime things for, hang on. [inaudible] No, round the back, mate. The roller door. Sorry. That's the kiln shelves, they were meant to come yesterday.
I: No worries. Do you need to —
P: I'm going to have to, yeah, he can't get the pallet through on his own. Look, is this the waitlist thing? Because Dom said it was about waitlists. Honestly, yes. We need that yesterday. We're full every week. Just build it.
I: Okay, well, I'd love to hear more about —
P: Can we do it another day? Sorry. Email me. Mornings are better.
I: Of course. I'll send some times over. Thanks, Os
RAW

stamp 2026-11-12_kiln-and-kettle.txt "Kiln & Kettle" "Thu 12 Nov 2026, 10:01" "Tamsin Okoro" "Gideon Marsh" en <<'RAW'
I: Okay, I think that's, yeah, it says recording. Can you hear me all right, Gideon?
P: Loud and clear. Can you hear me? I'm on the laptop in the back, so if you hear a grinder going that's the coffee side, not me losing my mind.
I: No, you're fine. So before we start properly, are you okay with me recording this? It's just so I don't have to scribble notes while you're talking. It stays inside the team, it doesn't go anywhere.
P: Record away. I've got nothing to hide. Well. Nothing interesting.
I: Brilliant. And thanks for doing this on a Thursday, I know you said mornings can be a bit, um —
P: Mornings are fine this time of year. Come back in August and ask me for forty minutes on a Thursday, I'd laugh at you. November, I've got all the time in the world. It's me, a radiator and about four pensioners with flat whites.
I: Fair enough. So, um, just to say, this isn't a sales call, I'm not going to show you anything. I work on the product side at Kilnside and I'm talking to a handful of studio owners about how classes actually run day to day. And mostly I want to hear what happened, like real examples, the last time such and such, rather than what you think in general. If that makes sense.
P: Makes sense. I'll try not to give you the brochure.
I: [laughs] Please don't. So, start me off. Tell me about the place. How did Kiln and Kettle come about?
P: Right. Long version or short version?
I: Medium.
P: Medium. So I sold kitchens for eleven years. Fitted kitchens, showroom up in Canterbury. Hated it by the end. Did a pottery course on a Wednesday night just to have something in my life that wasn't worktops, and I was terrible, properly terrible, but I loved it. And then my dad passed and left me a bit, not a lot, a bit, and at the same time this unit came up. It used to be a shop that sold beach stuff. Buckets, windbreaks, those shoes you wear on the rocks. And it's two rooms. So the front room I thought, well, I can't fill that with wheels, I can't afford that many wheels, so that became the coffee counter. And the back is the studio. And everyone said you're mad, that's two businesses, and they were right, it is two businesses, but the coffee's what gets people through the door. They come in for a latte, they see someone throwing through the hatch, and they go, oh, I've always wanted to try that. Every single day somebody says that. Always.
I: And how long ago was that, when you opened?
P: June twenty twenty-three. So two and a half years. Feels like ten.
I: And who's there with you?
P: It's me most of the time. I teach all the weekday stuff. Then there's Nour, who does the Saturdays, she's a proper potter, she trained, unlike me. Two lads on the coffee, Ellis and Kai, part time. And my partner does the books when I've left it long enough that she gets angry.
I: Okay. And what does a week of classes look like at the moment? Just talk me through it, Monday to Sunday.
P: So Monday we're shut, studio side. Tuesday night is the improvers, that's a rolling thing, same people more or less, some of them have been coming a year. Wednesday night is beginners, six week course. Thursday night's another beginners, for the ones who can't do a Wednesday. Friday we do a date night once a month, two hours, bring a bottle. And then Saturday is the tasters. That's the big one. Two hours, forty-five quid, you get on a wheel, you make a couple of wonky bowls, we fire them, you come back in three weeks and pick them up. Saturday morning and Saturday afternoon. Noor does both.
I: And the tasters, who is it that comes to those?
P: Everyone. Honestly. Day trippers down from London on the train, couples, mums and daughters. Birthdays. We do a lot of birthdays. It's never the same crowd twice, that's what I like about it.
I: And what's the capacity on those?
P: Eight. Eight wheels, eight people. We never overbook. That's the rule and I'm quite strict about it, because I've been to studios where they cram them in, you know, twelve people and nine wheels and you're stood about waiting your turn, and it's miserable. You've paid for a wheel. So no. Eight is eight.
I: So when a class gets to eight, what happens?
P: It says full on the site. And then, um, people message. Mostly Instagram. Is there any space on Saturday. And I say no, sorry, we're full, but message me and I'll see what I can do.
I: What does see what I can do mean?
P: It means if someone drops out I'll have a scroll back through the messages and see who asked. It's not a system. It's me and my thumb.
I: Okay. And going back a step, how do people book in the first place? Rather than in general, tell me about the last booking you actually saw happen, if you can think of one.
P: Saw happen. Um. Yesterday, actually. Woman at the counter, waiting on a cappuccino, she's looking through the hatch at me setting up for the evening, and she says to Ellis, how do I do that. And Ellis points at the little sign, we've got a QR code on the counter, it's stuck to the tip jar. She scans it, it opens the Kilnside page, and she'd booked a Saturday in December before her coffee was ready. Paid on her phone. I didn't do anything. I was wedging clay in the back and my phone buzzed.
I: And is that typical, or was that a good day?
P: That's most of it now. It's either the code on the counter or the link on Instagram. Nobody rings. I can't remember the last time the actual phone rang for a booking. My mum rings it. That's about it.
I: What were you doing before you were on Kilnside? You joined us, what, spring last year?
P: Spring last year. Before that, oh, God. A diary. A paper diary, a big red one from the stationers, and bank transfers. So someone would message, I'd say yeah, lovely, here's the sort code, and then I'd spend my evenings going through the banking app trying to work out who J Patel forty-five pounds was and which Saturday they thought they were coming to. And people put all sorts as the reference. Pottery. Thanks. One just put a heart. So my partner sat me down and said you're either getting a proper system or you're getting a new girlfriend. And I looked at about three and yours was the one where I could work the demo without reading anything.
I: That's a low bar, but I'll take it.
P: It's the only bar. If I have to read the help page, I'm out.
I: So you've had it about eighteen months now. I'd like to know what you actually like about it and what annoys you, and you can be honest, I didn't build it, you won't hurt my feelings.
P: Honest. Right. I like the reminders. The email that goes out the day before with where we actually are, because the sat nav sends everybody to the car park behind the arcade, and don't wear your nice jumper. I used to type that out by hand every week and now it just goes. I like that I can see the week on one screen. I like that the money just turns up. What annoys me. The calendar on the phone is tiny, I'm forever tapping the wrong Tuesday. And I can't sell a coffee on it, which I know isn't what it's for, but I've got two tills in my head, haven't I, the Kiln side one and the coffee one, and at the end of the month they don't talk to each other.
I: Mm. And is there anything to do with classes that you still do outside it, by hand?
P: The pick-ups. When your pots are ready. There might be a way and I've not found it, but I can't say to it, right, these twelve people's bowls are out of the kiln, tell them. So that's still me going through the bookings one by one, texting people.
I: Okay, that's useful. I'll note that one down. And when you say the money just turns up, what does that look like for you? When did you last actually look at a payout?
P: This morning, because I'm sad. It lands every few days, doesn't it, and I get the email with the list of who it was. And my partner takes that list and does whatever she does with it. Before, with the diary, she had to ask me who everybody was and I didn't know. So that's saved a relationship. You can have that one for free.
P: Can I tell you about the coffee machine? Because it's relevant to the two tills thing.
I: Go on.
P: So when we opened I thought, the coffee's the side show, I'll get a little machine, a domestic one, a nice one. Lasted five weeks. Five. It's not built to do sixty coffees a day, it just sort of gave up and wept. So then I had to get a proper one, a two group, second hand, from a place in Ashford that was closing down. Four thousand two hundred pounds. Second hand. A wheel, a good one, brand new, is about fourteen hundred. So the coffee machine cost me three wheels. I think about that every morning when I turn it on. Instead I've got a thing that makes steam.
I: Does it pay for itself, though?
P: It does, annoyingly. That's the thing. On a wet Tuesday in February the coffee is the only money that comes in before six o'clock. So I can't even resent it properly.
I: Hang on, is someone trying to —
P: Sorry, one sec. Kai. Kai, the oat milk goes under the counter, not in the studio fridge, the studio fridge has got glaze tests in it. No, the left one. [inaudible] Yeah. Cheers. Sorry. Delivery. He put the oat milk next to a tub of cobalt last week and I nearly had a heart attack.
I: No worries at all. So, you said at the start that if I'd asked you in August you'd have laughed at me. Tell me about that. What's actually different between August and now, for the business?
P: Night and day. It's a seaside town, isn't it. So from about the end of May the trains start filling up, and by the school holidays the whole front is heaving. You can't get a chip. And for us that means the door never shuts. The coffee side is doing three, four times what it does now. People wander in sandy. And the Saturday tasters in summer I basically don't have to think about, they look after themselves, people book from London weeks ahead as part of their day out. Then the second week of September it's like someone's turned a tap off. Always. Every year I think it won't be as bad this time and every year it is.
I: And what do you do about the winter?
P: Panic, first. [laughs] No, um. So last winter I did a locals' rate. If you've got a CT nine postcode you get a tenner off a course in January and February. That did all right. That's actually where most of my Tuesday improvers came from, they were January beginners who never left. Dawn was one of them. And we do more evenings in winter, because the locals work, they can't do a Saturday afternoon in the same way, they've got football and kids and all that. Summer's visitors, winter's regulars. It's two different businesses again. I've got four businesses, really, when you add it up.
I: So, sorry, I'm trying to work out how to ask this. When you sit down to do the timetable for, say, January, what have you actually got in front of you? Are you looking at last year's bookings, or is it more, like, what's the process?
P: The process is I do it when I can't put it off any longer. I should do it in October. I do it in about the second week of December, in a temper, with a glass of wine. I copy last year's and move things about.
I: And do you do that straight in Kilnside, or somewhere else first?
P: Straight in. I duplicate the courses. That bit's good, the duplicate button. I didn't find it for six months, mind.
I: You said the Tuesday improvers is a rolling thing. How does that work in terms of how they pay and book? Because that's a bit different from a six week course, isn't it.
P: It is, and I've bodged it, if I'm honest. So I set it up as a four week block that just repeats, and they rebook every month. Sixty quid for the four. And most of them do it on the last night, I say right, phones out, and they all stand there by the sink booking the next one while I'm mopping. Dawn's always first, she's done it before I've finished the sentence. There's one fella, Roy, who has never once managed it on his own, he hands me his phone every month. Every month. He's seventy-three, he was a marine engineer, he can strip an outboard motor, he cannot find a button that says book.
I: Is that the phone, or is that us?
P: Bit of both. The button's quite far down, to be fair to Roy. You've got to scroll past my face first.
I: You mentioned birthdays earlier. Are there other group things you do, outside the normal timetable?
P: Hens. Oh, the hens. So that's private hire, Sunday usually, because Sunday the studio's otherwise shut. They book the whole room. And I love them, I do, they're great money, but they are carnage. You would not believe what a hen party can break in a pottery studio.
I: Go on, what have they broken?
P: Right. In order. A splash pan, somebody stood on it. Two bats, and I don't even know how you break a bat, it's a disc of wood. The toilet seat. A stool. The bride's mum went through a stool in July, she was fine, she thought it was hilarious. And one lot, they'd brought an inflatable, I won't say what, and it ended up in the slip bucket and nobody told me, and I found it on the Monday. It had sort of set.
I: Oh no.
P: And they never make anything you can fire. Never. It's all, well, you can imagine what they make. I have to have a conversation with Noor every time about what's going in the kiln and what's having a little accident on the way to the shelf. But they pay up front, they tip, and there's always two or three who come back and book a proper course once they've sobered up. So.
I: And do the private ones go through Kilnside as well, or do you handle those some other way?
P: No, those I just invoice. Deposit, then the rest on the day. It's too fiddly, every one's different, one lot want prosecco included, one lot want an hour and a half not two. I do it on email.
I: And the Friday date night, is that the same sort of crowd as the hens, or different?
P: Totally different. That's couples, it's very sweet, once a month, bring a bottle, I put the fairy lights on. Everybody thinks it's going to be like the film. You know the film. And it never is, because nobody tells you clay is cold and it goes up your sleeves. There was a pair in September, first date, first actual date, they'd met on an app, and he was so nervous he put his elbow straight through her pot. Just leant on it. And she laughed so much she had to go and stand outside. They've booked again for December, so I'm taking the credit for that one.
I: [laughs] You should put that on the website.
P: I've asked them. She said absolutely not.
I: Okay. Um, let me ask about when people can't make it. So first what your policy is, and then, same as before, tell me about the last time somebody actually cancelled on you.
P: Policy is forty-eight hours. Tell me two days before and I'll move you to another date, no bother. Inside forty-eight hours, strictly speaking, you've lost it. Strictly speaking.
I: And not strictly speaking?
P: Not strictly speaking I'm soft as anything. If someone messages on the morning and says the baby's been up all night, I'm not going to say tough, am I. I move them. My partner says I'm running a charity.
I: And the last one, the last actual one?
P: Last one was, um, last Saturday. Chap from Ramsgate, booked the afternoon taster for him and his lad, messaged about ten in the morning, car wouldn't start. I moved them to the twenty-eighth. He was very grateful. He'll probably buy a coffee.
I: And do you get people who just don't turn up, no message, nothing?
P: Some. Not loads. It's weather, mostly. If it's lashing down on a Saturday the day trippers don't get on the train, and they don't always tell you. They've paid, so. I don't chase them. If they message after, I'll usually sort something out.
I: Right. You said most bookings come off Instagram or the counter. What are you actually doing on Instagram? Like, what did you last post?
P: Reels. It's all reels now. I resisted for ages, I thought, I'm forty-six, I'm not dancing. But Kai set me up with a little tripod thing and now I just film stuff going wrong. That's the secret. Nobody wants to watch a perfect vase. They want to watch a perfect vase collapse. I did one in the spring where I'm pulling up this big cylinder, really pleased with myself, talking to the camera, and it just folds. Like a sock. And my face. Forty-one thousand views. I've made nice pots for three years and nobody cared, and I ruin one and I'm famous in Thanet.
I: [laughs] And does that turn into bookings, or is it mostly just —
P: [crosstalk] bit of both. You get a lot of people in, I don't know, Ohio, who are never coming to Margate. But the local ones, yeah. You can see it, I put a reel up on a Thursday and the phone starts buzzing with bookings on the Friday. I couldn't give you a number. I'm not a numbers man, as you've probably worked out. I go on feel.
I: And who answers the messages that come in off the back of that?
P: Me. All me. Sat on the sofa at eleven at night with my thumb going. That's my real job, if I'm honest, I'm a professional replier.
I: You said at the start that you were terrible at it and that Noor's the trained one. So how do you find the teaching on the weekday nights? What did last night's beginners look like, for instance?
P: Last night was week four, so that's the night it clicks or it doesn't. Weeks one to three everybody's fighting it, centring, they've all got clay up to the elbows and a face on. And week four about half of them suddenly pull up a wall and look at me like they've invented fire. Best night of the course. And me not being trained actually helps, I think, because I remember exactly how bad I was. Noor'll say, just feel where the clay wants to go. I say, lock your elbow into your hip and lean like you're pushing a broken-down car. One of those you can do on a Wednesday night after work.
I: Right.
P: Don't tell her I said that.
I: Earlier you mentioned texting people when their pots are ready. I'd like to understand that bit. What happens after a taster, step by step, from when they leave?
P: So you come Saturday, you make your two bowls. They've got to dry, that's a week, more in winter because the back room's cold. Then they get a bisk firing. Then me or Noor dips them, we don't let the taster people glaze, it's one glaze, a white or a blue, they tick a box on the day. Then a glaze firing. So it's about three weeks, all in. And then I text them and say your masterpieces are ready.
I: And do people come and get them?
P: Do they heck. The locals do. The London lot, maybe half. I've got a whole run of shelving in the corridor of bowls that belong to people who had a lovely day out in June and are never coming back for them. I must have two hundred. I keep them three months and then they go in a basket out front, pay what you like, goes to the lifeboats.
I: That's nice.
P: It's nice and it's also, I need the shelf. The kiln's only so big. It's a little front loader, I can get about sixty taster bowls in if I pack it like a suitcase, and in summer I'm firing three times a week just to keep up.
I: Is there anything about being right on the coast that makes the studio side of it harder? I've not talked to anyone by the sea before, so I genuinely don't know.
P: Rust. Nobody tells you about the rust. It's the salt in the air, it gets into everything. The wheel heads are fine, they're aluminium, but the frames, the pedals, the bolts on the stools. I had a banding wheel seize solid last winter. Solid. You couldn't turn it with a hammer. And the shutters on the front, I have to get a man out every spring to free them up. So every January, when it's dead, that's my job, I'm on my knees with a wire brush and a tin of that, um, that wax stuff, doing every wheel. Takes me three days. My back's gone by the end.
I: I wouldn't have guessed that.
P: No. When I was selling kitchens we used to do a coastal upgrade on the hinges and I thought it was a con. It's not a con. I owe some people an apology. Sorry, hang on. Yes, love? No, they're on the shelf in the corridor, the ones with the green tape are October. If it's not there give Ellis your name. [inaudible] Sorry, Tamsin. Lady after her bowls.
I: And the building itself, do you own it or are you renting?
P: Rent. Don't. No, it's fine, it's fine. So the landlord is a bloke called Mr Vasey, he's got about six units along that stretch, he's had them since the eighties when you couldn't give them away. And he's all right, he's old school, he comes in for a tea and doesn't pay for it. But we've got a rent review in March. Five year lease, review at year three. And everything round here's gone up since the gallery and all the London people. The unit two doors down went from fourteen to twenty-two thousand. So I'm bracing.
I: What would that do to you, if yours went up like that?
P: I'd have to find another six, seven hundred a month from somewhere. Which is, what, another fifteen tasters a month, or an awful lot of flat whites. It's doable in summer. It's not doable in February. That's the whole problem with this town, you earn it in ten weeks and spend it in fifty-two.
I: Sorry, I think that's your phone going.
P: That's my mum. She'll ring back. She'll ring the shop phone in about a minute, watch. [pause] There you go. Ellis'll get it. She only wants to know if I'm coming Sunday.
I: So with the rent and the winters and all of that, are you thinking about changing anything? Growing, shrinking, doing something different?
P: Well. Don't tell my partner. There's a unit in Whitstable. I've been to look at it twice. It's an old fishmonger's, it's got the drains already, which matters more than you'd think for clay. And Whitstable's got the money, it's got the weekenders all year round, it doesn't die in winter the way we do. And I stand in it and I think, twelve wheels, no coffee, just a studio, do it properly this time.
I: What's stopping you?
P: Me. I talk myself into it on the drive over and out of it on the drive back. Every time. Because who's running it? I can't be in Wit stable and Margate. Noor's said she'd think about it but she's got her own work, she sells, she doesn't want to be a manager. And I've only just got this place so it runs without me checking the banking app every night. So I go home and I say nothing and then about six weeks later I look at the listing again.
I: Is it still there?
P: It's still there. Which tells you something. Either it's waiting for me or there's something wrong with the drains.
I: Can I ask how you landed on forty-five pounds for the taster? Was that worked out, or —
P: Guessed. Honestly. I started at thirty-five, and there's a woman from Deal who does this as well, she came in for a coffee and said you're mad, you're giving it away. So I put it up a fiver, nobody blinked, put it up another fiver, nobody blinked. I'll probably try fifty in the summer, for the visitors. The locals' courses I keep down.
I: You mentioned Noor does the Saturdays. How's that going?
P: Good. She's brilliant. She's, um. [pause] She's not thrilled with me at the moment, if I'm honest.
I: How come?
P: There was a Saturday in October. The seventeenth, the taster. It was full, eight, had been all week. And Dawn, who's one of our regulars, she's in every Tuesday, she messages me on the Friday night. Her two sisters are down from Leeds, could they come along with her. And it's Dawn. So I said go on then, just this once.
I: So that's ten.
P: That's ten. On eight wheels. And I thought it'd be fine, I thought a couple of them would share, take turns, have a laugh. And Dawn's lot were fine. But there was a couple at the back who'd booked it as a birthday thing and one of them ended up sharing, and she barely got on a wheel. Noor's trying to get round ten people in two hours. And then on the Monday there's a Google review. Two stars. Paid forty-five pounds to watch someone else throw.
I: Ouch.
P: Yeah. So I refunded the pair of them, that's ninety quid, and I wrote a grovelling reply. And Noor said to me, and fair enough, she said if it's ever more than eight again she's not doing Saturdays.
I: Was that a one-off?
P: [pause] The Halloween one was nine. I took that one myself, mind. And that was a kid, he sat with his mum, that's different. That doesn't count.
I: Okay.
I: Um, let me just check where I am on my list. Vouchers. It's coming up to Christmas, do you sell gift vouchers, and if you do, how did that go last year?
P: Loads. December is vouchers. People panic on about the eighteenth and buy a taster for their sister. I sell them through you, the gift card thing, and I also do a paper one from behind the counter for the people who want something to put in an envelope. Which I then have to remember to type in.
I: And does that work, the typing in?
P: Mostly. Last January I had a lady turn up with a paper one I'd no record of at all. It was in my handwriting, I'd clearly sold it, and I just went, yes, lovely, come in. So it works in the sense that nobody's ever been disappointed. It doesn't work in the sense that I've no idea how many are out there.
I: Okay. That's helpful. And one more from my list. If you think about the last month, what's the one bit of admin to do with classes that ate the most of your time?
P: The pick-up texts, no question. I did about forty on Sunday night. Your bowls are ready, your bowls are ready. And then the replies. Can you post them. No, I can't post them, they're bowls. One woman wanted me to leave hers with the fish and chip shop next door because they're open later. Which I did. So now Stavros has got a bag of pottery behind his fryer.
I: Of course he has. Um, I'm conscious of time, I said forty minutes and we're pretty much there. Two last things. Is there anyone else you think I should talk to? Other studio owners who'd have something to say about how their classes run.
P: Talk to Petra. Petra Lindqvist, she's got a place in Folkestone, Slip Road, she's the one who told me my prices were daft. No, that was the Deal lady. Petra's the one with the kids' classes. She's on Kilnside, I think I told her about you, so you owe me a commission. And she's much more organised than I am, she'll give you actual numbers.
I: I'll see what I can do about the commission. And would it be all right if I came back to you with a question or two by email, if something's not clear when I listen back to this?
P: Course. Email, or just message the Instagram, I'll see it faster. Sat on the sofa.
I: With your thumb.
P: With my thumb. Exactly.
I: Brilliant. Well, thank you, Gideon, honestly, that was really useful, and I enjoyed it. I'll let you get back to it.
P: Pleasure. Come down in the summer, I'll put you on a wheel. Not August. June.
I: Deal. I'm going to stop the recording now.
P: Go on then. Cheers, Tamsin.
RAW

stamp 2026-11-13_arch-nine-ceramics.txt "Arch Nine Ceramics" "Fri 13 Nov 2026, 13:04" "Tamsin Okoro" "Hester Vane" en <<'RAW'
I: Okay, I think that's recording now. Can you see the little red dot on your side?
P: I can see a red dot, yes.
I: Great. So, um, just to say it properly, I'm recording this so that I don't have to scribble while you talk. It only goes to me and a couple of people on the product team, and nothing gets quoted anywhere outside with your name on it. Is that all right with you?
P: That's fine.
I: Lovely. And thank you for doing this on a Friday, I know Fridays are —
P: Fridays are fine, actually. Friday's my admin day. Nobody's in till two, then I've got the home ed group. So it's [inaudible] glazing and invoices.
I: Oh, good. Is that, sorry, is that a train?
P: That's a train. You'll get one about every six minutes. We're in a railway arch, so they go straight over the top. I've stopped hearing them. If it gets too loud for the recording just wave at me and I'll wait.
I: No, it's fine, it's sort of atmospheric. Do the pots mind?
P: The pots mind a bit. Not the fired ones. But anything that's drying on the top racks, you get a sort of hum through the shelving, and if somebody's put a tall cylinder up there that's a bit wetter on one side, it'll lean. I've had jugs walk. So tall things go on the bottom two racks now, and there's a sign. Nobody reads the sign.
I: Okay. So I've got about forty minutes of questions, and they're mostly about what actually happens at your place, so real examples, last week, last month, that kind of thing, rather than what you think in general. There aren't right answers. And if I ask something daft, just tell me.
P: I will.
I: So start me off. What is Arch Nine, how long have you had it, who's in it?
P: So Arch Nine is a teaching studio, mainly. It's arch number nine, hence the name, I wasn't feeling imaginative. I took the lease in the autumn of twenty twenty-two, so three years last month. Before that I was a stage manager for about fourteen years, touring mostly, and I'd been doing pottery on my days off in whichever town I was in, and at some point I thought I'd rather run the building than run show. It's twelve wheels. They're in two rows of six down the length of the arch, glazing at the back, kiln at the very back in what the landlord calls the plant room, which is a cupboard. For the first year and a half it was just me. Now there are three of us teaching. There's me, there's Piotr, who does Saturdays, and there's Anwen, who does the daytime one. And we've got about thirty members who rent a shelf and come in outside class time.
I: And the classes themselves, how are they set up? Like, if I'm a complete beginner and I come to your website, what is it that I'm actually buying?
P: You're buying a block. Everything's in blocks. A block is eight weeks, same slot every week, same twelve people, same teacher. You pay for the eight weeks up front, two hundred and sixty pounds, clay and firing included up to a limit. There are three a term. The evening one's Tuesday, that's mine. The daytime one's Thursday morning, that's Anwyn. And Saturday morning is Piotr. Then there's a gap of a few weeks and the next lot start. So it goes autumn, January, spring, and then a short summer one that's six weeks, because nobody wants to stand next to a kiln in August.
I: So three blocks, twelve seats each, that's thirty-six people a term.
P: Thirty-six when it's full, yes.
I: And is it full?
P: The evening one always is. People have jobs. Thursday morning usually gets to ten or eleven, it's retired people and people on odd shifts. Saturday goes up and down. This autumn it's eleven.
I: And why blocks? Why not, you know, drop-in, pay as you go, which I think is what a lot of the studios we talk to do, or at least a mix of the two.
P: Because throwing doesn't work as drop-in. Week one you centre, week two you pull a wall, week three you find out you didn't really learn week one. If people come and go, the teacher's teaching week one to somebody forever. And honestly, because of money. With a block I know in August what September and October look like. I've got it in the bank before I've bought the clay. In theatre you'd call it the advance. I would never have opened a show without knowing the advance.
I: So take the autumn evening block. When did that sell out?
P: Third week of August. It starts mid September, so about a month ahead.
I: And from that point, if I land on the page wanting a place, what do I see?
P: You see sold out, and underneath it says next block starts the week of the eleventh of January, with the link. I change that line by hand every block.
I: And people who email you anyway?
P: Saved reply. Thanks so much, that one's full, here are the January dates, book early because they go. I must send that fifteen times a block.
I: Do you keep any kind of list of those people?
P: No. No list.
I: Not in a notebook, or —
P: No. On purpose. [laughs] No list.
I: Okay. And if somebody drops out of a block once it's running?
P: Then it runs one short. Eleven instead of twelve. By week two they've missed centring anyway, so. I don't chase it.
I: Okay. That's really clear. Can we stay on the money side for a second? If I've paid for a block and then I can't come after all, what are the rules?
P: Fourteen days. Up to fourteen days before the first night you get your money back, less a tenner for the card fees. Inside fourteen days it's a credit towards a later block, not cash. Once it's started, nothing, unless it's something awful, and then I use my judgement. I had a man break his wrist in week two last spring and I gave him the whole lot as credit. He came back for the summer one and threw one-handed out of habit.
I: And if I just miss a week? I'm ill, or I'm away with work, or whatever it is.
P: Then you've missed a week. There are no make-ups on another night, because the other nights are other people's twelve wheels. What you can do, if you're in a block, is come to Sunday practice, which is two till five, members and block people, no teaching. Whoever's on will show you what you missed if they're not busy, but it isn't a lesson. I say that in the first ten minutes of every block, and I say it again in the week one email, and somebody still asks in week four.
I: How do you send that email, is that through Kiln side or do you do it separately from your own account?
P: That's through you. That's one of the things I do like. I've got a message that goes out two days before the first night, with where to park, what to wear, cut your nails. And it comes off the block, so I don't have to build a list of addresses. On Larkbook I was exporting names into my own email every single time.
I: Cut your nails?
P: You can't throw with long nails. You gouge the pot. People don't believe it until week one. I had a woman with a full set of acrylics, she was very good-humoured about it, she threw with her knuckles for eight weeks. Made a perfectly decent bowl.
I: [laughs] So you mentioned Larkbook. When did you move over to us?
P: Spring twenty twenty-five. So we've been with you about eighteen months.
I: And what made you move? You don't have to be polite about anybody, including us.
P: Two things. Fees was one. They took a percentage of every booking on top of the card fee, and when you're selling two hundred and sixty pound blocks, a percentage is a lot of pounds. I worked it out for the year and it was more than I pay for insurance. The other thing was the app. The teachers take the register on a tablet at the door, and the Larkbook app would log them out. Not every time. Maybe one night in three. And then they'd need the password, and the password was mine, and I'd be at home with a cup of tea getting a phone call from Piotr at ten to ten on a Saturday, what's the password, with twelve people stood behind him. I changed it to something he could remember and it still logged him out. So that was that. I gave notice in the February, I think, and we moved the spring block across by hand. I typed them in. Forty minutes. It was not a big migration.
I: And the register now?
P: Stays logged in. Which is all I wanted. I'm easily pleased.
I: Can you talk me through the actual booking side, so the last time you put a block on sale? Like, what did you do on the day, and then what did the people buying it do, step by step?
P: January went on sale on the first of October. Ten o'clock in the morning, because I've learnt not to do it at midnight. I set the three blocks up in Kilnside the week before, hidden, and I check them the way you'd check a props table. Dates, times, price, the teacher's name, the words. Then at ten I make them visible, and the newsletter goes at five past. People pay by card on the page, the whole two sixty. There's no deposit option. I did deposits in the first year, fifty pounds down and the rest on the night, and I spent week one of every block chasing people round the room with a card reader. Never again. The one fiddle is presents. If you buy it for somebody else, it's your name that goes on the register, not theirs. So in January I get twelve names and four of them are husbands who've never touched clay, and I have to email round and ask who's actually coming.
I: And how do you sort that out at the moment, the ones that are presents? Is there anything in the system that helps or is that all you?
P: All me. I change the name on the booking once they tell me. It's two minutes each. It's just that I don't know which ones are presents until the wrong person doesn't turn up.
I: Is there anything on our side that annoys you, though? Because I'd rather hear it now than read it in a cancellation form, if you see what I mean.
P: The clay allowance. So a block includes three kilos of clay, fired, bisk and glaze, and after that you pay by weight. And there's nowhere in Kilnside to put that against a person. So it's on a clipboard. It's a clipboard on a nail by the scales, and people write their name and the weight, and at the end of the block I add it all up and I send payment requests one at a time. Which is the dullest evening of my term. If I could put a number against somebody's name in the register, even just a notes box that adds up, I'd be happy. The other thing is small. The receipt says class. Thank you for booking your class. And it isn't a class, it's eight classes, and I've had two people turn up thinking they'd paid two hundred and sixty pounds for one evening. They were quite relieved.
I: Okay, the receipt wording, I'm writing that down. The clay thing I have heard from [crosstalk] —
P: I'm sure you have.
I: — from a couple of other people, yes. Hang on, is that somebody at your door?
P: That's the shutter. That'll be the clay. Can you give me one minute? He won't leave it if nobody signs.
I: Of course, go, go.
P: Sorry. Right. Twenty bags of stoneware, and he's put them on the wrong side of the door, but they're here. Where were we?
I: You were telling me about the clipboard. Actually, can I ask about that, because you said you used to be a stage manager, and a clipboard on a nail feels very, I don't know —
P: It is very. I run this place like a show, I can't help it. Everything's got a sheet. The firings have a call sheet. It's on the plant room door, one per firing. What's going in, which shelf, what cone, who loaded it, what time it went on, what time it can be opened, and who's allowed to open it, which is me or Anwen and nobody else. Because the one time somebody else opened it, it was at two hundred degrees and we lost a shelf of mugs to cracking. Dunting, it's called. So now it's a named person. And each block has what I'd call a running order. Week one centring, week two cylinders, week three trimming, and so on, and it's the same running order whoever's teaching, so if Piotr's ill I can walk in on a Saturday and know they're on handles. He thinks it's hilarious. He calls me the DSM. I don't mind. Fourteen years of making sure forty people and a revolve are in the right place at half past seven, you don't just stop.
I: What's a DSM?
P: Deputy stage manager. The one on the book. The one who says go.
I: Right. And Piotr and Anwen, are they employed by you, or freelance, how does that side of it work?
P: Freelance, both of them. I pay per session. Eighty-five pounds a session, which is the two and a half hours of teaching and half an hour either side for set-up and wiping down. It's flat. It doesn't matter if there are twelve in the room or nine. I did think about paying per head, right at the start, when I first took Peter on, and he said, quite reasonably, that he doesn't control how many people I sell it to. So it's flat. Which means the arithmetic is all on me. Twelve seats at two sixty is three thousand one hundred and twenty a block. Eight sessions at eighty-five is six eighty. Then clay, firing, the electricity, which is not small. If a block's at eight people instead of twelve, the teacher costs the same, the kiln costs the same, and I've got a thousand pounds less. So I care quite a lot about the number twelve.
I: Yeah. And the members, where do they fit into that?
P: Members are the other leg. About thirty at the moment. Fifty-five pounds a month, and that gets you a shelf with your name on it and access outside block times, so weekday daytimes except Thursday morning, and Sundays. Firing's extra, by weight, same clipboard. Most of them came through a block. They do eight weeks, they do another eight weeks, and then they say, I don't need teaching, I need a wheel. And they're lovely, mostly. The issue is shelves. A shelf is sixty centimetres by forty and that's it, that's what you're renting, and there are, I'd say, four people who believe the shelf above theirs is also sort of theirs. So I do a shelf call on the first Sunday of the month. I walk the racks with a roll of masking tape, and anything spilling over gets a strip with the date on it. Two strips and I move it to the floor under the sink myself. Nobody likes finding their teapot under the sink. One of them belonged to [inaudible] and she didn't speak to me for a fortnight.
I: A shelf call.
P: It works.
I: You said home ed group earlier, the two o'clock today. Is that a block as well, or is that something that sits separately from all of this?
P: Separate. It's a private booking. A group of home educating families, nine children at the moment, every other Friday in term time. One of the mums organises it and pays me on one invoice, so it never goes through the site. I don't advertise it. They found me. It's the loudest two hours of my fortnight, and the arch is very echoey.
I: And does the membership money matter to you in the same way the block money does, or is it a different kind of thing?
P: It's steadier but it's smaller. Thirty times fifty-five is sixteen fifty a month. That's the rent, more or less. The rent's eighteen hundred. So the members keep the lights on and the blocks pay for everything else. Sorry, that's my phone. I need to just look, in case it's the electrician. [pause] No. It's the dentist.
I: Are you waiting on an electrician?
P: I have been waiting on an electrician since September.
I: What for?
P: The kiln. Well. It starts with the damp, really. Last winter was horrible in here. It's a brick arch with a railway on top of it, so when it rains for three weeks the back wall weeps. It doesn't drip, it sort of sweats. And pots that would normally dry in four or five days were taking nine, ten. And I didn't adjust for it, I kept to my schedule, because I'm me, and I put a bisk firing on in the January with pots that looked dry and weren't. Two of them blew. And when a pot blows in a kiln it doesn't just break, it throws bits into the elements. So I vacuumed it all out and I thought that was that. But since then it's been getting slower. A glaze firing used to take ten hours to get up to temperature. Now it's fourteen, and the last two it hasn't properly got there at all, the cones on the bottom shelf are barely bent. So the glazes come out sort of dry-looking, a bit matt where they should be glossy. I've had a member re-fire the same teapot three times.
I: And that's the elements?
P: That's the elements. They're the wire coils round the inside. They wear out anyway, and mine have had shrapnel. So there are two ways to go. One is re-element the old one, which is about nine hundred pounds in parts, but it needs an electrician who'll touch a kiln, and there seem to be two of those in Bristol and neither rings back. The chap I've used before came in September, looked at it, said he'd send a price, and I've left him four messages. The other way is stop patching it. It's a top loader, it's fifteen years old, I got it second hand from a school. So I asked the supplier to quote me for a new front loader.
I: Right.
P: So the quote for the new one is seven thousand four hundred, plus the electrician. And the only reason I can even look at that is January. The January block money lands in November, December, people buy it for Christmas, and that's the kiln. That's how this place works, each block pays for the next thing.
I: Mm.
P: Which is actually why I'm funny about, um. You'll like this, given what you do. On the old system, Larkbook, before we moved to you, there was a waitlist feature and I had it switched on. This is autumn twenty twenty-four. And the autumn block sold out, lovely, and then the list just grew. Twenty-three people on it. And I thought, great, look at that, twenty-three.
I: Right.
P: And then it's three weeks before January starts and January's got four booked. Out of twelve. Four. And I'm looking at this, and I rang a couple of them off the list, people I knew. And they said, oh, we're on the waitlist, we're waiting to hear. They thought they were sorted. They were sat there waiting for a seat in a class that was already half over, and not one of them had looked at January.
I: Huh.
P: So I turned it off. That afternoon. Put up sold out, next block starts thirteenth of January, book now. Emailed the twenty-three with the same thing. And January filled in nine days.
I: Wow.
P: Nine days. So that's my view on that. A waitlist tells people it's fine to wait. Sold out tells them to get a move on. And I can't pay for a kiln with people waiting.
I: No. And the new kiln, is that the front loader you were saying, or have you gone back to the top loader idea?
P: Front loader. I've been round the houses on it. The top loader's cheaper, about four and a half thousand for the same size. But you load it by leaning in over the rim with a kiln shelf in your hands, and the bottom shelf is at about ankle height, and I'm forty-six, and Anwen's got a bad shoulder. With a front loader you open a door and slide things in like an oven. And you can see every shelf, so you pack it tighter, so you fire less often. That's my argument to myself, anyway.
I: And how long would it take to arrive, if you went ahead with it?
P: Ten weeks from order. Which is why the electrician matters either way, because the new one wants a different supply. It's three phase. The arch has got three phase, the last tenant was a welder, but it comes in at the front by the shutter and the kiln's at the back. So somebody's got to run a cable the length of the building and put an isolator on the wall, and I can't order the kiln until somebody tells me that's possible and what it costs. So I'm sat here with a quote I can't say yes to.
I: So in the meantime you're still firing on the old one.
P: Limping on the old one. I've dropped the glaze firings to a lower temperature and swapped the studio glazes for ones that mature lower, which cost me two hundred pounds in new buckets and a weekend of test tiles. The block people don't notice. The members notice. Two of them are taking their glaze work to a kiln share in Bedminster and I can't blame them.
I: Is there a backlog building up?
P: About two and a half weeks. There's a rack and a half of bisk waiting. Normally it's days. I've put the queue on the call sheet, so people can see where their things are. It stops them asking. Mostly.
I: And the damp itself, which is the thing that started all of this off, have you done anything about that for this winter, or is it more a case of waiting to see what happens?
P: Two dehumidifiers, one at each end, on a timer overnight. And a rule. Nothing goes into a bisk until it's been on the racks ten days, whatever it looks like, and it gets held against a cheek first. If it feels cold, it's still wet. That's on the call sheet as well now, there's a box for it. Anwen thought I was joking about the cheek. The landlord's view is that it's a railway arch and arches are damp, which is true, and not helpful. I asked about lining the back wall and he sent me a form.
I: A form for what?
P: I never found out. It was eleven pages. I've put it under the dehumidifier.
I: Okay. [pause] I'm just looking at the time. Let me ask one more thing about the day to day and then I'll let you go. The people who end up in a block, how do they mostly find you in the first place?
P: Three ways. Word of mouth is the biggest, people do one and then bring a friend. Then there's the newsletter, which is about eleven hundred people. I send it when a block goes on sale and not otherwise, I don't do chatty. And then Christmas. A block is quite a good present, it turns out, if you're a partner who's run out of ideas. I do a printed card for it, a nice one, letterpress, a friend makes them, so there's a thing to unwrap. That's November and December. Instagram I'm bad at. Piotr does it when he remembers. He put up a video of me telling somebody off about their nails and it did better than anything I've ever posted on purpose.
I: One thing I meant to ask when we were on the numbers. When you want to see how a block is selling, where do you actually look? Is that in our reports, or have you got your own way of keeping an eye on it?
P: I look at the block page. It says nine of twelve, or whatever it is, and that's the only number I need. I look at it more often than I'd like to admit. The reports I've opened twice. There's a lot of graph in there for somebody who sells three things.
I: Fair enough. Okay. So, um, I did have a few questions about what we might build next, on our side, but I'm conscious you've got a class at two, and it's —
P: It's twenty to. I need to get the bats out.
I: — so I'm going to leave those. Maybe I can send them over, or we do ten minutes another time.
P: Send them over. I'm better in writing anyway.
I: Will do. Two quick ones before you run. Is there anyone else you think I should talk to? Another studio, somebody who does it differently from you?
P: There's a woman called Marguerite who has a place in Stroud, hand-building only, no wheels. She does everything as single Saturdays. She'd give you the opposite of everything I've said. I'll ask her if she minds me passing on her email.
I: That would be brilliant. And is it okay if I come back to you if something's unclear when I listen back to this?
P: Yes. Email. Not Tuesdays.
I: Not Tuesdays. Got it. Hester, thank you, this was really useful, and good luck with the electrician.
P: If you know one, send him.
I: [laughs] I'll ask around. I'm going to stop the recording now.
P: Bye.
RAW

stamp 2026-11-16_werkstatt-tonfeld.txt "Werkstatt Tonfeld" "Mon 16 Nov 2026, 09:32" "Jonas Eberle" "Annegret Baumgartl" de <<'RAW'
I: So, jetzt müsste es laufen. Ja, das rote Lämpchen ist an. Frau Baumgartl, hören Sie mich gut?
P: Ja, ich hör Sie. Ein bisschen hallig, aber geht.
I: Das ist mein Büro, das hallt immer, Entschuldigung. Ähm, bevor wir anfangen: Ich würde das Gespräch gern aufzeichnen, nur für uns intern, damit ich nicht die ganze Zeit mitschreiben muss. Ist das für Sie in Ordnung?
P: Ja, ja, machen Sie. Solange das nicht irgendwo im Internet landet.
I: Nein, auf keinen Fall. Das bleibt bei uns im Team. Gut. Dann erst mal vielen Dank, dass Sie sich die Zeit nehmen, ich weiß, montags ist bei Ihnen eigentlich …
P: Montags ist zu. Also offiziell. Ich steh trotzdem hier und glasiere, aber es kommt keiner rein, das passt schon.
I: Sehr gut. Also, ich bin Jonas Eberle, ich arbeite bei Kilnside im Produktteam, und wir reden gerade mit einer Reihe von Studios darüber, wie das bei ihnen mit den Kursen läuft, also ganz praktisch, im Alltag. Es gibt keine richtigen oder falschen Antworten, und ich will Ihnen auch nichts verkaufen. Mich interessiert einfach, wie Sie es machen.
P: Na, dann fragen Sie mal.
I: Vielleicht fangen wir ganz vorne an. Erzählen Sie mir ein bisschen von der Werkstatt. Wie lange gibt es Tonfeld schon, und wie sieht es bei Ihnen aus?
P: Also Tonfeld gibt es seit, warten Sie, 2019. Im Frühjahr 2019 hab ich den Mietvertrag unterschrieben. Davor war ich zwölf Jahre in einer Gemeinschaftswerkstatt in Connewitz, da hatten wir zu fünft einen Ofen, und irgendwann, na ja, fünf Leute und ein Ofen, das geht eine Weile gut und dann nicht mehr. Und dann hab ich hier in Plagwitz diesen Raum gefunden. Das ist ein Hinterhof, vorne ist ein Wohnhaus, dann geht man durch die Durchfahrt, und hinten quer steht so ein altes Werkstattgebäude, da war früher mal eine Schlosserei drin. Erdgeschoss, ungefähr neunzig Quadratmeter. Vorne die Theke und die Regale mit den Sachen zum Verkaufen, dann der große Raum mit den Scheiben, acht Stück, und hinten in dem kleinen Raum steht der Ofen. Und dann gibt es noch so eine Art Abstellkammer, da sind die Glasuren drin und der Ton.
I: Acht Scheiben. Und das machen Sie alles alleine?
P: Im Wesentlichen ja. Ich hab die Friederike, die kommt zweimal die Woche, dienstags und samstags, die macht mit mir die Kindergeburtstage und räumt den Ofen mit ein und aus. Die studiert eigentlich an der Burg in Halle, Keramik, also die kann das. Aber die Kurse geb ich selber.
I: Und was für Kurse sind das? Können Sie mir mal so eine ganz normale Woche beschreiben, von Montag bis Sonntag?
P: Also montags ist zu, wie gesagt. Dienstag- und Donnerstagabend sind die Drehkurse, jeweils achtzehn Uhr bis halb neun. Mittwochabend ist Aufbaukurs, also ohne Scheibe, Platten, Wülste, das Ganze, da können auch zehn Leute kommen, weil die ja am großen Tisch sitzen. Freitags ist offene Werkstatt für die, die schon mal einen Kurs gemacht haben. Und Samstag, Sonntag sind die Kindergeburtstage und ab und zu ein Schnupperkurs. Der Schnupperkurs ist ein einzelner Vormittag, drei Stunden, fünfunddreißig Euro, für Leute, die erst mal gucken wollen, ob das was für sie ist. Die Drehkurse laufen in Blöcken, immer acht Abende. Das sind zweihundertvierundzwanzig Euro für den Block, also achtundzwanzig pro Abend, Ton und Brennen ist da drin. Nur wer ganz große Sachen macht, zahlt extra.
I: Okay. Und gebucht wird das alles über Kilnside?
P: Seit Februar, ja. Davor hatte ich ein Formular auf der Webseite und einen Ordner mit Zetteln, ach, fragen Sie nicht. Jetzt gibt es auf der Seite den Knopf, da kommt man zu Kilnseit, sucht sich den Kurs aus und bezahlt. Also die meisten. Ich hab auch ein paar Ältere, die rufen lieber an oder kommen vorbei, und dann trag ich die selber ein.
I: Wie viele sind das ungefähr, die Sie selber eintragen?
P: Pro Block vielleicht fünf, sechs. Die Frau Schubert zum Beispiel, die ist zweiundachtzig, die kommt mit dem Rad, legt mir das Geld im Briefumschlag auf die Theke und sagt, Mädchen, schreib mich auf. Die krieg ich nicht mehr ins Internet. Muss ich auch nicht.
I: Mhm. Und wer kommt da so zu Ihnen in die Drehkurse? Also was sind das für Leute?
P: Gemischt. Viele so Ende zwanzig bis Mitte vierzig, die den ganzen Tag am Rechner sitzen und abends was mit den Händen machen wollen. Dann ein paar Rentnerinnen, das sind die Treuesten. Und seit zwei, drei Jahren unheimlich viele, die das irgendwo im Internet gesehen haben, in so kurzen Filmchen, und denken, nach einem Abend dreht man eine Vase. [lacht] Dreht man nicht.
I: Erzählen Sie mal vom letzten Mal, als ein Kurs voll war und trotzdem noch jemand rein wollte.
P: Das war letzten Donnerstag. Der Drehkurs um achtzehn Uhr, der ist seit September voll, acht Plätze. Und dann hat am Mittwochabend eine Teilnehmerin abgesagt, die war krank.
I: Und was haben Sie dann gemacht?
P: Na, in die Gruppe geschrieben. Wir haben so eine WhatsApp-Gruppe, die heißt Nachrücker Tonfeld. Da sind inzwischen achtundfünfzig Leute drin. Und da schreib ich rein: Platz frei, Donnerstag achtzehn Uhr, Drehen. Und wer zuerst schreibt, kriegt den Platz.
I: Wie schnell geht das?
P: Zehn Minuten. Manchmal zwei. Am Mittwoch war es, glaub ich, nach vier Minuten weg.
I: Und wie kommt man in die Gruppe rein?
P: Vorne an der Theke liegt ein Heft. Wenn jemand fragt und es ist voll, schreibt er Namen und Nummer ins Heft, und sonntags füg ich die dann zur Gruppe hinzu. Also wenn ich dran denke.
I: Und die Person, die nachrückt, wie bucht die dann?
P: Gar nicht. Die kommt einfach und zahlt bei mir, bar oder PayPal. Achtundzwanzig Euro.
I: Das heißt, in Kilnside …
P: In Kilnside steht dann noch die Person drin, die abgesagt hat. Ja. Ich weiß. [lacht] Die kriegt dann auch noch die Erinnerungsmail für einen Kurs, wo sie gar nicht hingeht. Das müsste ich eigentlich umtragen, aber ehrlich, am Mittwochabend um zehn mach ich das nicht mehr.
I: Verstehe. Und, ähm, wenn das dann so stehen bleibt, also die falsche Person in der Liste, merken Sie das später noch irgendwo, oder ist das dann einfach erledigt?
P: Erledigt ist es nicht. Am Monatsende mach ich die Abrechnung für die Steuerberaterin, und da hab ich dann in der Kasse achtundzwanzig Euro bar, zu denen es keine Buchung gibt. Dann schreib ich von Hand einen Zettel dazu. Und die Anwesenheitsliste, die ich mir donnerstags ausdrucke, stimmt eben auch nicht, da streich ich durch und schreib den neuen Namen drüber. Es ist halt so ein Kleinkram, der sich läppert.
I: Mhm. Sie drucken die Liste aus?
P: Ich druck die aus, ja. Ich hab an der Scheibe nasse Hände, ich fass da kein Tablet an. Die hängt an der Pinnwand neben der Tür, und wer kommt, kriegt einen Haken.
I: Okay. Das ist interessant, weil, also, wir haben ja eigentlich diese Check-in-Funktion, die genau dafür …
P: Ja, die heißt bei mir auch Check-in. Auf Englisch. Das ist auch so ein Thema.
I: Erzählen Sie.
P: Na ja, ich hab im Februar umgestellt, und da hieß es, die Oberfläche gibt es auf Deutsch. Gibt es auch. Zur Hälfte. Also der Kalender ist deutsch, die Kursübersicht ist deutsch, aber dann klick ich auf einen Kurs, und da steht Attendees. Und daneben steht Waivers, da musste ich erst mal nachgucken, was das überhaupt sein soll. Und wenn ich jemanden umbuchen will, heißt der Knopf Reschedule. Ich kann Englisch, das nicht das Problem. Aber die Frederike hat mich am Anfang dreimal angerufen, wo sie denn jetzt draufdrücken soll. Und was mich wirklich ärgert, ist die Bestätigungsmail an die Kunden. Die ist oben deutsch, vielen Dank für Ihre Buchung, und unten drunter kommt dann so ein grauer Kasten, Manage your booking, auf Englisch. Und ich hab Kundinnen, die sind siebzig, die rufen mich an und fragen, ob das Betrug ist. Und das Datum steht manchmal mit dem Monat vorne, also aus dem elften Dritten wird der dritte Elfte, und da ist mir im März tatsächlich eine Frau nicht gekommen, weil sie dachte, der Kurs wäre erst im November.
I: Oh. Das tut mir leid, das ist natürlich, ähm, das sollte so nicht sein.
P: Ich hab das dem Support geschrieben. Im März. Da kam eine sehr freundliche Antwort. Auf Englisch.
I: Okay, das nehme ich mit. Das ist berechtigt. Ich schreib mir das auf, das mit dem Datum vor allem, das hör ich so zum ersten Mal. Darf ich trotzdem noch mal zurück zu den Kursen? Wenn jemand einen Block bucht, also acht Abende, und dann an einem Abend nicht kann. Wie ist da bei Ihnen die Regel?
P: Die Regel ist: Wer bis zum Vorabend absagt, also vierundzwanzig Stunden vorher, kriegt den Abend gutgeschrieben, auf den nächsten Block. Wer später absagt oder gar nicht kommt, da ist der Abend weg. Das steht in den Teilnahmebedingungen, das steht auf der Webseite, und es gibt trotzdem jedes Mal Diskussionen.
I: Was für Diskussionen?
P: Na, das Kind war krank, der Zug ist ausgefallen, der Chef hat einen nicht gehen lassen. Alles nachvollziehbar. Aber ich hab den Ton hingestellt, ich hab die Scheibe frei gehalten, ich steh da. Ich bin am Anfang immer weich geworden, und dann hat sich das rumgesprochen, dass man bei der Baumgartl nur lieb fragen muss. Seit letztem Jahr bin ich da härter. Einmal im Block drück ich ein Auge zu, und das war's.
I: Und kommt es oft vor, dass Leute einfach gar nicht erscheinen, also ohne sich überhaupt zu melden?
P: Im Drehkurs selten. Die haben ja bezahlt, zweihundertvierundzwanzig Euro, da kommt man. Bei den Schnupperkursen eher, die kosten ja nur die fünfunddreißig, das ist für manche wohl so ein Betrag, bei dem man sonntags früh auch mal liegen bleibt. Da fehlt öfter einer.
I: Und wie bezahlen die Leute normalerweise? Läuft das alles über die Buchung, oder haben Sie da auch noch andere Wege?
P: Das meiste über die Buchung. Karte oder Lastschrift. Dann hab ich die, die sagen, sie geben ihre Kontodaten nicht ins Internet, die überweisen, und dann sitz ich da und gleiche das mit dem Kontoauszug ab. Und ein paar zahlen bar an der Theke, wenn sie sich anmelden, das trag ich dann als, wie heißt das bei Ihnen, als manuelle Zahlung ein. Das geht ganz gut, muss ich sagen. Das war mit meinem alten Formular die Hölle.
I: Schön, dass auch mal was geht.
P: Ja, doch, ich will nicht nur meckern. Der Kalender ist gut. Dass die Leute am Tag vorher ihre Erinnerung kriegen, das ist Gold wert, seitdem ruft mich keiner mehr an und fragt, wann war das noch mal. Moment, Entschuldigung, da ist jemand am Tor. [Pause] Das ist die Spedition. Darf ich kurz? Zwei Minuten.
I: Ja klar, gehen Sie nur.
P: [unverständlich] nein, hinten rum bitte, durch die Durchfahrt, nicht über den Rasen. Ja. Danke. So. Bin wieder da. Das war der Ton. Endlich.
I: Endlich?
P: Ach, das ist eine Geschichte. Ich bestell meinen Ton bei einem Händler im Westerwald, immer demselben, seit Jahren. Steinzeugton, fein schamottiert, eine Palette alle drei Monate ungefähr. Und diesmal hab ich Anfang Oktober bestellt, und es kam nichts. Zwei Wochen nichts. Ich ruf an, da heißt es, die Palette steht fertig, aber der Spediteur hat keinen Fahrer. Dann hieß es, sie geht Montag raus. Dann stand sie in einem Lager bei Erfurt und kam da nicht weiter. Fünf Wochen insgesamt. Und ich hatte noch, ich glaub, sechs Hubel hinten liegen, das ist nichts, das reicht für anderthalb Abende. Ich hab mir dann von der Kollegin Hohlfeld in Lindenau was geliehen, die hat aber einen anderen Ton, der ist dunkler, der schwindet auch anders. Und jetzt hab ich im Regal zwei Sorten Scherben stehen, und keiner weiß mehr, was was ist. Die Leute sollen ihre Initialen unten reinritzen, und die Hälfte vergisst es. Das wird beim Glasieren ein Spaß.
I: Weil die Glasur auf dem anderen Ton anders rauskommt?
P: Ganz anders. Mein Seladon wird auf dem dunklen Ton so ein Schlammgrün. Manche finden das schön. Die meisten nicht.
I: Okay. Und die Kollegin, Frau Holfeld, hat die auch ein Studio mit Kursen? Ich frag nur, weil wir ja noch Leute suchen, mit denen wir reden können.
P: Die hat eine kleine Werkstatt, die macht aber keine Kurse, die verkauft nur. Die kann Ihnen zu Buchungen nichts sagen.
I: Alles klar. Ähm, Sie haben vorhin die Kindergeburtstage erwähnt. Wie laufen die, auch über die normale Buchung?
P: Die laufen über Anfrage. Die Eltern schreiben eine Mail oder rufen an, wir machen einen Termin aus, und dann leg ich den in Kilnside als privaten Termin an, damit mir da keiner einen Schnupperkurs drüberbucht. Das ist immer Samstag oder Sonntag, zwei Stunden, bis zu zehn Kinder, hundertachtzig Euro pauschal. Die bauen was aus Platten, ein Tier oder eine Schale, und in der Woche drauf glasieren wir das, die Friederike und ich, und die Eltern holen es ab. Früher durften die Kinder selber glasieren. Das mach ich nicht mehr. Wegen Glitzer. [lacht] Es gibt so eine Effektglasur, die hat Kristalle drin, die nennen die Kinder Glitzerglasur, und die wollen alle nur die. Und die läuft. Die läuft im Brand runter wie Honig. Wenn ein Achtjähriger die fingerdick draufmacht, dann klebt mir das Einhorn auf der Ofenplatte fest, und ich kann die Platte wegschmeißen. So eine Platte kostet sechzig Euro. Im Mai hatte ich einen Geburtstag, da waren danach drei Platten hin. Seitdem glasieren wir. Die Kinder dürfen sich die Farbe aussuchen, und gut.
I: Das heißt, der Geburtstag hat Sie dann im Grunde Geld gekostet.
P: An dem hab ich genau null verdient, ja. Hundertachtzig rein, hundertachtzig für Platten raus. Und ein Vormittag mit dem Meißel am Ofen.
I: Apropos Ofen. Wie ist das bei Ihnen mit dem Brennen, kommen Sie da hinterher bei den ganzen Kursen?
P: Knapp. Ich hab einen Ofen, zweihundert Liter, elektrisch. Der läuft im Schnitt dreimal die Woche, einmal Schrübrand, zweimal Glasur, vor Weihnachten jeden Tag. Und das Problem ist nicht der Ofen, das Problem sind die Nachbarn. Also, der Ofen steht hinten im kleinen Raum, und der hat eine Abluft, die geht durch die Wand raus in den Hof. Und beim Schrühen, so zwischen zwei- und fünfhundert Grad, da riecht das. Das ist nicht giftig, das ist das Organische im Ton, das verbrennt, aber es riecht eben, so ein bisschen nach, na ja, nach angekokeltem Papier. Und über mir im Vorderhaus wohnt seit letztem Jahr ein Ehepaar, die sind neu hergezogen, sehr nette Leute eigentlich, aber die haben das Schlafzimmer zum Hof. Und die haben sich bei der Hausverwaltung beschwert. Schriftlich. Mit Fotos von meinem Abluftrohr.
I: Oh je.
P: Ja. Und dann kam ein Brief von der Verwaltung, ich möge doch bitte nachts nicht brennen. Nun brenn ich aber nachts, weil der Strom da billiger ist und weil ich tagsüber die Leute im Raum hab und der Ofen ja auch Wärme abgibt, im Sommer halten Sie das hier drin sonst nicht aus. Jetzt hab ich es so gelöst, dass der Ofen erst um vier Uhr früh anfängt. Dann ist die Stinkphase so um acht durch, wenn die sowieso auf Arbeit sind. Seitdem ist Ruhe. Ich hab denen im Advent auch eine Schale vor die Tür gestellt, mit einer Karte, so als Friedensangebot. Die steht jetzt bei denen im Flur, das seh ich durchs Fenster. Aber ich warte auf den nächsten Brief.
I: Und das Programm stellen Sie abends ein, und dann läuft das morgens von selbst los?
P: Der hat eine Zeitschaltung, ja. Wenn ich dran denke, sie einzustellen. Einmal hab ich es vergessen, da stand ich um sieben hier, der Ofen war kalt, und ich hatte zwölf Leuten versprochen, dass ihre Sachen Freitag fertig sind.
I: Mhm. Wie ist überhaupt das Verhältnis zur Hausverwaltung, wenn ich fragen darf? Sie sagten, Mietvertrag seit 2019, das ist ja in Plagwitz inzwischen eine andere Welt, was man so hört.
P: Seit 2019, und der läuft nächstes Jahr im April aus. Und da hab ich ehrlich gesagt Bauchschmerzen. Als ich hier angefangen hab, wollte in diesen Hof keiner. Das war alles ein bisschen runtergekommen, vorne war ein Gemüseladen und ein Laden für Angelbedarf. Ich zahl sieben Euro fünfzig kalt auf den Quadratmeter, das ist für hier heute geschenkt. Der Angelladen ist jetzt eine Kaffeerösterei, und daneben ist ein Büro für, ich weiß nicht, irgendwas mit Software. Und die Verwaltung hat mir schon durch die Blume gesagt, dass sie bei der Verlängerung an eine Anpassung denken. Ich hab gehört, die Rösterei zahlt vierzehn. Wenn die mir vierzehn sagen, dann sind das im Monat fast sechshundert Euro mehr, und die muss ich erst mal reinholen. Das sind, rechnen Sie mal, das sind über zwanzig Kursabende. Jeden Monat.
I: Das ist viel. Haben Sie da schon mit denen gesprochen, oder ist das bisher nur so ein Gefühl?
P: Ich hab um einen Termin gebeten. Im Januar. Vorher will ich das nicht im Kopf haben, vorher ist Weihnachtsmarkt.
I: Da kommen wir gleich noch hin, das interessiert mich auch. Ähm, vorher noch mal kurz zu Ihren Stammleuten. Sie sagten, die Rentnerinnen sind die Treuesten. Wie viele von den Leuten in den Drehkursen machen denn einen Block nach dem anderen?
P: Donnerstags mehr als die Hälfte. Da gibt es welche, die sind seit drei Jahren da. Die brauchen mich eigentlich gar nicht mehr, die wollen eine Scheibe und ihre Ruhe und dass ich einmal am Abend draufgucke. Dienstags ist mehr Wechsel, das sind eher die Anfänger.
I: Und sind das dann auch die Leute, die in dieser WhatsApp-Gruppe sind, oder sind das ganz andere?
P: Teils, teils. In der Gruppe sind viele, die mal einen Schnupperkurs gemacht haben und auf einen festen Platz hoffen. Und ein paar vom Dienstag, die gern öfter kämen. Das ist ja an sich eine nette Truppe.
I: An sich?
P: Was mich an der Gruppe stört, wenn ich ehrlich bin: Es sind immer dieselben drei, vier, die am schnellsten tippen. Der Herr Okonkwo, die Jule, und dann noch zwei Studentinnen. Die haben das Handy immer in der Hand.
I: Und die anderen?
P: Die anderen ärgern sich. Frau Lindner zum Beispiel, die ist Krankenschwester, die arbeitet im Schichtdienst. Die steht seit dem Frühjahr im Heft. Und die hat mir im Oktober gesagt, sie guckt nach der Schicht aufs Handy, und da ist der Platz seit drei Stunden weg. Jedes Mal. Die hat gesagt, sie tritt aus der Gruppe aus, das frustriert sie nur.
I: Ist sie ausgetreten?
P: Ja. Letzte Woche. Und das tut mir leid, weil die wartet wirklich am längsten von allen.
I: Mhm. [Pause] Ja. Danke, dass Sie das so offen erzählen. Ähm, ich würde jetzt, wenn es Ihnen recht ist, zu dem Weihnachtsmarkt springen, weil Sie den jetzt schon zweimal erwähnt haben und ich gern verstehen würde, was das für Ihr Jahr bedeutet.
P: Ja, der Weihnachtsmarkt. Also nicht der große in der Innenstadt, da kriegen Sie als kleine Werkstatt keinen Stand, und wenn, dann zahlen Sie sich dumm und dämlich. Ich bin auf einem kleineren, hier im Westen, an zwei Adventswochenenden. Das ist ein Markt nur mit Handwerk, da gibt es eine Jury, da muss man sich im Sommer bewerben, mit Fotos und allem. Ich mach das zum fünften Mal. Ich steh da zwischen einem Drechsler und einer Frau, die Seife macht. Der Stand kostet zweihundertvierzig für beide Wochenenden, und ich nehm, na, in einem guten Jahr dreitausend ein. Das ist für mich der Dezember. Im Dezember fangen ja keine neuen Blöcke an, die Kurse hören Mitte des Monats auf, und dann lebe ich vom Markt und von den Gutscheinen.
I: Was geht denn da am besten, am Stand?
P: Becher. Immer Becher. Ich könnte die schönste Vase der Welt hinstellen, die Leute nehmen sie in die Hand, sagen oh, stellen sie wieder hin und kaufen einen Becher für zweiundzwanzig Euro. Und kleine Schalen, so für Schmuck oder Oliven. Und seit zwei Jahren diese Räucherhäuschen, das hab ich mir von einer Kollegin im Erzgebirge abgeguckt. Kleine Häuser aus Ton, hinten kommt ein Räucherkegel rein, und dann qualmt es aus dem Schornstein. Davon hab ich letztes Jahr sechzig gemacht, die waren am ersten Sonntag weg.
I: Sechzig Stück. Und die machen Sie alle selber, neben den Kursen her?
P: Wann denn sonst. Montags. Deswegen steh ich ja heute hier. Und nachts. Im November seh ich meinen Mann nur beim Frühstück.
I: Was macht Ihr Mann beruflich, wenn ich fragen darf?
P: Der ist Elektriker. Was praktisch ist, wegen dem Ofen.
I: Das glaub ich.
P: Der hat mir die Zeitschaltung eingebaut. Und den Starkstrom hier hinten gelegt, 2019, sonst hätte ich mir die Werkstatt gar nicht leisten können. Der Kostenvoranschlag von der Firma damals war viertausend Euro. Bernd hat es an zwei Wochenenden gemacht, für einen Kasten Bier und, na ja, lebenslang Becher.
I: Und die Gutscheine, die Sie gerade erwähnt haben, verkaufen Sie die auch am Stand, oder nur online?
P: Am Stand und über die Webseite. Am Stand sind das so Karten, die hab ich drucken lassen, da schreib ich den Betrag von Hand drauf. Und die muss ich hinterher in Kilnside einzeln anlegen, damit die Leute den Code einlösen können. Letztes Jahr waren das einundvierzig Stück, da saß ich am zweiten Weihnachtsfeiertag am Küchentisch und hab Codes abgetippt. Das wäre zum Beispiel was, wo ich sage, das könnte einfacher gehen.
I: Also dass Sie mehrere Gutscheine auf einmal anlegen können, in einem Rutsch.
P: Oder dass ich eine Datei hochlade. Irgendwas. Einundvierzigmal dasselbe Formular, und der Knopf zum Speichern heißt Issue voucher. Da hab ich beim ersten Mal gedacht, es gibt ein Problem. Issue.
I: [lacht] Ja, das ist, ähm, unglücklich übersetzt beziehungsweise eben gar nicht übersetzt. Verstehe. Das kommt auf meine Liste.
P: Moment. Was? [gleichzeitig] Die Eimer mit der Transparenten stehen unter der Spüle, Bernd, nicht im Regal. Unter der Spüle. Ja. Entschuldigung, mein Mann hilft mir heute beim Anrühren.
I: Kein Problem. Ich hab auch nur noch ein paar Sachen. Die offene Werkstatt am Freitag, wie funktioniert die? Muss man sich da auch anmelden?
P: Nein, da kommt man einfach. Es gibt eine Zehnerkarte, hundertzwanzig Euro, und ich knipse ab. Wirklich mit der Zange, wie früher im Schwimmbad. Brennen geht da extra, nach Gewicht, ich hab eine Küchenwaage an der Theke. Freitags sind meistens so fünf, sechs Leute da, die arbeiten an ihren eigenen Sachen, und ich mach nebenher den Ofen. Das ist mein liebster Tag, ehrlich gesagt. Da will keiner was erklärt haben.
I: Und die Zehnerkarten, laufen die über die Buchung oder sind die aus Papier?
P: Papier. Ich hab es mit dem Guthaben in Kilnside versucht, das heißt bei Ihnen Credits, glaub ich. Aber dann müsste ich ja freitags jeden einchecken, und da sind wir wieder bei den nassen Händen. Die Karte steckt bei den Leuten im Portemonnaie, das funktioniert seit 2019.
I: Und der Aufbaukurs am Mittwoch, ist der vom Organisatorischen her anders als die Drehkurse, oder läuft das genauso?
P: Der ist einfacher. Da muss ich hinterher keine acht Scheiben putzen, das ist schon mal eine halbe Stunde. Dafür hab ich das Trocknen am Hals. Platten müssen langsam trocknen, sonst verziehen die sich, also liegt bei mir das halbe Regal unter Folie, und die Leute müssten eigentlich nach zwei Tagen kommen und ihre Sachen wenden. Macht natürlich keiner. Also wende ich. Donnerstag früh, bevor ich irgendwas anderes mache, geh ich einmal durchs Regal und dreh dreißig Platten um.
I: Okay. Und finden die Leute Sie eigentlich gut, so im Hinterhof? Also die, die zum ersten Mal kommen.
P: Nein. Das ist ein Dauerthema. In der Bestätigungsmail steht nur die Straße und die Hausnummer, und die Hausnummer ist das Vorderhaus. Dann stehen die am ersten Abend vorne vor der Haustür und klingeln irgendwo. Raten Sie mal, bei wem.
I: Bei dem Ehepaar mit dem Schlafzimmer.
P: Bei genau denen. Ich hab jetzt in jede Kursbeschreibung oben reingeschrieben, durch die Durchfahrt, hinten links, grüne Tür. Und ein Schild an die Durchfahrt gehängt. Das Schild hat die Verwaltung wieder abgemacht, weil es nicht genehmigt war. Jetzt klebt da ein Zettel in einer Klarsichthülle, der hält bis zum nächsten Regen.
I: Das heißt, eine eigene Zeile für die Wegbeschreibung in der Mail würde Ihnen helfen.
P: Das würde mir sehr helfen. Und den Nachbarn auch.
I: Verstehe. Wenn Sie mal an die letzten vier Wochen denken: Wo ist bei der ganzen Organisation, also nicht beim Töpfern, sondern beim Drumherum, die meiste Zeit hingegangen?
P: Sonntagabend. Das ist mein Büroabend. Da sitz ich mit dem Laptop in der Küche, gleiche die Überweisungen ab, beantworte die Mails von der Woche, mach die Geburtstagsanfragen, und dann nehm ich das Heft von der Theke mit nach Hause und tipp die Nummern ins Handy. Das sind so zwei, drei Stunden. Mein Mann sagt, ich soll mir dafür jemanden holen. Aber wen denn, für drei Stunden am Sonntag.
I: Und unter der Woche, gibt es da was, das Sie regelmäßig aufhält?
P: Das Telefon. Die Leute rufen an, während ich im Kurs stehe, und dann ruf ich abends um neun zurück, und dann geht keiner mehr ran. Ich hab jetzt eine Ansage drauf, bitte schreiben Sie eine Mail. Die Hälfte spricht trotzdem aufs Band.
I: Gut. Frau Baumgartl, ich guck gerade auf die Uhr, wir sind schon über der Zeit, die ich Ihnen versprochen hatte. Zwei Sachen noch zum Schluss. Erstens: Fällt Ihnen jemand ein, mit dem ich auch noch reden sollte? Andere Werkstätten, die Kurse geben, gern auch welche, die es ganz anders machen als Sie.
P: Da gibt es in Halle eine, die Petzold, die hat eine große Werkstatt in einer alten Brauerei, mit drei Kursleiterinnen. Die ist auch bei Ihnen, die hat mir das damals überhaupt empfohlen. Und in Dresden in der Neustadt gibt es einen jungen Mann, der macht nur Wochenendkurse, den Namen müsste ich raussuchen. Ich schick Ihnen das.
I: Das wäre toll. Petzold in Halle, schreib ich mir auf. Und zweitens: Darf ich mich noch mal melden, falls mir beim Durchhören was unklar ist?
P: Per Mail, ja. Nicht anrufen. Sie wissen ja jetzt, warum.
I: Per Mail, versprochen. Dann vielen, vielen Dank für die Zeit und für die Offenheit, das hat mir wirklich geholfen. Und viel Erfolg auf dem Markt.
P: Danke. Und sagen Sie Ihren Leuten das mit dem Datum.
I: Mach ich. Als Erstes. Ich stoppe dann jetzt die Aufnahme. Tschüss, Frau Baumgartl.
P: Tschüss, Herr Eberle.
RAW

stamp 2026-11-17_greenware-collective.txt "Greenware Collective" "Tue 17 Nov 2026, 16:02" "Tamsin Okoro" "Lou Farrant" en <<'RAW'
I: Hello? Lou?
P: Hi. Hi, can you [inaudible] me?
I: I can hear you, you're breaking up a little bit. Is it okay if I record?
P: Yeah, that's fine. Sorry, the wifi in the studio is [inaudible]. I'm stood by the door.
I: No problem. So I'm Tamsin, from the product team at Kilnside. I'm talking to studio owners about how classes run day to day, real examples really. Could you start by telling me a bit about the collective?
P: Sure. So there's five of us, we share the [inaudible] and we each run our own classes out of it. I do the Monday and the [inaudible]. And bookings all go through the one Kiln side account, which is, um, that's a whole [inaudible].
I: Sorry, you cut out there. The bookings all go through one account?
P: One account, yeah. So when mine's full and [inaudible] has space we sort of [inaudible] the list and then
I: Lou? I've lost you. Lou, can you hear me?
P: [inaudible] back in. Is that any [inaudible]
I: It's still very broken. Shall I try ringing you on the
RAW

stamp 2026-11-18_wedge-and-wire.txt "Wedge & Wire" "Wed 18 Nov 2026, 11:47" "Tamsin Okoro" "Callista Mwangi" en <<'RAW'
I: Okay, I think that's us recording. Can you see the little red dot on your side?
P: I can, yeah. Top left.
I: Great. So just to say it out loud, I'm recording this so I don't have to scribble while you talk. It only goes to me and a couple of people on the product team, it's not going anywhere public. Is that all right with you?
P: That's fine. Go for it.
I: Lovely. And thank you for doing this on a Wednesday, I know from your timetable that's a teaching day.
P: It's a half teaching day. I've got the afternoon hand-building at one, so I'm yours till about quarter to. And if I look at my phone it's not rudeness, it's Sorrel, she's driving back from the clay supplier and she said she'd ring if there was a problem.
I: No problem at all. Where's the supplier?
P: Stoke. Well, just outside. We used to get everything delivered but, um, that's a whole story. I'll bore you with it later if you want.
I: [laughs] I might hold you to that. So, to start, and I know I've seen the website, but can you just describe the studio for me? Like if I walked in the front door on a normal day, what am I looking at, who's there.
P: Right. So we're on the second floor of an old mill, Holbeck way, south of the river. You come up in a goods lift that everybody's scared of, or you take the stairs. And then it's two rooms off a corridor. On your left is the wheel room, which is ten wheels, two rows of five, with a big sink at the end. On your right is the hand-building room, that's four big tables, twelve seats. And at the back there's the kiln room and the glaze area, which is really a cupboard with ambitions. Two kilns in there. And my office is a desk in the corridor, which is why you can hear the lift.
I: I can, actually. And when you say we, who works there?
P: Three of us teach. Me, Ibrahim and Sorrel. Ibrahim's the thrower, he does nearly all the wheel courses. Sorrel does hand-building and she does the glaze side, so she mixes everything, she loads the kilns. I teach a bit of both and I do everything that isn't teaching. So bookings, emails, the money, ordering, the rota. I'd say I'm sixty percent office now, which is not why I started a pottery, but there you go.
I: How long has it been going?
P: Six years in March. Two years on Kilnside. Before that it was a paper diary and bank transfers and me chasing people, which, never again.
I: And what does a normal week of classes look like? Just talk me through it day by day if that's easiest.
P: So the backbone is the six-week courses. Monday we're shut, that's the firing and cleaning day. Tuesday evening is intermediates on the wheel, that's Ibrahim, and hand-building in the other room, that's Sorrel. Wednesday there's the daytime hand-building at one, which is me, that's mostly retired people and a few who work shifts, it's a lovely group. Wednesday evening is what we call improvers, which is sort of between beginners and intermediates, because people finish beginners and they're not ready, they still can't centre every time. Thursday is beginners on the wheel at six. That's the one everyone wants. Friday we don't do courses, Friday is corporate, team sessions, when we've got them. And then Saturday morning is a one-off taster, two and a half hours, and Saturday afternoon is open studio for people who've done a course and want to come in and practise. Sunday, Sorrel does a glazing session once a month. I think that's everything. Oh, and the courses run six weeks on with a week off in between, so there's five or six starts a year depending on where Christmas falls.
I: Okay. That's a lot for three people.
P: It is a lot for three people.
I: And prices, roughly?
P: Wheel courses are a hundred and seventy for the six weeks. Hand-building's a hundred and forty-five. That includes clay and firing, within reason, six pieces. The taster's forty-eight. Everybody pays up front through Kiln side, the whole lot. I don't do instalments any more.
I: Why's that?
P: Because the second payment never comes. [laughs] Not never. But I had a spell, the first year, of doing half now, half in week three. And by week three one in five had forgotten, and then you're stood in a class asking a grown adult for seventy pounds in front of the others. So. Up front.
I: Right. And the wheel courses are ten, so that's capped by the number of wheels.
P: Ten. Hand-building's twelve. I could physically get fourteen chairs round those tables but Sorrel can't get round fourteen people in two hours, so twelve.
I: And how do they fill, generally, across the timetable? Is it even, or.
P: It depends massively which one. Beginners on a Thursday goes weeks ahead. Improvers is slower. The daytime one bumps along at eight or nine, same people re-booking. Intermediates usually gets there in the end but it's the last few days.
I: Okay. So let's stay with the Thursday one, because you said it's the one everyone wants.
I: When the Thursday beginners filled in September, what did you actually do?
P: So the page says full. And then the emails start, because people don't believe the page. Is it really full, can you squeeze one more. And every one of those I drag into a label in Gmail. It's called Full, asked. That's all it is, a label.
I: And then?
P: And then I count. If a course gets to six in that label, I open a second section. That's my rule, six, because six covers the teacher and the clay and a bit over. Under six I'm paying Ibrahim to teach an empty room.
I: Has that happened, opening a second one?
P: Twice this year. Thursday beginners both times, March and September. September I had seven in the label by the Monday, I put up a second Thursday at eight o'clock, emailed the seven, and that went to nine out of ten inside a week. Because once it's up, other people find it as well.
I: And when it doesn't reach six?
P: Saved reply. Sorry, it's full, here's when the next one starts. And they stay in the label in case.
I: Okay. That's really clear, thank you. Um, can I ask about the booking side more generally, so not the full ones, just the ordinary case. When somebody books a course in the normal way, they go on the site, they pick a Thursday or whatever, what actually happens on your end? Do you see it, do you have to do anything?
P: Nothing, ideally. That's the point of paying you lot. [laughs] They book, they pay, they get the confirmation with the what to bring. Short nails, old clothes, a towel. I get a notification, which I've mostly muted because in a start week it's forty a day. And then the Monday before a course starts I print the register. I know, I know. But Ibrahim wants paper. He doesn't want a tablet near the wheels and he's right, we killed one.
I: You killed a tablet.
P: Slip. It got splashed and somebody wiped it with a sponge full of slurry. Kindly. Trying to help. It's in a drawer.
I: And the register, is that just names, or is there other stuff you need on there?
P: Names, and whether they're left-handed, because the wheel spins the other way for some people and Ibrahim likes to know before he starts. I ask that on the booking form. It's the only question I ask.
I: And, sorry, this is slightly off my list, but how do people find you in the first place? Like the beginners, the ones who've never touched clay, where do they come from?
P: Three places. Instagram, which Sorrel does because I can't bear it. Then gift vouchers, somebody gets a taster for their birthday and then they're hooked and they book the six weeks. And then just the building. There's about forty other businesses in this mill, there's a brewery downstairs, there's architects, and people walk past the door on their way to the lift and they smell the, um, I don't know what it is they smell. Wet clay. And they stick their head in. I've never paid for an advert. I did a leaflet once, I've still got nine hundred of them.
I: Mm. You mentioned Fridays are corporate. How do those get booked? Is that through Kilnside as well, or is that a separate thing?
P: No. And that's a bugbear, actually. So corporate is, a company emails, usually somebody's assistant or whoever's been lumbered with organising the away day. Can you do fourteen people on the twentieth. And I say yes, it's this much a head, minimum ten. And then it goes quiet for a fortnight. And then they come back and it's eleven people, no, it's sixteen, can two of them be vegetarian, and I'm thinking, it's clay, there is no lunch. And then the bit that kills me is the invoice. Because they can't pay by card on a booking page like a normal person. They need an invoice with a purchase order number on it, and they need me set up as a supplier on their system, which is a form, and the form wants a certificate of insurance and my bank details on headed paper. I don't have headed paper. I made some. And then they pay in thirty days. Sixty, once. There was a law firm in the summer, I won't say who, lovely afternoon, eighteen of them, they made a mess and had a great time, and I got paid in October. For June.
I: Wow. So where does that sit in the system? Like, does Kilnside know that Friday exists?
P: So what I do is I block the Friday out as a private session, so nobody can book over it and so it shows up for the teachers. And the money side lives completely outside. I write the invoice in a, just a document template, and I number them by hand. It's about two a month so it's fine. If it was ten a month I'd lose my mind.
I: And is that something you'd want in the same place, or are you happy with it being —
P: I'd want to be able to send an invoice from the booking. With a box for the PO number. That's all. I don't need accounting, I've got an accountant. Sorry, one second. [inaudible] No, the white is under the bench, the bucket with the blue lid. Blue lid. Yeah. Sorry about that. That's Dena, she's one of our members, she's after the white slip.
I: No worries at all. Um, where was I. So you said the rota's yours as well, on top of everything else. How does that actually work with the three of you, who decides who teaches what?
P: It's simple until someone's away. Each course has a named teacher for the six weeks, I set that when I create the course so the students can see who they've got. And people do book by teacher, you'd be surprised. Ibrahim's got a following. There are people who've done beginners with him three times, and I'm not sure what that says about his teaching. [laughs] No, he's brilliant. The problem is holiday. Ibrahim went to see his family in August, three weeks, and that's the middle of a run. So I covered his Thursdays. But Tuesday intermediates I couldn't do, because I was already doing hand-building in the other room, because Sorrel was off for one of those same weeks, a wedding. So for one Tuesday I had to get a cover teacher in, a woman called Marguerite who used to teach at the college. And she was good. But I had to pay her more than I pay Ibrahim, don't tell him, and I had to come in on the Monday to show her where everything lives and how our wheels work, because two of them have the pedal on the wrong side. So one evening of cover cost me about a day.
I: And how do you keep track of who's off when? Is that in Kilnside somewhere or is that somewhere else?
P: A wall calendar. A paper one, in the corridor. Everyone writes their holidays on it in pen and I look at it when I'm setting up the next lot of courses. That's the rule. If it's not on the wall by the time I build the timetable, you're teaching. It's worked for six years. The only time it failed is when Sorel wrote something in pencil and it got rubbed off by somebody's coat.
I: Okay. What about Kilnside itself. If you think back over, say, the last month, what's worked for you and what's annoyed you? And be honest, I'm not going to be offended.
P: Worked. Um. The reminders, the day-before email. That cut my no-shows on the tasters a lot. I used to get two out of ten not turning up on a Saturday and now it's maybe one every other week. The gift vouchers work, December is basically vouchers. What's annoyed me. [pause] Reports.
I: Go on.
P: So I want to know three things at the end of a run of courses and I can get one of them. I can get total takings, fine. What I can't get, without clicking into every single course, is how many were on each one, as a number, side by side. One screen. Thursday beginners, this many. Improvers, this many. Daytime, this many. Because that's how I decide what to put on next time. And at the moment I sit there on the Monday with a pad of paper, going into each course and writing the number down like it's nineteen eighty. And the third thing is re-booking. I want to know, of the ten people who did beginners, how many booked anything at all afterwards. Because my whole, um, my whole model is that beginners feeds improvers, improvers feeds intermediates, intermediates feeds open studio. And I've got a feeling I lose more than half of them after beginners and I can't prove it. I can see it in the room, I know the faces. But I'd like the number.
I: Do you have a guess at it? Even a rough one, just from knowing the faces, like you say.
P: Four in ten go on. That's a guess. Ibrahim thinks it's higher, but Ibrahim remembers the ones who come back.
I: Mm. And have you asked us for that? Have you been in touch with anybody about it?
P: I filled in the feedback box. Twice. I got a very nice email.
I: Fair enough. I'll, um, I'll take that one back with me, I can't promise anything but I'll make sure the right person sees it. You mentioned the kilns earlier, the cupboard with ambitions, and I always ask about this because every studio I talk to says something different. How's that side of things at this time of year?
P: Oh, don't. So this is the thing nobody tells you when you open a pottery. The teaching isn't the bottleneck, the kiln is. Everything anybody makes has to go through twice, a bisk firing and then a glaze firing, and the glaze firing holds less because you can't stack, nothing can touch. So the big kiln does, what, sixty mugs' worth in a bisque and maybe thirty-five in a glaze. And from about the middle of November everybody suddenly wants their things back for Christmas. Every course, every taster, the members. The tasters especially, because they've made a present for their mum, and it's a wonky bowl, and it has to be glazed by the twentieth. Right now, I looked this morning, there are four full racks waiting for a glaze firing. That's about three weeks at the rate we're going. Sorrel's firing five times a fortnight, which is the most the big one will do because it needs a day and a half to cool. The little kiln's on test tiles and emergencies. So I've put a line on the confirmation email, anything made after the fifth of December will be ready in January. And people don't read it. They do not read it. I'll get the emails on the eighteenth.
I: And what happens then?
P: Sorrel stays late and I buy her dinner. Last year she unloaded on Christmas Eve morning and people collected warm pots. Which you shouldn't do. Hang on, that's my phone. [pause] It's fine, it's a text. She's got the clay. Most of it.
I: Most of it?
P: This is the story I threatened you with. So our supplier, for years they delivered on a pallet, once a month, a tonne at a time. And then they changed their driver or their depot or something, and three months running the pallet turned up short. I'd order forty bags of the buff stoneware and get thirty-four. And the paperwork says forty. So I'm on the phone going, I have counted them, there are thirty-four, and they're saying, the pallet was wrapped at our end with forty on. And you can't prove it. Once it's on my floor it's my word against theirs. The third time I had Ibrahim film the pallet coming off the lorry before the wrap came off, like a hostage video. Thirty-six. So they credited me for that one. But I thought, I can't do this every month. So now one of us drives down every six weeks in Sorrel's partner's van and counts it onto the van ourselves. It costs a day and the diesel. But I get what I pay for. Except today, apparently, they've not got the porcelain, so that'll be second trip.
I: That's a lot of effort for clay.
P: Clay's the cheap bit and it's the bit you can't run out of. I can run a class with a broken wheel. I can't run it with no clay.
I: No. That makes sense. Um, so I want to go back to the courses for a bit, if that's okay, because there was something I didn't ask when we were on it and I've been, sort of, holding it in my head. You talked me through what you do when one's full and the emails come in.
P: Yeah.
I: And if someone drops out of a full course before it starts?
P: Then I go to the label, oldest first, and I email them. One at a time. Because I can't offer the same seat to three people, can I. So I email the first one and I give them a day.
I: And how does that go?
P: Slowly. [laughs] September, Tuesday intermediates, a lady pulled out the Thursday before. I emailed the first person that afternoon, nothing. Friday, second person, she'd booked somewhere else. Third person, nothing. The fourth one I emailed on the Monday and she said yes on the Wednesday, and the course had started the night before. So that was four emails over five days and the seat stayed empty.
I: Did she take it anyway, the fourth one?
P: No. She'd missed the first week. And once they're past week two I don't even try, a seat in week three is no good to anybody, they've missed centring. So that wheel just sat there for six weeks.
I: Right. Okay. Thank you, that's useful. And just so I've got the whole picture, what's your cancellation policy, as it's actually written down? So if I'm a customer and I go looking for it, what do I see?
P: Ten days. More than ten days before the start you get everything back minus a fiver, which is the card fee, basically. Inside ten days there's no refund, but you can move to a later course, once. And once it's started, that's it. Written down, that's it. In practice, we had a midwife in the spring whose shifts got changed on her after week one, and I moved her to the next course and didn't make a thing of it. Sorrel says I'm inconsistent. I am inconsistent.
I: And do people argue with it?
P: Less than you'd think. It's on the booking page, it's in the confirmation, and I made it a tick box so they can't say they didn't see it. The ones who argue are the ones who bought it for somebody else as a present and the somebody else didn't fancy it. I had a mother-in-law in the spring who wanted the whole hundred and seventy back because her son-in-law had, quote, changed his mind about hobbies.
I: What did you do?
P: Offered her the place herself. She came. She's on improvers now.
I: That's quite good. And what about people who just don't turn up to a week, as opposed to cancelling the whole thing? I mean they've paid, they're on the register, they just don't appear.
P: Different thing. Somebody misses week three, that's their week gone. It says so on the booking page, in bold, and it's the one line people do seem to read. What Ibrahim does, if someone misses the trimming week, is he'll trim their pots for them so they've got something to glaze. Which he's not paid for. I've told him to stop and he doesn't.
I: Okay. Can I ask about the open studio people, the members? You mentioned Dena earlier. How does that part work, is it a big part of what you do or more of a side thing?
P: It's a side thing that takes up a main thing's worth of room. So open studio is Saturday afternoons and Wednesday mornings, and you can only join if you've done at least one course with us, because I'm not having somebody who's never thrown before on a wheel on their own. It's fifty-five a month. That gets you the sessions, a shelf, and a firing allowance. There are twenty-two members at the moment. And the shelves are the issue. Every member gets one shelf, eighty centimetres, with their name on. And people treat it like a storage unit. There's a man, I won't name him, lovely man, who's got eleven unglazed pots on his shelf from before the summer. They're bone dry. They've got dust on. And he won't glaze them and he won't bin them, and meanwhile the new member's got her work on a board on top of the fridge. So I've brought in a rule, anything that's been on the shelf three months without moving goes in the reclaim bucket. I announced it in October. I've not had the nerve to actually do it yet.
I: When's the three months up?
P: January. I'm going to make Sorrel do it.
I: [crosstalk] Sorry, go on.
P: No, that was it. That's the members.
I: Okay. Slightly different question. Is there anything you've been meaning to add to the timetable, something you keep saying you'll do, and haven't got round to?
P: Kids. I've been saying kids' classes for two years. Because I get asked, every Saturday taster there's a parent saying do you do anything for children, and I say not yet. And the plan, such as it is, is an after-school club on a Wednesday at four, ages eight to twelve, hand-building only, no wheels. What's stopped me. Well. All three of us would need the background checks, that's fine, that's just forms. The insurance goes up, I've had the quote and it's not terrible. The tables are adult height so I'd need stools or I'd need to saw the legs off something. But the real one is who teaches it. Sorrel has told me in so many words that she will not teach children. Ibrahim says he would, but he's a thrower and it's not throwing. So it's me. And Wednesday at four is the only gap, and I finish the one o'clock class at half three, so I'd have half an hour to turn the room round from twelve pensioners to twelve nine year olds. And then there's the kiln again. Children make a lot, very fast. Twelve children will make forty things in an hour and every one of those is precious and has to come back in one piece. And I don't know how to price it. Parents think it's a tenner. It is not a tenner.
I: So where's it got to?
P: It's on a page at the back of my diary. It's been there since last January. I've got as far as a name.
I: What's the name?
P: Mud Club. Ibrahim hates it.
I: I quite like it. Um, I'm conscious of the time, you said quarter to and I can see it's nearly that. Just before we wrap up, going back to the reports thing, because I do want to get that down properly. If you could have one screen at the end of each run of courses, what's on it?
P: One row per course. Name of the course, the teacher, how many seats, how many sold, how much it took. And then a column for how many of those people have booked something else since. That's it. Six columns. If I had that I could tell you in two minutes whether improvers is worth running on a Wednesday or whether I should move it. At the moment that's a gut decision and my gut's usually tired.
I: That's helpful. And would the teachers look at it, or just you?
P: Just me. Ebrahim would look at his own row and nothing else.
I: Okay. Two last things, then. Is there anyone else you think I should talk to? Another studio, somebody who runs classes and would have opinions.
P: There's a woman in Saltaire, Bronagh, she runs a place called Fettle. Smaller than us, one room, about six wheels. She does everything by text message and she'd tell you exactly what she thinks of everybody's software, yours included. I can send you her email.
I: Bronagh would be great, yes please. And would it be okay if I came back to you with a follow-up question or two, if something's not clear when I listen back?
P: Email's best. Not Mondays, I don't open the laptop on a Monday.
I: Not Mondays. Got it. Well, thank you, Callista, honestly, that was really useful, and I'll let you go and set up for one o'clock.
P: You're welcome. Is that it? That was painless.
I: That's it. I'll just stop the recording now.
RAW

stamp 2026-11-19_saltmarsh-pottery.txt "Saltmarsh Pottery" "Thu 19 Nov 2026, 12:34" "Tamsin Okoro" "Priya Raman" en <<'RAW'
I: Hi, is that Priya? Can you hear me okay?
P: Hi, yes. Yes, I can hear you. Sorry, I'm in the car. I'm not driving, I'm parked, it's just the only quiet place at work.
I: [laughs] No, that's fine. Thanks for making the time. Before we start, are you okay with me recording? It's so I don't have to take notes, it only goes to the product team.
P: Yeah, of course.
I: Great. So I'm Tamsin, I work on the product side at Kilnside. This isn't a sales thing. I'm talking to people about how classes run day to day, and I'm mostly after real examples, things that actually happened, rather than opinions. Is that okay?
P: Okay. Yep.
I: So, start me off. Tell me a bit about Saltmarsh. How long have you been there, what does a normal week look like?
P: Um, so, about eight months? I started in March. And a normal week is, well, it's Thursdays for me. Thursday evening, seven till nine. And then I try and get in on a Sunday afternoon for the open session if I've got things to trim, but that's not every week. Depends on the kids.
I: Okay. And the Thursday, is that beginners, or —
P: It was beginners. It's sort of, we've all just carried on, so now it's called continuers. Same eight of us more or less since the spring. There's a retired GP, there's two sisters, there's a lad who does, um, something with wind turbines.
I: Nice. And is that you teaching the Thursday, or have you got someone in for it?
P: Oh. No. [laughs] No, no. God, no. I'm in the class. Carys teaches it. It's Carys's studio.
I: Ah. Right. Okay. Sorry, I, um. The invite went to Saltmarsh, so I'd assumed —
P: Yeah, Carys put it in the group. The Thursday WhatsApp. She said Kiln side want to talk to somebody about bookings, there's a voucher in it, she hadn't got time, did anyone fancy it. And I thought, well, I've got opinions about the bookings. [laughs]
I: Got it. No, that's, that's fine. Um. Okay. Let me come at it from your side, then, if that's all right. So you book through the Saltmarsh page.
P: On my phone, yeah. It's fine. It's quite good, actually. You pick the course, you pay, you get the email. I've never had a problem with the booking bit. It's the not being able to book bit.
I: Tell me about that. When was the last time you tried to book something and couldn't?
P: September. So what I actually want is the Saturday morning one. The intermediate wheel. Because Thursday night I'm knackered, I've done a full day, I've done bedtime, I get there and I can barely centre. And Saturday morning my husband has the kids. So Saturday would be perfect. And it's been sold out every single time I've looked.
I: How many times is that?
P: Three. It ran in May, I missed that, I didn't know you had to be quick. Then the September one, I had a reminder on my phone for the day Carys said they'd go up, and I looked at lunchtime and it was gone. Gone by lunchtime. And then the January one went up about three weeks ago and I was in a meeting, and same again.
I: How do you find out when they go up?
P: Carys says in class. And there's an email, but the email comes after, I think. By the time I got the email for January it was already full. The Thursday lot all rebook on the night, she brings the tablet round at the end and we just do it there, so Thursdays never really go on sale at all. It's the Saturday one that's the bunfight.
I: So what did you do, in September, when you saw it was full?
P: I emailed Carys. I said, if anyone drops out, I'll take it, I'll take it that day, just tell me. And she's lovely, she wrote back and said of course, I'll keep you in mind.
I: And then?
P: And then nothing. And I don't blame her, she's got a hundred things. But I found out later, one of the sisters told me, that somebody did drop out. Week one. And the place went to a friend of somebody who was already in the class, because she was stood there when Carys mentioned it.
I: How did that feel?
P: Um. A bit rubbish, honestly. I mean it's pottery, nobody died. But I'd asked. I was in her inbox. And it went to whoever was in the room.
I: Mm. And what did you do after that?
P: This is the bit Carys doesn't know, so, um, maybe don't tell her. I booked a Saturday course somewhere else. There's a place the other side of town, Tidewrack. It's further, it's twenty-five minutes in the car, and it was a hundred and sixty-five pounds for six weeks. I did that September to half term.
I: And how was that?
P: Fine. The teaching's not as good. The glazes are nicer. [laughs] But it's not my place, you know? I don't know anybody. I'd rather give Carys the money.
I: Sure. And are you still doing Thursdays at Saltmarsh as well?
P: Still doing Thursdays. I've booked Thursdays through to Easter. And I'll try again for the Saturday when the spring ones go up, I've got another reminder set. I've told my boss I'm not available that morning. I've not told her why.
I: [laughs] Okay. Um, and when a Saturday shows as sold out, what does the page actually say? Is there anything you can do from there?
P: It just says sold out. In grey. There's no button, there's nothing. I did look for one. I thought there'd be a, you know, a tell me if a place comes up. Like you get with trainers. Or restaurant tables.
I: Right.
P: Honestly, if there'd been a waitlist I'd have been on it like a shot. I'd have paid a deposit to be on it. I'd have paid the whole thing up front and had it sat there. And I'm not the only one, there's at least two others in the Thursday group who want Saturdays. We've talked about it.
I: Okay. That's, um, that's useful to hear. Can I ask, the others who want Saturdays, have they done anything about it, or is it more of a grumble?
P: A grumble, mostly. Ffion says she emailed once. I don't think the other one's done anything. I'm the only one daft enough to go across town.
I: Okay. Um. [pause] I'm trying to think what else is fair to ask you, because most of what I've got here is about, sort of, the running of it. Rotas and refunds.
P: Yeah, I can't help you with rotas.
I: No. [laughs] What about cancelling, from your side? Have you ever had to pull out of something you'd booked?
P: Once. April. My youngest had chicken pox, so I missed two Thursdays. I told Carys in the group, she said no worries. I didn't get anything back, but I didn't ask. It says on the page you don't.
I: And did anybody take your wheel those weeks, do you know?
P: No idea. I wasn't there. [laughs]
I: Fair. Okay. Well, look, I think I've got what I can use, and I don't want to keep you sat in a car park. Thank you, honestly. I'll make sure the voucher comes to you and not to Carys.
P: Oh, brilliant. Is it for Saltmarsh, or is it a, like, a general one?
I: It's a general one. Forty pounds. You can spend it wherever.
P: I'll spend it on a Saturday, if I ever get one.
I: [laughs] Fingers crossed. And if I do speak to Carys, I won't mention the other place.
P: Thank you. Please don't.
I: I'm going to stop the recording now. Thanks, Priya.
P: Thanks. Bye.
RAW
