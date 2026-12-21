#!/usr/bin/env bash
# Forty per-client write-ups for one quarter, generated from the table below so the true counts are known:
#   34 real write-ups + 6 stubs (no-show calls, each under 120 words).
#   Pain "orders change after the plan is finished": 23 of 34 (six English headings + two German write-ups).
#   Pain "planning depends on one person": 9 of 34.
#   Objection "tied into the current routing contract": 14 of 34, five of them subsidiaries of Halden Group
#     (one group-wide Vantro contract), so 10 separate buyers.
#   One pain with 11 quotes at a single client (Skerry Sound Freight, ferry sailings).
#   Every other item sits at 6 write-ups or fewer.
#   Two write-ups are in German; three number their sections 2-11 instead of 1-10.
# Record types on stdin: W = wording of a key item, K = convert line + hook, I = pool item
# (two headings, two descriptions, three quote openers, two quote closers), Q = quote, C = client.
set -euo pipefail
mkdir -p analyses

awk '
BEGIN { FS = "|" }
$1 == "W" { wl[$2 "." $3] = $4; wd[$2 "." $3] = $5; next }
$1 == "K" { kc[$2] = $3; kh[$2] = $4; next }
$1 == "I" { il[$2, 0] = $3; il[$2, 1] = $4; idd[$2, 0] = $5; idd[$2, 1] = $6; st[$2, 0] = $7; st[$2, 1] = $8; st[$2, 2] = $9; tl[$2, 0] = $10; tl[$2, 1] = $11; next }
$1 == "Q" { k = $2 SUBSEP $3; qn[k]++; qt[k, qn[k]] = $4; next }
$1 == "C" { nc++; for (i = 2; i <= NF; i++) c[nc, i] = $i; next }

function rep(s, key, val,   i) {
  while ((i = index(s, key)) > 0) s = substr(s, 1, i - 1) val substr(s, i + length(key))
  return s
}
function fill(s) {
  s = rep(s, "{Co}", co); s = rep(s, "{C}", first); s = rep(s, "{AE}", ae)
  s = rep(s, "{Veh}", veh); s = rep(s, "{Tool}", tool)
  return s
}
function base(code,   p) { p = index(code, "."); return p ? substr(code, 1, p - 1) : code }

# Resolve the items of one dimension once per client and keep them for the two sections that use them.
function load(d, list,   n, a, j, b, k, m, o) {
  n = split(list, a, ",")
  cnt[d] = n
  for (j = 1; j <= n; j++) {
    b = base(a[j]); cd[d, j] = ((a[j] in kc) ? a[j] : b)
    if (a[j] in wl) {
      ld[d, j] = fill(wl[a[j]]); ds[d, j] = fill(wd[a[j]])
      k = slug SUBSEP b; nq[d, j] = qn[k]
      for (m = 1; m <= qn[k]; m++) qs[d, j, m] = qt[k, m]
    } else {
      o = occ[b]++
      ld[d, j] = il[b, o % 2]; ds[d, j] = idd[b, int(o / 2) % 2]
      nq[d, j] = 1; qs[d, j, 1] = st[b, o % 3] " " tl[b, o % 2]
    }
  }
}
function analysis(d, title,   j, s) {
  secno++
  s = "## " secno ". " title "\n\n"
  for (j = 1; j <= cnt[d]; j++) s = s j ". **" ld[d, j] ".** " ds[d, j] "\n"
  return s "\n"
}
function quotes(d, title,   j, m, s) {
  secno++
  s = "## " secno ". " title "\n\n"
  for (j = 1; j <= cnt[d]; j++) {
    s = s "**" ld[d, j] "**\n"
    for (m = 1; m <= nq[d, j]; m++) s = s "- *\"" qs[d, j, m] "\"* [" tag "]\n"
    s = s "\n"
  }
  return s
}

