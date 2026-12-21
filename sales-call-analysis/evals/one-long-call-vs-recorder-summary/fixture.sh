#!/usr/bin/env bash
# One 46-minute call as a recorder would export it, plus the recorder's auto-summary.
# The dialogue below is written by hand as "Speaker: text" lines; awk only adds the
# [mm:ss] stamps (derived from the running word count, so the output is deterministic).
set -euo pipefail
mkdir -p transcripts

T=transcripts/2026-12-10-brightwater.txt

cat > "$T" <<'HEAD'
Brightwater Haulage <> Ferrowbank: intro call
Thu 10 Dec 2026, 14:02. Length 46:12.
Recorded and transcribed by Tapeline. Speaker names are taken from display names.
Automatic transcript. It may contain errors.

HEAD

awk '
{ line[NR] = $0; n = split($0, w, " "); wc[NR] = n - 1; total += n - 1 }
END {
  dur = 2766; cum = 0
  for (i = 1; i <= NR; i++) {
    t = int(cum * dur / total)
    printf "[%02d:%02d] %s\n\n", int(t / 60), t % 60, line[i]
    cum += wc[i]
  }
}' <<'RAW' >> "$T"
Marek: Hello? Hi, can you hear me okay?
Odessa: Hello. Yeah, I can hear you. Can you hear me? I'm on the laptop in the traffic office so it might be noisy.
Marek: Loud and clear. Loud and clear. Um, I've got the little robot thing in the corner, that's our note taker, Tapeline, it records and writes it up. Is that all right with you?
Odessa: Yeah, fine. Everything's recorded these days.
Marek: [laughs] It is. Saves me scribbling. Um, Priya's joining us as well, she's our solutions engineer, she's just, I think she's fighting with her headset.
Odessa: No rush. I've got a tea.
Marek: Good. How's it, whereabouts are you today, are you at Harwick?
Odessa: Harwick, yeah. I'm at Harwick Mondays to Thursdays and I go over to Selsea Cross on a Friday, if nothing's on fire.
Marek: And is anything on fire?
Odessa: Not today. Yesterday. Did you get the snow down there?
Marek: We got, like, a dusting. It was gone by lunch. I'm in Reading so we get nothing really.
Odessa: Well. We had one of the arctics sat on Kelder Moor for three hours yesterday morning. Not stuck stuck, the road was shut in front of him. And of course there's no signal up there so the first we knew was when the customer rang asking where their delivery was.
Marek: Oh no.
Odessa: Yeah. And the driver's fine, he had his flask, he was quite happy. It's just, you know, you can't get hold of anybody.
Marek: Three hours. Did he, was that a chilled load or?
Odessa: No, thank God, it was ambient. Pet food. So nothing spoiled, just late.
Marek: Pet food. The dogs can wait.
Odessa: Tell that to the customer. [laughs]
Odessa: Sorry, one second. [inaudible] It's on the hook by the door. The hook. By the door. Sorry. Somebody's lost the keys to the shunter.
Marek: [laughs] No problem.
Odessa: Every day. It's a yellow tractor the size of a house and they lose the keys every day.
Priya: Hello, hi, sorry, can you hear me now?
Marek: There she is.
Priya: Sorry about that. It decided to connect to my earbuds in the other room. Hi Odessa, I'm Priya.
Odessa: Hi Priya. No problem at all.
Priya: Was I, have I missed anything?
Marek: Only the weather. Odessa had a lorry stuck on the moor. And somebody's lost the keys to a shunter.
Priya: Oh, in the snow? We had it on the news, the, um, the A road that was shut. And we had a board for keys, where I used to work. With hooks with names on.
Odessa: We've got a board. They don't use the board.
Priya: [laughs] No. Nobody uses the board.
Odessa: And that road shuts three or four times a winter. You get used to it.
Marek: I was meant to be up your way on Tuesday actually, well, Leeds, and the train just sat outside Doncaster for an hour and ten. No announcement, nothing.
Odessa: That'll be the points. It's always the points.
Marek: They said signalling. In the end. And then they gave us a free bottle of water, so.
Odessa: [laughs] Generous.
Marek: Very generous. Anyway. How long have you been at bright water? I had a look on, um, I think it said eleven years somewhere.
Odessa: Twelve in March. I started on the desk, on nights, doing the trunks. Then days. Then they made me transport manager when Graham retired, which was, oh, four years ago now.
Marek: So you've done all of it.
Odessa: I've done most of it. I haven't driven. I've got my CPC but not the licence. Everybody thinks I should get the licence.
Priya: Would you want to?
Odessa: Not in this weather. [laughs] No. I like my desk. Actually, we had Graham back in last week, we had a do for one of the drivers, Terry, thirty one years he's done.
Marek: Thirty one years, wow.
Odessa: Thirty one years, never had a blameworthy. Not one. We got him a cake in the shape of a Scania. His wife organised it, she rang me to ask what colour the cab was.
Priya: That's lovely.
Odessa: It was. The cake was awful. Looked great, tasted like a sponge you'd wash the truck with. But he was chuffed. He cried a bit, he'll deny it.
Marek: [laughs] Is he properly retiring or is he going to be back on agency in a month?
Odessa: Oh he'll be back. I give it till February. His wife's already asked me if we need holiday cover.
Marek: They always come back.
Odessa: They do. Well, the good ones do, and you want them back, because he knows every farm track north of here and the new lads don't.
Marek: Yeah. Yeah, we hear that a lot. Um. And are you, sorry, I'm being nosy now, is it busy for you, this side of Christmas? Is this your peak?
Odessa: This week and next week are silly. Then it drops off a cliff on the twenty third. Then January's dead for freight but it's audit month so I'm not sitting around.
Marek: Right. Right. Have you got a Christmas do, for the drivers?
Odessa: We do a breakfast. You can't do a night out with drivers, half of them are on at four in the morning. So the Saturday before Christmas the canteen does a full English for everyone and the MD hands out the hampers. It's actually nice. The families come.
Marek: That's a nice thing.
Odessa: It is. And then Corin and I go back upstairs and plan Monday. [laughs]
Marek: Of course you do.
Odessa: So you've caught me in the gap, basically. I had a slot at two and I thought, right, do it now or I won't do it till February.
Marek: Well, I appreciate it. I do. I know it's, nobody wants a software call in December.
Odessa: I don't want a software call ever, no offence.
Marek: None taken. [laughs]
Priya: That's fair.
Odessa: No, look, I'm being rude. My MD went to that show in Birmingham and came back with your leaflet and said, ring them. So I'm ringing them.
Marek: That's the, the logistics show at the NEC? In October?
Odessa: I don't know what it was called. He goes for the lunch.
Marek: [laughs] We did have good coffee on the stand. That's about the only reason anyone stops.
Odessa: He did mention the coffee.
Priya: That was my idea, the coffee.
Marek: It was Priya's idea. We had a proper barista. Cost more than the stand.
Odessa: Money well spent then, because here I am.
Marek: Here you are. Um, okay. So, I don't want to take the whole hour. I've got us till quarter to three, is that still good?
Odessa: Quarter to three's fine. I've asked Lionel to put his head in at some point, he's our finance director, but he's on with the bank till half past so he might, he might not.
Marek: Great, no, that'd be useful. Um, so what I thought, if it works for you. I ask you a few questions about how you plan today, Priya shows you the thing for ten minutes on your sort of work, not a canned demo, and then we see if there's anything worth a second conversation. And if not, no hard feelings.
Odessa: Fine. Go on then.
Marek: So, just so I've got the picture. How many vehicles are you running?
Odessa: Sixty four on the fleet. Forty one arctics and twenty three rigids. Plus whatever we hire in, which this month is a lot.
Priya: When you say hire in, is that vehicles with drivers, or just the units?
Odessa: Both. Spot hire for the tractor units, and agency for the drivers. This week I've got nine agency on. Which is nine people who've never seen the round before, so they get the easy ones, the straight there and backs, and my own lads get the multi drops. Which they love, as you can imagine.
Priya: Yeah.
Odessa: It's swings and roundabouts. In February I'll have drivers sat in the canteen.
Marek: And the sixty four, that's across both sites?
Odessa: Both. Harwick's the big one, that's about forty, forty two. Selsea Cross is the rest, that's mostly the rigids, the multi drop work.
Priya: And is that, sorry, is the multi drop palletised, or is it parcels, or?
Odessa: Pallets. Pallets and cages. We're in a palette network for some of it, and then there's our own contract work, the farm supplies, the pet food, two of the supermarkets into their, um, into the RDCs.
Marek: And the palette network, is that a nightly trunk to a hub?
Odessa: Every night. Two trailers out of Harwick at seven to the hub, down by Cannock, and back for about four in the morning. That's on a contract with Tessel, that's been the same for years. Same times, same two drivers mostly.
Marek: So that bit plans itself.
Odessa: That bit plans itself. It's everything round it that doesn't.
Marek: Okay. And who does the planning? Is that you?
Odessa: God, no. That's Corin. Corin plans Harwick, and there's a lad at Selsea, Bailey, who does theirs, but Bailey's is easy, it's the same rounds most days. Corin's the one.
Marek: And Bailey's on the same system?
Odessa: Bailey's on a spreadsheet he made himself. With colours. He's very proud of it. And it works, for what he's got, it's fourteen rounds and they barely change. I'm not touching Bailey's spreadsheet.
Marek: [laughs] Okay. We'll leave Bailey alone.
Marek: And what does Corinne's day look like? Like, when do the orders land, when's the plan done?
Odessa: Orders come in till about one. Some come by EDI, some by email, some people still ring. He starts putting it together about half one in load wise, that's the old system, and on a good day he's done by five. On a bad day it's seven. And then Sundays he comes in to do Monday, because Monday's orders come in over the weekend.
Marek: Every Sunday?
Odessa: Every Sunday for six years. He gets paid for it, don't get me wrong. But he's got two kids now and he's said to me twice this year, I can't keep doing Sundays.
Priya: And is there anybody else who can do it, if he's off?
Odessa: Me. Badly. I did it when he had his appendix out and we had eleven failed deliveries in a week. It's all in his head, you see. He knows that you can't get an arctic into Felton's yard before nine because of the school, he knows which drivers won't do the Tessel run. None of that's written down.
Marek: None of that's in load wise?
Odessa: Some of it's in load wise as notes. Free text notes on the customer. Which nobody reads except him.
Marek: Got it. And I'd guess fuel's the big one, right? Everyone we talk to is bleeding on empty miles at the minute.
Odessa: Mm. Well. The thing that actually gets me shouted at is the windows.
Marek: The delivery windows.
Odessa: The booking slots. So the two supermarkets, you get a slot at the RDC, say ten forty, and if you miss it by more than thirty minutes they can refuse the load. And then you're rebooking for the next day and they charge you. It's a hundred and fifty pounds a time with one of them. Plus I've got a trailer tied up overnight.
Priya: How often does that happen?
Odessa: Last month, fourteen. Fourteen refusals. In a quiet month it's four or five. And every one of them my MD gets an email from their transport office, and then I get my MD.
Marek: Fourteen times a hundred and fifty, that's
Odessa: It's not the money. Well, it is the money. But it's the scorecard. They score you. Drop below ninety six percent on time and you're in a meeting.
Marek: Right. And where are you?
Odessa: Ninety four point something last period.
Marek: Okay. So that hurts.
Odessa: That hurts.
Priya: Can I ask, when a slot's missed, is it usually the plan was too tight, or something happened on the day?
Odessa: Both. Sometimes Corin's put the RDC third drop when it should be first, because he's building it at six at night and he's tired. Sometimes it's the day, an accident, a driver's late out of the yard. But I couldn't tell you the split. That's sort of the problem, I can't tell you.
Marek: Because you can't see where they are?
Odessa: Oh, I can see where they are. We've got track well in every cab. I can see the dot. What I can't see is, is the dot going to make the ten forty or not. Nobody's comparing the dot to the plan. The plan's on a printout.
Priya: And driver hours, is that off the taco, or does Corin work that out?
Odessa: The taco data goes into track well, so I can see it after. Corin does it in his head before. He knows who was out late last night and he gives them a later start. Mostly he's right.
Priya: Mostly.
Odessa: We had two infringements last quarter that were planning, not the driver. I'm not having a go at him. It's a lot to carry.
Marek: Got it, got it. That's really helpful. So if I play that back. Fuel and empty running, the missed windows, and Corin being the only one who can plan.
Odessa: The windows and Corin. Those are the two.
Marek: Okay.
Odessa: If you fixed those two I'd be a happy woman.
Marek: Understood. Um, and you mentioned track well. Is that, you're tied in with them?
Odessa: Till twenty twenty eight. We signed a five year. The units are fine, I've no complaints. But that's a thing, actually, while I think of it. Whatever you do has to take the positions from the track well units. I'm not putting a second box in sixty four cabs. I'm not having drivers running an app for tracking either, they'll turn it off.
Priya: Yep. That's, we have a connector for Trakwell, we take the feed. So no second device.
Odessa: Good. Because that would be a no straight away.
Marek: Noted. No second box.
Odessa: And the other one, since I'm doing my list. The history. I've got nineteen hundred customer records in load wise, with the windows and the notes, and three years of what was delivered where. I'm not re keying that. Corin's not re keying that. That has to come across.
Priya: The customer records and the time windows, or the actual delivery history as well?
Odessa: All of it. The history's how he knows that a drop at Felton's takes forty minutes and not fifteen.
Priya: Sure. So we'd want the history for the service times. Okay. We've done Loadwise imports before, there's an export it does, it's a bit ugly but it works.
Marek: We'd do that for you. That's on us, the import, that's part of onboarding.
Odessa: Right. Write that down, because the last people said that and then sent me a spreadsheet template.
Marek: [laughs] It's written down. The robot's writing it down.
Odessa: The robot better be.
Marek: Who was the last people, if you don't mind me asking?
Odessa: I'm not going to say. Two years ago. It was a planning thing, similar idea. We got as far as a trial and it wanted everything typed in from scratch and Corin said, I've not got time to do my job and feed that. So it died.
Marek: Fair enough. That's useful to know.
Odessa: And it would have to push the delivered jobs into Ledgerline for the invoicing. Because at the moment Dawn re keys every POD on a Friday, out of load wise and into Ledgerline, and it takes her the whole day.
Marek: Ledgerline's your accounts package?
Odessa: Accounts, yeah.
Marek: Okay. We don't have that one off the shelf, I don't think. Priya?
Priya: Not off the shelf. We've got a generic CSV, and we've built specific ones.
Marek: So we can scope an export for that. We'd need to look at what Ledgerline wants.
Odessa: Okay. Well, scope it.
Marek: Will do.
Odessa: And then the big one, really. I'm not doing both depots. If we did anything, and it's an if, it'd be Harwick only, for six weeks or so, with Corin, and Selsea carries on as it is. And if it doesn't work at Harwick then we stop and nobody at Selsea's ever heard of you.
Marek: A pilot at Harwick.
Odessa: A pilot at Hardwick. Six weeks. Before anybody talks about a contract for the whole fleet.
Marek: Yeah, that's, honestly, that's how we'd want to do it too. Six weeks is about right. You need a couple of weeks for people to stop fighting it.
Odessa: Corin will fight it.
Priya: They always do. [laughs] Planners. I used to be one.
Odessa: Did you?
Priya: Four years. Chilled, in the Midlands. So I know what a bad Sunday looks like.
Odessa: Well then you can talk to Corin, because he won't listen to a salesman. No offence.
Marek: I'm getting a lot of no offence today.
Odessa: [laughs] You're doing all right.
Marek: Shall we show you something? Priya, do you want to share?
Priya: Yeah. Let me, um. Share screen. Can you see that? You should see a map.
Odessa: I can see a grey box.
Priya: A grey box. Okay. Give it a second, it's, it does that.
Marek: It does that.
Priya: How about now?
Odessa: Now I've got a map. Lots of coloured lines.
Priya: Great. So this is a demo fleet, it's not yours obviously, but I've set it up to be roughly your shape. One depot, about forty vehicles, mix of arctics and rigids, about three hundred drops. Does that feel about right for a Harwick day?
Odessa: Three hundred's a busy day. Two forty, two fifty's normal.
Priya: Okay, so a busy day. So on the left here, that's the unplanned orders. They come in from wherever, EDI, a file, typed in. And each one's got its window, its weight, pallets, any restrictions.
Odessa: What sort of restrictions?
Priya: So, vehicle type. No arctics. Tale lift needed. A time the site's closed. And then there's a notes field but we try to get people out of the notes field and into proper rules, because the planner can't, sorry, the engine can't read notes.
Odessa: That's Corin's entire head, that notes field.
Priya: Exactly. So part of the first couple of weeks is sitting with Corin and turning the notes into rules. Not before nine at Felton's, that becomes an access window on that customer.
Odessa: He'll enjoy that. He likes being asked.
Priya: Good. So, I press plan. And it's thinking. This takes, for three hundred drops, about ninety seconds. Bear with it. Um, while that's going. The colours on the map are vehicles, one colour per route.
Marek: This is the bit where I normally tell a joke.
Odessa: Please don't.
Marek: [laughs]
Priya: There. So that's the plan. Thirty seven routes. It's left three vehicles in the yard.
Odessa: Three vehicles. Corin would've sent all forty.
Priya: Most planners would. It's not that they're wrong, it's that at five o'clock you don't have time to find out whether thirty seven would do.
Odessa: And is it, are those full, or has it just crammed them?
Priya: So you can see the fill here. Weight and palette spaces. That one's at ninety one percent on spaces, sixty percent on weight. It won't go over what you've told it the vehicle carries.
Odessa: Okay.
Priya: And down here, this bar, is every route against the clock. So you can see route twelve, the driver starts at five forty, first drop six fifty, and these little flags are the booked slots.
Odessa: The flags are the windows.
Priya: The flags are the windows. Green means it arrives with more than twenty minutes spare. Amber is inside twenty. Red would be a miss, and it won't plan a red unless you force it to.
Odessa: What about the RDC ones? Because those are slots not windows. It's ten forty, not between ten and twelve.
Priya: Yeah, so a slot's just a very narrow window as far as the engine cares. You set the tolerance. If you tell it plus or minus fifteen it'll treat anything outside as a miss.
Odessa: And it puts those first?
Priya: It doesn't put them first as such. It builds the route around them. So sometimes the RDC is second drop because there's one on the way that fits before it. But it won't gamble.
Odessa: Okay. Corin gambles.
Priya: Everybody gambles at six p.m.
Odessa: [laughs] True.
Priya: So then, say Corin doesn't like something. Say he knows this driver hates that drop. He can just pick it up and drag it. Onto another route. And it tells you what that costs. So that's added eleven miles and that's pushed this drop into amber.
Odessa: So he can overrule it.
Priya: He can always overrule it. It's his plan. The engine's a first draft.
Odessa: Right. Because if he can't move things he'll go back to load wise the same afternoon.
Priya: No, he can move anything. And it remembers. If he keeps moving the same customer off the same driver, it'll ask, do you want that as a rule.
Marek: That's the bit planners like, in fairness. Once they see it's not taking the job off them.
Odessa: Mm. We'll see. What happens at two o'clock when the customer rings and wants three more palettes?
Priya: So you add the order, and you can either re plan the lot, which nobody does in the afternoon, or you say, fit this in, and it shows you the two or three cheapest places to put it.
Odessa: Without moving everything else.
Priya: Without moving anything else, unless you let it.
Odessa: Okay. That's, yeah. Okay.
Priya: And then the day itself. So this is the live view. Same bars, but now there's a line for now, and the positions are coming from the tracker. And this is what you were asking about before. This route, see it's gone amber here? It was green on the plan. The vehicle's running eighteen minutes behind, so it's telling you now, at nine fifteen, that the ten forty's at risk.
Odessa: At nine fifteen.
Priya: At nine fifteen. Not when the RDC rings you.
Odessa: And that's off the track well dot.
Priya: That's off the Trakwell position, yeah. Every sixty seconds or whatever your units send.
Odessa: Two minutes, I think ours are.
Priya: Two minutes is fine.
Odessa: And after the day, does it keep that? Could I go back and see why a slot was missed?
Priya: Yeah. So there's a planned against actual for every route. Let me find one. Here. So this was planned to arrive ten thirty five, actually arrived eleven twenty, and you can see where it lost the time. Twenty minutes late leaving the yard, and then fifteen at the second drop that was planned as ten.
Odessa: So that's the split I can't give my MD.
Priya: That's the split. Plan, yard, or on the road.
Odessa: Because at the moment it's whoever shouts loudest. The driver says the plan was daft, Corin says the driver had a long breakfast.
Marek: [laughs] And they're both a bit right.
Odessa: They're both a bit right. Usually.
Priya: And over a month you get the service times corrected. So if Felton's is always forty minutes, it stops planning it as fifteen.
Odessa: It learns that?
Priya: It suggests it. Somebody still has to say yes. We don't change your data behind your back.
Odessa: Good. I've had enough of things changing behind my back.
Odessa: Right. Well, that's the bit. That's the bit I'd want. Can you, what does the driver see? Do they get a printout still?
Priya: They can. Most people move to the app. Let me, um, let me flip to the phone view. One sec. Is that showing? It should be a phone shape.
Odessa: Yep. Phone.
Priya: So this is the driver's day. Their drops in order, the address, the window, any notes for the site. They tap arrive, tap done, take the signature or a photo.
Marek: And that's what gives you the POD straight back in the office, instead of the paper coming home in the cab.
Odessa: Hang on, does that need signal? Because past Kelder more there's nothing, not one bar, for about forty minutes. If the driver app can't hold the day's root with no signal, it's no use to us. That's half the northern runs.
Priya: It, um. It caches. I believe it caches the day when they start the shift, and then it syncs the PODs when they're back in coverage. But let me not guess at exactly what works and what doesn't offline. I'll check with the mobile team and come back to you properly.
Odessa: I'd need that confirmed before we go any further. Not after. Because the last thing I need is Terry's replacement stood in a farmyard with a blank screen.
Priya: Understood. I'll get you a straight answer.
Odessa: And they're not all good with phones, some of them. So it can't be fiddly.
Priya: No. It's four buttons, basically. Arrive, done, problem, call the office. And the text is big. We did that on purpose, a lot of drivers are, um, they're reading it at arm's length in a cab.
Odessa: [laughs] They're all fifty five, that's why.
Priya: I didn't say that.
Odessa: I'll say it. The average age in our yard is fifty three. Terry was not the oldest.
Marek: That's the whole industry, to be fair.
Odessa: It is. Nobody's kids want to do it.
Priya: Oh. Someone's in the waiting room.
Marek: That'll be Lionel maybe?
Odessa: That'll be Lionel. Let him in.
Marek: I can't, it's, Priya, you're host.
Priya: Oh, am I? Okay. Admit. There.
Lionel: Hello? Am I in?
Odessa: You're in. You're on mute. No, you're not. You're fine.
Lionel: I can hear myself twice.
Odessa: That's because you've got it on your phone as well. Turn the phone off.
Lionel: Which, oh. Right. Is that better?
Odessa: Better.
Marek: Hi Lionel. Marek, from Farrow Bank. And Priya.
Priya: Hi.
Lionel: Afternoon. Sorry, I've got about ten minutes, the bank overran. What have I missed? Has she bought it?
Odessa: I have not bought it.
Marek: [laughs] She has not bought it. We've been through how planning works today and Priya's just been showing the live view and the driver side.
Lionel: Right. So I'll ask the boring question. What does it cost?
Marek: Not boring. So, we price per vehicle per month. Not per user. So it doesn't matter if you've got one planner or five, or if every driver has the app.
Lionel: Per vehicle. Including the hired ones?
Marek: Per vehicle that's planned in a month. So if you hire ten in for December you'd pay for those in December and not in January.
Lionel: Hm. And what's the number?
Marek: For a fleet your size, list is thirty eight pounds a vehicle a month. There's a setup fee on top, one off, which covers the import and the onboarding.
Lionel: Thirty eight times sixty four.
Odessa: It's about two and a half thousand a month.
Lionel: Two four three two. And the setup?
Marek: Depends on the integrations. I'd rather give you that in writing than make it up on a call.
Lionel: Yes, I'd rather that as well. I want it in writing, per vehicle, with the setup separate, and I want to know what a pilot costs because Odessa tells me she's only doing one depot.
Odessa: Harwick. Six weeks.
Lionel: So what's that? Forty vehicles for six weeks?
Marek: We'd normally do the pilot at the monthly rate for the vehicles in it, no annual commitment, and the setup fee gets credited if you carry on.
Lionel: Normally.
Marek: That's what I'd propose. I'll put it in the quote so it's not me saying normally.
Lionel: When?
Marek: Tomorrow. I'll have it to you both by end of tomorrow.
Lionel: Fine.
Lionel: And what's the term? If we did go on after a pilot.
Marek: Twelve months is standard. We do have people on thirty six for a better rate, but I wouldn't push that on a first contract.
Lionel: No. I wouldn't sign it. And if we stop, what happens to our data? The customer records, the history that you've taken in.
Marek: It's yours. You get an export of everything, in a normal file, not something only we can read. And we delete our copy after ninety days, or sooner if you tell us to.
Lionel: Is that in the contract or is that you being nice?
Marek: It's in the contract. Clause, um, I want to say fourteen. Priya?
Priya: Fourteen or fifteen. It's in there.
Lionel: Fine. Put the clause number in the email as well.
Marek: I will.
Lionel: I've just come off an hour with the bank about a truck finance facility, so I'm in a mood for reading clauses.
Odessa: He's always in a mood for reading clauses.
Lionel: Somebody has to be.
Marek: [laughs] How did it go, the bank?
Lionel: We'll find out. They like the trucks. They like the trucks more than they like us.
Odessa: While you're here, Lionel, I've told them it has to feed Ledgerline. For Dawn. So she's not re keying the PODs.
Lionel: Ledgerline? We're off Ledgerline in April.
Odessa: Are we?
Lionel: I told you this. We're moving to the new system, with the year end. April. Don't have them build anything for Ledgerline, it'll be switched off before they've finished.
Odessa: Nobody tells me anything.
Lionel: I sent an email.
Odessa: You sent an email in August, Lionel. I had forty drivers on holiday in August.
Lionel: [laughs] Well. April.
Odessa: Right. Well, scrap that then. Forget the accounts export, Marek, take it off the list.
Marek: Okay. Off the list.
Priya: And when you know what the new one is, there's the generic file, so it might just work anyway.
Lionel: We can talk about that in the spring. Not now.
Odessa: Not now.
Marek: Understood. Um. One thing we've done with other fleets, and I'll just put it out there. We come up for two days, sit with the planners at Harwick, January say, and build the first plans together on your data. I could bring Priya.
Odessa: I'll think about it. January's our operator licence audit, I'm not promising anybody's time in January.
Marek: No, sure. No pressure. It's there if you want it.
Lionel: Is that chargeable?
Marek: It'd be in the setup.
Lionel: Then put it as a separate line and we'll see.
Marek: Will do.
Odessa: What I would like, and I said this to my MD, I want to talk to somebody who's actually running it. Not a case study, not a PDF. Somebody with a mixed fleet, arctics and rigids, doing slots. That I can ring myself, without you on the line.
Marek: Yeah. Yeah, I think we can do that. There's a chilled haulier in Lincolnshire, about eighty vehicles, they do supermarket work. I'd need to ask them first. I'll ask this week. I can't promise they'll say yes but they've done it before.
Odessa: Okay. And if they say no, find me another one.
Marek: Deal.
Lionel: I've got to go in two minutes. Odessa, are you happy? Is it worth carrying on with?
Odessa: I'm not unhappy. The live bit's good. The bit where it tells you at quarter past nine. I want to see it on our work, not on a pretend fleet.
Priya: So that's what I was going to suggest. If you can get me a day's orders, or better a month, out of load wise, I'll build the plan on your real work and you and Corin can pick holes in it.
Odessa: A month. I can get you October. Corin can run the export, he knows where it is.
Priya: October's perfect. If you can get me the October export by Monday, I'll have a sample plan for Harwick back to you by Thursday the seventeenth.
Odessa: Thursday the seventeenth.
Marek: And you can hold us to that. The seventeenth.
Odessa: I will. Because after the eighteenth I'm not looking at anything till January.
Priya: That's why I said the seventeenth.
Lionel: Right. I'm going. Send me the numbers. Nice to meet you both.
Marek: Thanks Lionel. Good to meet you.
Priya: Bye.
Odessa: Bye Lionel. He's gone. He never says bye properly.
Marek: [laughs] He was fine. I've had worse finance directors.
Odessa: He's all right. He's careful. We nearly went under in two thousand and nine, before my time, and he was here for that, so he reads everything.
Marek: That makes sense.
Odessa: Can I ask you something, Priya, since you did the job. How long before Corin's quicker with it than without it? Honestly.
Priya: Honestly? The first week he'll be slower. He'll plan it twice, once in his head and once on the screen, to check it. Second week he stops checking the easy routes. By about week four, the ones I've worked with, they're done in an hour and a half instead of four or five, and they spend the rest fixing the bits the engine can't know.
Odessa: An hour and a half.
Priya: For a day your size. I'm not promising that, I'm telling you what I've seen.
Odessa: No, that's fair. And Sundays?
Priya: Sundays is the same job, so the same. It doesn't make Monday's orders arrive on a Friday.
Odessa: [laughs] No. Shame.
Priya: But it might mean somebody else can do the Sunday. That's usually what changes. Once the rules are in the system and not in one head, you can have a second person who's good enough.
Odessa: That'd be Jodie. She's on the desk, she's sharp, she just doesn't know the sites.
Priya: Then that's who I'd sit next to Corin in the pilot.
Odessa: Mm. He'll like that less.
Marek: [laughs]
Odessa: No, he will. He complains about Sundays but he likes being the only one who can do it. You know what I mean.
Priya: I know exactly what you mean. I was the same.
Marek: So. I'm conscious of time, it's nearly quarter to. Can I just run through what I've got, so we're not relying on the robot?
Odessa: Go on.
Marek: So. Pilot at Harwick, six weeks, nothing at Selsea. We do the import from load wise, customers, windows and history. Positions come off your track well units, no second box. I send the quote to you and Lionel tomorrow, per vehicle, setup separate, pilot terms in it. Priya builds the sample plan on October, back to you on the seventeenth, if we get the file Monday. And I go and find you someone to ring.
Odessa: Okay. That's about it.
Marek: Brilliant. Then shall I put something in for the week of the fourth? Or is that too early, with the audit?
Odessa: Put it in for the eleventh. The week of the eleventh.
Marek: Week of the eleventh. I'll send a couple of times.
Odessa: Not a Friday.
Marek: Not a Friday. Because you're at Selsea.
Odessa: Because I'm at Selsea. Oh, sorry, one more before you go, I nearly forgot. The night trunks. The Tessel contract runs are fixed, same two trailers, same times, every night. I need to be able to lock those so it never touches them. If it re optimises the trunks, Corin won't trust any of it.
Marek: Lock the trunks. Yep, got it. Priya, that's just pinned routes, isn't it
Priya: pinned, yeah, should be, I'll [crosstalk]
Marek: we'll cover it when we do the sample.
Odessa: As long as it's in there.
Marek: It's in there. Right, I'll let you get back to it. Thanks, Odessa, really. Good luck with the last week.
Odessa: Thanks. Don't get stuck at Doncaster.
Marek: [laughs] I'll try. Bye now.
Priya: Bye, Odessa. Thanks.
Odessa: Bye. Bye.
RAW