END {
  for (x = 1; x <= nc; x++) {
    slug = c[x, 2]; co = c[x, 3]; contact = c[x, 4]; role = c[x, 5]; date = c[x, 6]; iso = c[x, 7]
    veh = c[x, 8]; sites = c[x, 9]; work = c[x, 10]; tool = c[x, 11]; ae = c[x, 12]
    off = (c[x, 17] == "off1"); extra = c[x, 18]
    split(contact, nm, " "); first = nm[1]
    split(date, dp, " "); tag = dp[1] " " dp[2]

    load("p", c[x, 13]); load("o", c[x, 14]); load("b", c[x, 15]); load("k", c[x, 16])

    if (x % 3 == 0) nxt = "second call with the planner in the room"
    else if (x % 3 == 1) nxt = "sample plan on one week of their orders"
    else nxt = "written pricing for " veh " vehicles"
    ctx = veh " vehicles from " sites ". " work ". Planning is done in " tool "."
    if (extra != "") ctx = ctx " " extra
    ctx = ctx " Next step: " nxt "."

    out = "# " co ": sales call analysis\n\n"
    out = out "**Call:** discovery, " date "\n"
    out = out "**Source file:** `transcripts/" slug "_" iso "_discovery.txt`\n"
    out = out "**Prospect:** " contact ", " role "\n"
    out = out "**Our side:** " ae " (AE)\n"
    secno = 0
    if (off) { secno = 1; out = out "\n## 1. Call context\n\n" ctx "\n\n" }
    else out = out "**Context:** " ctx "\n\n"

    out = out analysis("p", "Pain points of the prospect")
    out = out quotes("p", "Exact quotes of wording used to describe pain points")
    out = out analysis("o", "Desired outcomes of the prospect")
    out = out quotes("o", "Exact quotes of wording used to describe outcomes")
    out = out analysis("b", "Objections of the prospect, including implied risks")
    out = out quotes("b", "Exact quotes of wording used to describe objections")
    out = out analysis("k", "Decision criteria: what they will judge us and the alternatives by")
    out = out quotes("k", "Exact quotes of wording used to describe decision criteria")

    secno++
    out = out "## " secno ". What it would take to convert them\n\n"
    n = 0
    for (j = 1; j <= cnt["p"]; j++) { n++; out = out n ". " fill(kc[cd["p", j]]) "\n" }
    for (j = 1; j <= cnt["b"]; j++) { n++; out = out n ". " fill(kc[cd["b", j]]) "\n" }
    secno++
    out = out "\n## " secno ". What would hook them\n\n"
    for (j = 1; j <= cnt["p"]; j++) out = out "- **" ld["p", j] ":** " kh[cd["p", j]] "\n"

    if (x % 3 == 0) fu = ae " to send a sample plan built on one week of " co " orders. " first " to confirm who joins the next call."
    else if (x % 3 == 1) fu = first " to send one day of orders as a file. " ae " to book a second call with the planner present."
    else fu = "Whether the customer records can be exported from what they use today. " ae " to send pricing for " veh " vehicles."
    out = out "\n**Follow-ups to confirm:** " fu "\n"

    f = "analyses/" slug ".md"
    printf "%s", out > f
    close(f)
  }
}' <<'DATA'
W|P1|1|Orders change after the plan is locked|On a normal day several orders move after the cut-off, and the planner rebuilds the affected routes by hand.
W|P1|2|Same-day amendments wreck the afternoon|Customers ring after lunch to add or pull drops. Each call means re-working routes that were already printed.
W|P1|3|Late adds from customers|Extra freight turns up after the routes are built, and the only way to fit it is to pull loads apart again.
W|P1|4|Re-planning by hand every afternoon|The first plan of the day is not the problem. The second and third versions, once orders start moving, take most of the planner's day.
W|P1|5|Cut-off is not respected|Orders are still taken after the cut-off, so the plan that went to the yard is wrong before loading starts.
W|P1|6|The plan is out of date by the time it is printed|Changes between planning and loading are passed on by phone and memory, and drivers leave with the wrong paperwork.
W|P2|1|Only one person can build the plan|The planner holds the customer quirks in their head. When that person is away, deliveries fail.
W|P2|2|Holiday cover for the planner|Nobody else can produce a workable plan, so the planner works through leave.
W|P2|3|The routes live in one head|Site rules, driver preferences and access times are not written down anywhere the business could use without that person.
W|O1|1|Tied into the current routing contract|The contract for {Tool} still has time to run and has no break clause.
W|O1|2|Cannot switch before the renewal date|{Co} pays for {Tool} until the term ends, and paying for two systems at once is ruled out.
W|O1|3|Existing licence has years left|The {Tool} licence was renewed recently. {C} will not raise a change before it runs down.
W|O1|5|Group contract with Vantro|Halden Group signed every operating company up to Vantro until March 2028. {Co} cannot buy its own planning tool before then.
W|O1|6|Locked into the parent company's routing deal|The Vantro licence is paid centrally and runs to March 2028. {C} has no budget line for a second system.
W|O1|7|Head office holds the software contract|Planning software is bought at group level (Vantro, to March 2028), so a switch is not the depot's decision.
W|O1|8|Cannot leave Vantro before 2028|The contract came with the acquisition and has no exit before March 2028.
W|O1|9|Software is a group decision|{Co} uses what the group provides. The routing contract ends in March 2028 and anything sooner would need group procurement.
W|L|1|Ferry sailings are not in the plan|Every island route depends on a sailing and the tide. A missed boat costs a day, and {C} checks each run against the timetable by hand.
K|P1.1|**A changed order handled live.** Take one real day of {Co} orders, change five of them after the plan is out, and show the routes repaired in minutes.|Change the order, keep the afternoon.
K|P1.2|**An afternoon amendment, timed.** Add six drops to a finished plan for {Co} and time how long the fix takes.|One phone call should not cost four routes.
K|P1.3|**A late add fitted in.** Show where three extra pallets go on a day that is already loaded, without rebuilding it.|Room for the pallets nobody mentioned.
K|P1.4|**Version two in minutes.** Run the morning plan for {Co}, then feed in a real afternoon of changes and show the second version.|Plan the day once.
K|P1.5|**A plan that survives a late order.** Take the orders entered after the cut-off on one real day and show the plan absorbing them.|A cut-off the plan can bend around.
K|P1.6|**Paperwork that matches the load.** Show changes made after planning reaching the driver's sheet before the vehicle leaves.|What the driver holds is what was planned.
K|P2.1|**A second person builds the plan.** Have someone other than the usual planner produce tomorrow's plan from the same orders.|A plan that does not go on holiday with the planner.
K|P2.2|**Two weeks of cover.** Show a stand-in running the desk from the system for a fortnight.|The planner gets a real holiday.
K|P2.3|**The site rules written down.** Capture the access times and driver preferences for their fifty largest customers as rules.|What is in one head, on the screen.
K|O1.1|**A way through the current contract.** A start date or commercial terms that fit what is left of the existing term.|
K|O1.2|**No double payment.** Terms under which {Co} does not pay for two systems at once.|
K|O1.3|**A date in the diary.** Agree when to come back, tied to the end of the {Tool} licence.|
K|O1.5|**Group procurement in the room.** Nothing changes without the procurement team at Halden, so the next step is an introduction there.|
K|O1.6|**A case the parent would accept.** Numbers {C} could take to group level.|
K|O1.7|**The contract owner.** Find out who at head office owns the Vantro contract.|
K|O1.8|**A view on 2028.** Find out whether the group will re-tender when the contract ends.|
K|O1.9|**A sponsor at group level.** {C} would raise it with the group if the trunking numbers are strong.|
K|L|**Sailings as fixed points.** Load this winter's timetable and plan one week of island runs around it.|Plans built around the boat.
K|A|**Return legs in the plan.** Show backload options for one week of their outbound work.|Something on the trailer on the way home.
K|B|**Slots kept.** Replay a past week and show which booked slots the plan would have held.|Know at nine that the eleven o'clock slot is at risk.
K|C|**Arrival messages.** Send test arrival times for one route and count the calls to the office that day.|The customer knows before they ring.
K|D|**A cover driver's day.** Put an agency driver on a regular round with the app for one shift.|A cover driver who runs the round like a regular.
K|E|**Restrictions enforced.** Load their restricted sites and show that no plan sends the wrong vehicle.|The right vehicle at the right gate.
K|t|**The planner on side.** Sit the planner in front of it with their own work before any commitment.|
K|u|**No re-keying.** Import their existing customer data instead of asking for it to be typed in.|
K|v|**A start after peak.** Agree a date in their quiet months.|
K|w|**Pricing for part-time vehicles.** Quote on vehicles planned in a month, not vehicles owned.|
I|A|Empty running on the return leg|Trailers come home empty|Return loads are found by phone if at all, so a large share of return miles carry nothing.|Backloads are an afterthought. Nobody plans the way home when the outbound plan is built.|We send a wagon out full and it comes back with fresh air on it.|Half my trailers come home empty.|Nobody plans the return leg.|That's diesel I'm paying for twice.|I've stopped looking at the fuel card bill.
I|B|Missed delivery slots|Penalties for late arrivals|Booked slots at customer sites are missed often enough that refusals and rebooking charges are a regular cost.|Late arrivals are charged back by the larger customers, and the on-time score is reviewed against the contract.|Miss the slot by half an hour and they turn you away.|We had loads refused at the gate again last month.|They score us on every delivery.|Then it's a rebooking fee and a trailer stuck overnight.|And I'm the one who gets the phone call about it.
I|C|Customers ring to ask where the delivery is|Arrival-time calls tie up the office|The office answers where-is-my-delivery calls all morning because nobody outside the cab knows the arrival time.|Arrival times are guessed over the phone, and the traffic desk spends hours a day on these calls.|The phone doesn't stop from eight till eleven.|Where's my delivery, where's my delivery, all morning.|I've two people who do nothing but answer where's-the-van calls.|And all I can tell them is he's on his way.|I ring the driver, the driver's driving, round we go.
I|D|Agency drivers don't know the rounds|Cover drivers get lost on the regular runs|Cover drivers get a printed list and no local knowledge, so their rounds run late and drops are missed.|The regular drivers know the sites. Anyone covering takes far longer on the same run.|You put an agency lad on a round and he's two hours behind by ten o'clock.|The regulars know which gate to use. Nobody else does.|A cover driver gets a list of postcodes and a prayer.|Then the customer blames us, not the agency.|I end up talking him in over the phone.
I|E|Wrong vehicle sent to restricted sites|Site restrictions get missed|Height, weight and access limits are remembered, not recorded, so the wrong vehicle turns up and the drop fails.|Sites that need a tail-lift or a smaller vehicle are sent whatever is free.|We sent an artic to a site that can only take a rigid. Again.|There's a low bridge on that road and it's on nobody's system.|Some of these places need a tail-lift and some can't take one.|The driver finds out when he gets there.|That's a failed drop and a second run tomorrow.
I|a|Plan finished by mid-afternoon|Planning done in office hours|They want the next day's plan closed by about three so loading can start on time.|The target is a finished plan before the day shift goes home, not at seven in the evening.|I want tomorrow done by three.|I'd like to go home with the plan finished for once.|The loaders should have their sheets before the day shift leaves.|Not seven. Three.|That's all I'm asking for.
I|b|Fewer vehicles for the same work|Take vehicles off the road|They believe the same drops could be done with fewer vehicles and want to see the number.|The aim is to stand vehicles down on quiet days instead of sending every one out part-full.|I'm sure we're running two more wagons than we need.|Every van goes out every day whether it's full or not.|If I could stand one vehicle down a day I'd pay for this twice over.|Show me that and I'm interested.|Nobody's ever proved it to me either way.
I|c|Customers told the arrival time automatically|An arrival time the customer can see|They want customers to get an arrival time by text or link so the office stops taking the calls.|The aim is that nobody has to ring to find out when the delivery will arrive.|Send them a text with a time on it.|I want the customer to know before they think to ring.|Just tell them when he's twenty minutes away.|Then my phones go quiet.|That alone would be worth having.
I|d|Drivers finish inside their hours|Runs that fit a legal day|They want routes that fit the driving-hours rules as planned, without drivers running out of time on the way back.|The aim is a day that finishes on time for the driver, with breaks where the plan says.|I want every run to fit in a legal day on paper before it leaves.|Drivers should be home when we said they'd be home.|I'm fed up of sending a second driver out to recover a wagon that's out of hours.|That's how I keep drivers.|It's the reason the good ones leave.
I|e|Fewer empty miles|Paid work on the return leg|They want return legs planned with the outbound so fewer miles run empty.|The aim is to see backload options when the plan is built, not afterwards.|I want something on the trailer on the way home.|Show me the return loads when I'm planning, not after.|If one in five came back loaded I'd be delighted.|Even part-full.|It's free money otherwise left on the road.
I|f|One view across all sites|See every site on one screen|Each site plans separately. They want to see all vehicles and work in one place and move work between sites.|The aim is one plan for the whole fleet instead of a plan per site.|Neither end knows what the other's doing.|I want the whole fleet on one screen.|We pass each other on the motorway going to each other's customers.|That can't be right.|Sort that and you've got my attention.
I|t|Planners will not trust a computer's plan|Resistance from the planning desk|The planner expects the software to get the local detail wrong and to be blamed for it.|The people who plan today see the tool as a threat and will look for reasons it fails.|He'll find the one daft route and that'll be that.|My planner thinks a computer can't know what she knows.|The desk will pick it apart on day one.|And honestly he might be right.|I'd need them on side before I spent a penny.
I|u|A previous planning tool was abandoned|Burned by the last system|They bought planning software before and went back to the old way within months.|An earlier tool needed too much data entry and was dropped. They expect the same again.|We've done this before and it ended up as shelfware.|The last one wanted everything typed in from scratch.|We paid for a system three years ago that nobody opens.|So you'll forgive me for not being excited.|I'm not doing that twice.
I|v|No change before the busy season is over|Timing: not during peak|They will not change how planning works until their peak period has passed.|Any start has to wait until the quiet months.|Not this side of peak.|I'm not changing anything while we're this busy.|Come back when the busy season's done.|I can't have the wheels come off now.|If it goes wrong then, it goes wrong in front of every customer.
I|w|Per-vehicle price is too high for part-time vehicles|Paying for vehicles that barely move|A per-vehicle price charges the same for a vehicle used twice a week as for one used daily.|They object to paying a full monthly rate for spare and seasonal vehicles.|I've vehicles that go out twice a week. I'm not paying full whack for those.|Per vehicle sounds cheap till you count the spares.|A third of my fleet's seasonal.|Price it on the work, not the wheels.|That number doesn't work for me as it stands.
I|k|How fast it re-plans when an order changes|Speed of a mid-day re-plan|They will judge the tool on how quickly one changed order can be fitted without rebuilding the day.|The test is a change made after the plan is out, timed.|Show me one order changing and how long it takes to sort.|If a change takes more than a couple of minutes I'm no better off.|I'll judge it on the afternoon, not the morning.|That's the test.|Anybody can plan a day that doesn't change.
I|m|Works on the handhelds drivers already carry|No new devices in the cab|They will not buy new devices. The driver side has to run on what is in the cab now.|The tool has to work on the existing handhelds or phones.|It has to run on the handhelds we've already got.|I'm not buying a new phone for every driver.|The drivers have one device and that's one too many for some of them.|If it needs new kit, forget it.|That's a deal-breaker for my FD.
I|n|The planner can override the plan|Manual control stays with the desk|They will judge it on whether the planner can move drops by hand and have the change stick.|The planner must be able to change any route and see what it costs.|If she can't drag a drop onto another van, it's no good.|He has to be able to say no to it.|I want the computer to suggest and the planner to decide.|Otherwise they'll go round it.|That's how I'd sell it to the desk.
I|q|A reference from a similar fleet|Proof from an operator like them|They want to speak to a customer with the same kind of work before going further.|A named operator of similar size and work type will count for more than a demo.|Give me somebody doing our kind of work that I can ring.|I don't want a case study, I want a phone number.|Who's using it that looks like us?|Then I'll believe it.|That would do more than any demo.
I|r|Live within weeks, not months|Short time to a working plan|They will compare vendors on how soon the first real plan is produced from their own orders.|A long implementation rules a vendor out.|If it takes six months to switch on, I've lost interest.|I want a real plan off our orders inside a month.|The last quote I had said nine months to go live.|Weeks, not quarters.|I haven't got that long.
I|s|Support that answers at five in the morning|Help available when the yard is loading|Their day starts before office hours and they will judge support on whether someone answers then.|They expect support to be reachable during loading, not from nine.|We load at five. Who do I ring at five?|If it falls over at half four in the morning, I need a person.|A ticket system's no use to me before nine o'clock.|Not a chatbot.|That's when it matters.
Q|abbotsmere-haulage|P1|Plan's locked at two. By half three I've had nine changes and I'm starting again.
Q|ostler-freight|P1|We lock it at one o'clock and then the phone starts.
Q|northgate-drinks|P1|Every pub in the county remembers what it forgot to order at about four in the afternoon.
Q|astley-and-poole|P1|The plan's done at noon and it's fiction by three.
Q|pennant-chilled|P1|A store rings at two wanting six more cages and that's my afternoon gone.
Q|calderbrook-transport|P1|It only takes one amendment after lunch and I'm re-doing four routes.
Q|quarrydene-aggregates|P1|Site managers ring up at dinner time and move the pour, and then every tipper I've planned is in the wrong place.
Q|ellerby-freight|P1|Same day changes is what kills us, not the planning.
Q|lowther-and-sons|P1|They ring up with three more pallets when the wagon's already loaded.
Q|thackray-distribution|P1|Late adds. Always late adds. Never late takeaways.
Q|saltwick-seafoods|P1|The boats land late, the order gets bigger, and I've already built the vans.
Q|greywell-logistics|P1|I plan the day once in the morning and then twice more in the afternoon.
Q|minster-foodservice|P1|The first plan takes me an hour. The fixing takes me the rest of the day.
Q|wrenbury-dairy|P1|I don't mind planning. I mind planning the same day three times.
Q|whitlow-wholesale|P1|By four o'clock I'm on version five of today.
Q|dunmow-pallets|P1|Cut-off's meant to be midday. Sales treat it as a suggestion.
Q|harrowgate-timber|P1|The branch lads will take an order at ten to five for the morning, and nobody tells transport.
Q|kingsmoor-parcels|P1|We have a cut-off. We've never once held it.
Q|fenwick-bulk|P1|By the time the sheets are printed they're wrong.
Q|eastlea-building-supplies|P1|Drivers are going out with yesterday's idea of today.
Q|bexwell-agri|P1|The printout's a souvenir. The real plan is whatever Janet last shouted across the yard.
Q|lowther-and-sons|P2|If Mick's off, we're in trouble. It's as simple as that.
Q|saltwick-seafoods|P2|When she was off with her back we failed more drops in a fortnight than in the six months before.
Q|ravensworth-linen|P2|There's one person who can do it and he's sixty-three.
Q|ostler-freight|P2|He's not had two weeks off together since 2019.
Q|tolland-furniture|P2|She took her laptop on her honeymoon. I'm not proud of that.
Q|millbeck-bakeries|P2|I do the plan from my sister's kitchen at Christmas, because who else is going to?
Q|harrowgate-timber|P2|None of it's written down. It's all up here.
Q|oakhanger-fuels|P2|Which farms you can get a six-wheeler into, that's in Alan's head and nowhere else.
Q|whitlow-wholesale|P2|If I got hit by a bus, they'd be delivering to the wrong town by Thursday.
Q|pennant-chilled|O1|We signed three years with Dromo last September. I can't walk away from that.
Q|minster-foodservice|O1|There's no break clause. I've read it twice.
Q|castlerigg-recycling|O1|We're in contract till June 2028 and the finance director will not pay for two systems.
Q|fenwick-bulk|O1|Renewal's not till next November. Talk to me in the summer.
Q|quarrydene-aggregates|O1|I'm paying for Wayfarer till the end of 2027 whether I use it or not.
Q|ellerby-freight|O1|I'd be paying twice for eighteen months. Nobody's signing that off.
Q|tolland-furniture|O1|We only renewed in March. Two more years on the licence.
Q|stanmere-couriers|O1|The licence runs out in 2028. Until then it's what we've got.
Q|astley-and-poole|O1|Halden signed all of us up to Vantro till March 2028. I didn't get a vote.
Q|redfern-chilled|O1|It comes off the group's budget, not mine, and the group's happy with Vantro.
Q|corran-bulk|O1|Software's bought by head office. I can want what I like.
Q|tyne-valley-pallets|O1|When Halden bought us, Vantro came with it. Till 2028, I'm told.
Q|marlow-trunking|O1|That's a Halden decision, not a Marlow decision. Ask me again in 2028.
Q|skerry-sound-freight|L|If the van misses the ten past seven boat, that's the island done for the day.
Q|skerry-sound-freight|L|Your plan can be perfect and the ferry doesn't care.
Q|skerry-sound-freight|L|The timetable changes with the tide. Every week it's different.
Q|skerry-sound-freight|L|I plan backwards from the sailing, not forwards from the depot.
Q|skerry-sound-freight|L|Last Tuesday the boat was cancelled for wind and I had four vans sat on the slip.
Q|skerry-sound-freight|L|Nobody's software knows there's a ferry in the middle of the route.
Q|skerry-sound-freight|L|The winter timetable's got two sailings. Two. You miss one, you've one left.
Q|skerry-sound-freight|L|I've a spreadsheet with the sailings in and I check it against every single run.
Q|skerry-sound-freight|L|They put a height limit on the small boat, so the Luton can only go on the big one.
Q|skerry-sound-freight|L|A drop on the far side isn't forty minutes away, it's forty minutes and a boat.
Q|skerry-sound-freight|L|Tide's at half five tomorrow so the first sailing's off. That's my morning re-done.
C|abbotsmere-haulage|Abbotsmere Haulage|Glenys Marr|Transport Manager|6 Oct 2026|2026-10-06|48|one depot|General haulage and pallet-network collections|spreadsheets and a whiteboard|Imogen|P1.1,A|a|t|m|std|
C|pennant-chilled|Pennant Chilled Distribution|Rohan Vyas|Operations Director|8 Oct 2026|2026-10-08|72|two depots|Chilled multi-drop to convenience stores|Dromo Planner|Dev|P1.2,B|b|O1.1,w|k|std|
C|lowther-and-sons|Lowther & Sons Transport|Sheila Lowther|Managing Director|9 Oct 2026|2026-10-09|26|one depot|Palletised freight for local manufacturers|a whiteboard and paper run sheets|Tomasz|P1.3,P2.1|a|u|n|std|
C|greywell-logistics|Greywell Logistics|Anton Reyes|Head of Transport|13 Oct 2026|2026-10-13|110|three depots|Contract distribution for two retailers|the planning screen of Kestrel TMS|Rhiannon|P1.4,C|c|v|q|std|
C|dunmow-pallets|Dunmow Pallet Services|Kirsty Boal|Depot Manager|14 Oct 2026|2026-10-14|34|one depot|Pallet-network deliveries and collections|spreadsheets|Imogen|P1.5,D|b|t|m|std|
C|fenwick-bulk|Fenwick Bulk Haulage|Joe Tennant|Traffic Manager|15 Oct 2026|2026-10-15|58|two depots|Bulk tippers for feed and grain|Wayfarer Routes|Dev|P1.6,E|d|O1.2|k|std|
C|ostler-freight|Ostler Freight|Maeve Ostler|Operations Manager|19 Oct 2026|2026-10-19|41|one depot|Multi-drop general freight|a whiteboard|Tomasz|P1.1,P2.2|a|w|n|std|
C|calderbrook-transport|Calderbrook Transport|Niall Fenn|Transport Manager|20 Oct 2026|2026-10-20|63|two depots|Trunking and regional distribution|spreadsheets|Rhiannon|P1.2,A|e|u|q|std|
C|thackray-distribution|Thackray Distribution|Bernadette Shaw|General Manager|22 Oct 2026|2026-10-22|52|one depot|Ambient grocery to independent shops|the planning screen of Kestrel TMS|Imogen|P1.3,B|a|v|m|std|
C|minster-foodservice|Minster Foodservice|Callum Reid|Logistics Manager|26 Oct 2026|2026-10-26|88|two depots|Multi-temperature foodservice to caterers|Haulbook|Dev|P1.4,C|c|O1.1|k|std|
C|harrowgate-timber|Harrowgate Timber Supplies|Ivor Pask|Transport Supervisor|27 Oct 2026|2026-10-27|29|four branches|Timber and sheet materials to building sites|paper run sheets|Tomasz|P1.5,P2.3|b|t|n|std|
C|eastlea-building-supplies|Eastlea Building Supplies|Donna Achebe|Distribution Manager|29 Oct 2026|2026-10-29|37|three branches|Heavy building materials with crane offload|spreadsheets|Rhiannon|P1.6,E|d|w|q|std|
C|northgate-drinks|Northgate Drinks Wholesale|Phil Garrity|Operations Manager|3 Nov 2026|2026-11-03|44|one depot|Kegs and bottled drinks to pubs|a whiteboard|Imogen|P1.1,D|a|u|m|std|
C|quarrydene-aggregates|Quarrydene Aggregates|Stella Hume|Haulage Manager|4 Nov 2026|2026-11-04|66|two quarries|Tippers and mixers to construction sites|Wayfarer Routes|Dev|P1.2,A|e|O1.2,v|k|std|
C|saltwick-seafoods|Saltwick Seafoods|Hamish Orr|Dispatch Manager|5 Nov 2026|2026-11-05|22|one depot|Fresh fish to restaurants and fishmongers|spreadsheets|Tomasz|P1.3,P2.1|a|v|r|std|
C|wrenbury-dairy|Wrenbury Dairy|Lorna Tighe|Distribution Manager|9 Nov 2026|2026-11-09|55|two depots|Doorstep and wholesale dairy rounds|paper round books|Rhiannon|P1.4,B|d|t|q|std|
C|kingsmoor-parcels|Kingsmoor Parcels|Asif Rana|Operations Director|10 Nov 2026|2026-11-10|95|three depots|Two-person delivery of bulky parcels|the planning screen of Kestrel TMS|Imogen|P1.5,C|c|w|r|std|
C|bexwell-agri|Bexwell Agri Supplies|Roy Coyle|Transport Manager|12 Nov 2026|2026-11-12|31|two depots|Feed, seed and fertiliser to farms|a whiteboard|Dev|P1.6|f|u|k|std|
C|tolland-furniture|Tolland Furniture Delivery|Priti Shah|Operations Manager|16 Nov 2026|2026-11-16|27|one depot|Two-person furniture delivery to homes|Dromo Planner|Tomasz|P2.2,D|b|O1.3|m|std|
C|oakhanger-fuels|Oakhanger Fuels|Wyn Prosser|Distribution Manager|17 Nov 2026|2026-11-17|24|two depots|Heating oil and farm fuel|spreadsheets|Rhiannon|P2.3,A|e|v|q|std|
C|ravensworth-linen|Ravensworth Linen Hire|Colette Dray|Logistics Manager|19 Nov 2026|2026-11-19|33|one laundry|Linen rounds to hotels and care homes|paper round books|Imogen|P2.1,E|d|t|n|std|
C|millbeck-bakeries|Millbeck Bakeries|Stuart Hobb|Distribution Manager|23 Nov 2026|2026-11-23|46|two bakeries|Overnight bread rounds to shops|spreadsheets|Dev|P2.2,C|c|w|r|std|
C|castlerigg-recycling|Castlerigg Recycling|Moira Kell|Operations Manager|24 Nov 2026|2026-11-24|39|two sites|Trade waste and skip collections|Haulbook|Tomasz|B,D|f|O1.1|r|std|
C|astley-and-poole|Astley & Poole Haulage|Derek Poole|Transport Manager|26 Nov 2026|2026-11-26|61|two depots|General haulage and container work|Vantro|Rhiannon|P1.1,A|e|O1.5|r|std|Part of Halden Group since 2022.
C|redfern-chilled|Redfern Chilled|Yasmin Odell|Operations Manager|30 Nov 2026|2026-11-30|43|one depot|Chilled and frozen to food manufacturers|Vantro|Imogen|B|d|O1.6|q|std|A Halden Group company.
C|corran-bulk|Corran Bulk Services|Fergus Blane|Depot Manager|1 Dec 2026|2026-12-01|36|one depot|Powder tankers and bulk tippers|Vantro|Dev|E|b|O1.7|r|std|Owned by Halden Grp.
C|tyne-valley-pallets|Tyne Valley Pallets|Carol Nesbitt|General Manager|2 Dec 2026|2026-12-02|30|two depots|Pallet-network depot work|Vantro|Tomasz|D|f|O1.8|s|std|Bought by Halden in 2024.
C|marlow-trunking|Marlow Trunking|Greg Varga|Traffic Manager|3 Dec 2026|2026-12-03|54|one depot|Night trunking between hubs|Vantro|Rhiannon|C|c|O1.9|s|std|Trunking arm of a larger group.
C|ellerby-freight|Ellerby Freight Lines|Nadia Suleman|Transport Manager|7 Dec 2026|2026-12-07|49|two depots|Regional distribution for wholesalers|Dromo Planner|Imogen|P1.2|d|O1.2|s|off1|
C|whitlow-wholesale|Whitlow Wholesale|Ed Brannigan|Logistics Manager|8 Dec 2026|2026-12-08|35|two depots|Cash-and-carry deliveries to shops|spreadsheets|Dev|P1.4,P2.3|f|u|k|off1|
C|stanmere-couriers|Stanmere Couriers|Tess Holroyd|Operations Director|10 Dec 2026|2026-12-10|78|three depots|Same-day and next-day van deliveries|Wayfarer Routes|Tomasz|A|e|O1.3|s|off1|
C|skerry-sound-freight|Skerry Sound Freight|Ailsa Munro|Owner|15 Dec 2026|2026-12-15|18|one depot|Freight to the islands by ferry|a spreadsheet|Rhiannon|L.1,E|b|v|s|std|
DATA

# ---- Two write-ups from the German-speaking rep, written by hand ----

cat > analyses/spedition-hallbach.md <<'MD'
# Spedition Hallbach GmbH: Analyse des Verkaufsgesprächs

**Gespräch:** Erstgespräch, 21. Okt. 2026
**Quelldatei:** `transcripts/spedition-hallbach_2026-10-21_discovery.txt`
**Interessent:** Volker Hallbach, Geschäftsführer
**Unsere Seite:** Jonas (AE)
**Kontext:** 57 Fahrzeuge an zwei Standorten. Stückgut und Teilladungen für Industriekunden. Geplant wird in Dromo Planner. Nächster Schritt: Beispielplanung mit einer Woche echter Aufträge.

## 1. Probleme des Interessenten

1. **Aufträge ändern sich nach Planungsschluss.** Nach 13 Uhr kommen an einem normalen Tag acht bis zehn Änderungen. Der Disponent baut die betroffenen Touren von Hand neu.
2. **Verpasste Zeitfenster.** Gebuchte Rampenzeiten bei den großen Kunden werden regelmäßig verfehlt. Das kostet Standgeld und Neuanlieferungen.

## 2. Wörtliche Zitate zu den Problemen

**Aufträge ändern sich nach Planungsschluss**
- *„Um eins ist die Planung fertig, um drei ist sie Makulatur.“* [21. Okt.]