cat > transcripts/2026-12-10-brightwater.summary.md <<'MD'
# Brightwater Haulage <> Ferrowbank: intro call

*Summary generated by Tapeline from the recording. 10 Dec 2026, 46 min. Attendees: Marek, Priya, Odessa, Lionel.*

## Overview

Marek and Priya (Ferrowbank) met Odessa, transport manager at Brightwater Haulage. Finance director Lionel joined for the pricing discussion. Brightwater runs 64 vehicles from two depots and plans in Loadwise. Its main challenges are rising fuel costs from empty running, missed delivery slots at supermarket distribution centres, and reliance on a single planner. Priya demonstrated automatic planning, drag-and-drop changes, the live view against plan and the driver app. The tone was positive and the parties agreed clear next steps.

## Agreed

1. Six-week pilot at the Harwick depot before any rollout to Selsea Cross.
2. Ferrowbank to import customer records, delivery windows and three years of delivery history from Loadwise.
3. Vehicle positions to come from the existing Trakwell units, with no second device in cabs.
4. Ferrowbank to scope an export of delivered jobs to Ledgerline for invoicing.
5. Two-day on-site planning workshop at Harwick in January, led by Marek and Priya.
6. Ferrowbank to prepare a sample plan from Brightwater's order data.
7. Ferrowbank to arrange a reference call with a mixed-fleet customer.
8. Ferrowbank to send per-vehicle pricing for 64 vehicles, with setup shown separately.

## Highlights

- Odessa liked the live view that warns of an at-risk delivery slot early in the morning.
- The planner can override any route by drag and drop, and repeated changes can be saved as rules.
- Pricing is per vehicle per month, not per user. List price quoted: £38 per vehicle.

## Topics

- Current planning process and planner workload
- On-time performance at retail distribution centres
- Live tracking against plan
- Driver app and proof of delivery
- Pricing model and pilot terms

## Talk time

Odessa 39%, Marek 29%, Priya 27%, Lionel 5%

## Next meeting

Follow-up call in the week of 11 January.
MD