**Verpasste Zeitfenster**
- *„Eine halbe Stunde zu spät an der Rampe, und der Lkw steht bis zum nächsten Morgen.“* [21. Okt.]

## 3. Gewünschte Ergebnisse

1. **Alle Standorte in einer Ansicht.** Beide Niederlassungen planen getrennt. Er will Fahrzeuge und Aufträge an einer Stelle sehen und Arbeit verschieben können.

## 4. Wörtliche Zitate zu den Ergebnissen

**Alle Standorte in einer Ansicht**
- *„Die eine Niederlassung weiß nicht, was die andere fährt. Das will ich auf einem Bildschirm haben.“* [21. Okt.]

## 5. Einwände, einschließlich stiller Risiken

1. **Laufender Vertrag mit dem jetzigen Anbieter.** Der Vertrag für die Tourenplanung (Dromo) läuft bis Ende 2027, ohne Sonderkündigungsrecht.

## 6. Wörtliche Zitate zu den Einwänden

**Laufender Vertrag mit dem jetzigen Anbieter**
- *„Wir sind bis Ende 2027 gebunden. Doppelt zahlen wird bei uns keiner unterschreiben.“* [21. Okt.]

## 7. Entscheidungskriterien

1. **Läuft auf den vorhandenen Handgeräten.** Neue Geräte für die Fahrer werden nicht angeschafft.

## 8. Wörtliche Zitate zu den Entscheidungskriterien

**Läuft auf den vorhandenen Handgeräten**
- *„Wenn ich dafür neue Scanner kaufen muss, ist das Thema erledigt.“* [21. Okt.]

## 9. Was nötig wäre, um ihn zu gewinnen

1. **Eine Änderung live.** Einen echten Tag nehmen, fünf Aufträge nach Planungsschluss ändern und zeigen, dass die Touren in Minuten stehen.
2. **Ein Weg durch den laufenden Vertrag.** Ein Starttermin oder Konditionen, die zur Restlaufzeit passen.

## 10. Was ihn neugierig machen würde

- *„Der Auftrag ändert sich, der Nachmittag bleibt.“*

**Offene Punkte:** Jonas schickt die Beispielplanung. Herr Hallbach klärt, ob Dromo die Kundenstammdaten exportieren kann.
MD

cat > analyses/nordkamp-frischelogistik.md <<'MD'
# Nordkamp Frischelogistik: Analyse des Verkaufsgesprächs

**Gespräch:** Erstgespräch, 11. Nov. 2026
**Quelldatei:** `transcripts/nordkamp-frischelogistik_2026-11-11_discovery.txt`
**Interessentin:** Birte Nordkamp, Leiterin Disposition
**Unsere Seite:** Jonas (AE)
**Kontext:** 38 Kühlfahrzeuge an einem Standort. Frischware an Filialen im Einzelhandel. Geplant wird mit Tabellen und einer Wandtafel. Nächster Schritt: zweites Gespräch mit dem Disponenten.

## 1. Probleme der Interessentin

1. **Nachmeldungen am selben Tag.** Filialen melden nachmittags Mengen nach. Jede Nachmeldung bedeutet, bereits gedruckte Touren umzubauen.
2. **Kunden rufen an und fragen, wo die Lieferung bleibt.** Die Disposition beantwortet den ganzen Vormittag Anrufe, weil außerhalb des Fahrerhauses niemand die Ankunftszeit kennt.

## 2. Wörtliche Zitate zu den Problemen

**Nachmeldungen am selben Tag**
- *„Die Filiale ruft um halb drei an und will vier Rollcontainer mehr, und dann fange ich wieder von vorne an.“* [11. Nov.]

**Kunden rufen an und fragen, wo die Lieferung bleibt**
- *„Von acht bis elf klingelt das Telefon, und ich kann nur sagen: Er ist unterwegs.“* [11. Nov.]

## 3. Gewünschte Ergebnisse

1. **Kunden erfahren die Ankunftszeit automatisch.** Eine Nachricht mit Uhrzeit, damit niemand mehr anrufen muss.

## 4. Wörtliche Zitate zu den Ergebnissen

**Kunden erfahren die Ankunftszeit automatisch**
- *„Schicken Sie denen eine SMS mit einer Uhrzeit, dann ist bei mir Ruhe.“* [11. Nov.]

## 5. Einwände, einschließlich stiller Risiken

1. **Die Disponenten trauen keinem Computerplan.** Der Disponent erwartet, dass die Software die Besonderheiten vor Ort falsch macht.

## 6. Wörtliche Zitate zu den Einwänden

**Die Disponenten trauen keinem Computerplan**
- *„Mein Disponent findet die eine unsinnige Tour, und dann war es das.“* [11. Nov.]

## 7. Entscheidungskriterien

1. **Der Disponent kann den Plan überstimmen.** Stopps müssen sich von Hand verschieben lassen, und die Änderung muss bleiben.

## 8. Wörtliche Zitate zu den Entscheidungskriterien

**Der Disponent kann den Plan überstimmen**
- *„Der Rechner schlägt vor, der Disponent entscheidet. Anders bekomme ich das im Haus nicht durch.“* [11. Nov.]

## 9. Was nötig wäre, um sie zu gewinnen

1. **Eine Nachmeldung live.** Einen echten Tag nehmen, fünf Aufträge nachmittags ändern und zeigen, dass die Touren in Minuten stehen.
2. **Den Disponenten gewinnen.** Ihn mit seinen eigenen Touren davor setzen, bevor irgendetwas unterschrieben wird.

## 10. Was sie neugierig machen würde

- *„Der Kunde weiß es, bevor er anruft.“*

**Offene Punkte:** Frau Nordkamp schickt einen Tag Aufträge als Datei. Jonas bucht den zweiten Termin mit dem Disponenten.
MD

# ---- Six stubs from calls that did not happen ----

cat > analyses/hexcombe-transport.md <<'MD'
# Hexcombe Transport: sales call analysis

**Call:** discovery, 7 Oct 2026
**Prospect:** Darren Pike, Transport Manager
**Our side:** Imogen (AE)

No-show. Imogen waited twelve minutes and left a voicemail. There is no transcript to analyse.

**Follow-ups to confirm:** rebook. Darren's assistant suggested the week of 19 Oct.
MD

cat > analyses/varley-and-knox.md <<'MD'
# Varley & Knox: sales call analysis

**Call:** discovery, 21 Oct 2026
**Prospect:** Suzanne Knox, Director
**Our side:** Dev (AE)
**Context:** nobody dialled in from Varley & Knox. The recording is four minutes of Dev waiting.

## 1. Pain points of the prospect

None recorded.

## 2. Exact quotes of wording used to describe pain points

None.

Sections 3 to 10 are left out: there was no conversation.

**Follow-ups to confirm:** Dev emailed two new times on 21 Oct. No reply yet.
MD

cat > analyses/thornaby-cold-store.md <<'MD'
# Thornaby Cold Store: sales call analysis

**Call:** discovery, 2 Nov 2026
**Prospect:** Lee Ashworth, Site Manager
**Our side:** Tomasz (AE)

Lee joined from his car for under two minutes, said he could not talk and asked to move the call. Nothing about their planning was discussed. The call has not been rebooked.

**Follow-ups to confirm:** Tomasz to chase once more in January.
MD

cat > analyses/pikewell-distribution.md <<'MD'
# Pikewell Distribution: sales call analysis

**Call:** discovery, 18 Nov 2026
**Prospect:** Angela Frost, Operations Manager
**Our side:** Rhiannon (AE)

The call did not take place. Angela's PA cancelled ten minutes before the start and gave no reason.

1. Pain points of the prospect: n/a
2. Quotes: n/a
3. Desired outcomes: n/a
4. Quotes: n/a
5. Objections: n/a
6. Quotes: n/a
7. Decision criteria: n/a
8. Quotes: n/a
9. What it would take to convert them: n/a
10. What would hook them: n/a
MD

cat > analyses/lindale-haulage.md <<'MD'
# Lindale Haulage: sales call analysis

**Call:** discovery, 4 Dec 2026
**Prospect:** Martin Crewe, Managing Director
**Our side:** Imogen (AE)

Prospect didn't turn up. Second time: the first slot, on 20 Nov, was also missed. Imogen has marked the lead as cold.

**Follow-ups to confirm:** none.
MD

cat > analyses/broadoak-logistics.md <<'MD'
# Broadoak Logistics: sales call analysis

**Call:** discovery, 9 Dec 2026
**Prospect:** Helen Duffy, Transport Manager
**Our side:** Dev (AE)
**Context:** unknown. The enquiry form said only "route planning, 40 vehicles".

Nobody from Broadoak joined. Dev stayed on the line for ten minutes. No analysis is possible.

**Follow-ups to confirm:** Dev to ring the depot directly.
MD
