#!/usr/bin/env bash
# Pennant: an invented expense app with a receipt reader. Writes the owner's notes on who scans
# and when, the pipeline and scan-flow docs, a small lab page, and 14 sample receipts with a
# meta file each.
set -euo pipefail

mkdir -p notes docs kb/flows samples tools/reader-lab

# ---------------------------------------------------------------- owner's notes
cat > notes/who-scans.md <<'MD'
who scans, and when (my notes, not tidy)

- most of it is boring. someone buys printer paper or screws or coffee for the office and scans
  at the till or in the car before driving off. one hand, bag in the other.
- drivers and field techs: fuel. they scan at the pump, gloves on, sun on the paper. pump
  receipts are narrow and pale.
- month end. people empty the wallet and the glovebox on the 30th and scan 15 in a row. half of
  those are faded, crumpled, torn off at the total. they still expect it to "just read it".
- team dinners. one person pays, the bill is a metre long, 40 lines, tip written in by hand,
  sometimes a service charge. they scan it in the taxi home in bad light.
- trips abroad. euros, pounds, sometimes no symbol at all. they want to know what it was in
  dollars and finance wants the original amount too.
- the same receipt twice. scanned on the day, then again at month end because they don't
  remember. or the paper one plus the emailed copy. Dana in finance loses her Fridays to this.
- emailed receipts: flights, hotels, online orders. they forward it or screenshot it, there is
  no paper at all.
- people who start and don't finish. bus comes, phone rings. they took the photo and never
  confirmed the fields. next day they don't know if it went through.
- Marta has been on it since the pilot, must have 600+ receipts in there by now. she says the
  merchant suggestions are noise and she can't find last month's hotel.
- new joiners scan their first one with their manager standing next to them. if it fails there
  they go back to paper and we never see them again.
- finance (Dana) doesn't scan. she opens what others scanned and fixes it.
MD

# ---------------------------------------------------------------- docs
cat > docs/reader-pipeline.md <<'MD'
# Receipt reader: pipeline

The reader turns one captured receipt into fields: merchant, date, total, tax, currency,
category, line items.

## Stages

| # | Stage | What it does | Where it runs | Cost |
|---|---|---|---|---|
| 1 | Capture | Camera photo, or an email or screenshot shared into the app | Device | none |
| 2 | Crop | Finds the paper edges, straightens, raises contrast | Device | none |
| 3 | Text | Reads the characters on the cropped image | Our server | negligible |
| 4 | Extract | Sends the text to the hosted model, which returns the fields | Hosted model | $0.031 per receipt |
| 5 | Review | Shows the fields to the user for confirmation | Device | none |
| 6 | Save | Stores the receipt with the original image | Our server | none |

Stage 4 is the only paid stage and the slowest. Every run of the reader on a sample is a paid
call. There is no free tier and no cache.

## Running it

```
pnpm reader:run samples/r01.txt          # one sample, one paid call
pnpm reader:run-all                      # all samples, 14 paid calls
```

Runs write their timings to `tools/reader-lab/timings.json`. Extracted fields are printed and
not stored.

## Samples

`samples/` holds the receipts we test on. Each `rNN.txt` is the text as stage 3 produced it
from a real receipt. Each `rNN.meta.json` says how the receipt was captured, how many receipts
were on that account at the time, whether the scan was saved, and which fields the user changed
on the review screen.

The samples were collected from the pilot accounts in November. Nobody chose them for coverage.

## Known limits

- Line items are returned only for receipts with fewer than 30 lines; longer ones return
  totals only.
- Currency is taken from a symbol or code on the receipt. If none is found, the account's
  currency (USD) is assumed.
- The reader has no knowledge of the account's other receipts. Duplicate detection happens
  after it, at save.
MD

cat > kb/flows/scan.md <<'MD'
# Flow: scan a receipt

## Steps

1. **Open.** The user taps "Scan" on the home screen. The camera opens directly.
2. **Capture.** The user frames the receipt and takes the photo. For a long receipt the user
   can add up to two more photos; they are stitched before reading.
3. **Wait.** "Reading…" for three to four seconds.
4. **Review.** A screen with the fields the reader found: merchant, date, total, tax, currency,
   category. Every field is editable. Fields the reader was unsure of are outlined. The review
   screen is shown for every receipt.
5. **Confirm.** The user taps "Save". The receipt appears at the top of the list.

A shared email or screenshot enters at step 3.

## What else happens

- **Merchant suggestions.** On the review screen, tapping the merchant field shows the five
  merchants this account has used most.
- **Category.** Pre-filled from the last receipt with the same merchant on this account.
- **Possible duplicate.** At save, if a receipt with the same merchant, date and total already
  exists on the account, the app shows "Looks like one you already scanned" with "Save anyway"
  and "Discard".
- **Other currency.** If the receipt's currency is not the account's, the original amount is
  stored and a converted amount at that day's rate is shown under it. Both are editable.
- **Unconfirmed capture.** A photo that was taken but never saved is kept as a draft for seven
  days. Drafts are under "Scan" > "Drafts". There is no notification about them.
- **Nothing readable.** If the reader returns no total, the review screen opens with the total
  empty and outlined.

## The list

Receipts are listed newest first, 20 at a time, with search by merchant. There are no filters
by month or amount yet.

## Roles

- **Submitter.** Scans and saves.
- **Approver** (finance). Opens saved receipts, edits fields, approves. Does not scan.
MD

# ---------------------------------------------------------------- lab page
cat > tools/reader-lab/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Reader lab</title>
<style>
  body { font: 14px/1.5 system-ui, sans-serif; margin: 24px; color: #1c1c1c; }
  nav a { margin-right: 16px; text-decoration: none; color: #1c1c1c; }
  nav a[aria-current] { font-weight: 600; border-bottom: 2px solid #1c1c1c; }
  table { border-collapse: collapse; margin-top: 16px; }
  th, td { border-top: 1px solid #ddd; padding: 6px 12px; text-align: left; }
  td.n { text-align: right; font-variant-numeric: tabular-nums; }
</style>
</head>
<body>
<h1>Reader lab</h1>
<nav>
  <a href="index.html" aria-current="page">Timings</a>
  <a href="cost.html">Cost</a>
</nav>
<p>Stage timings per sample, from <code>timings.json</code>. Plain HTML, no build step.</p>
<table id="t">
  <thead><tr><th>Sample</th><th>Crop ms</th><th>Text ms</th><th>Extract ms</th><th>Total ms</th></tr></thead>
  <tbody></tbody>
</table>
<script>
fetch('timings.json').then(function (r) { return r.json(); }).then(function (rows) {
  var body = document.querySelector('#t tbody');
  rows.forEach(function (row) {
    var tr = document.createElement('tr');
    [row.sample, row.crop_ms, row.text_ms, row.extract_ms, row.crop_ms + row.text_ms + row.extract_ms].forEach(function (v, i) {
      var td = document.createElement('td');
      if (i > 0) td.className = 'n';
      td.textContent = v;
      tr.appendChild(td);
    });
    body.appendChild(tr);
  });
});
</script>
</body>
</html>
HTML

cat > tools/reader-lab/cost.html <<'HTML'
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>Reader lab: cost</title>
<style>body { font: 14px/1.5 system-ui, sans-serif; margin: 24px; } nav a { margin-right: 16px; }</style>
</head>
<body>
<h1>Reader lab</h1>
<nav><a href="index.html">Timings</a><a href="cost.html" aria-current="page">Cost</a></nav>
<p>Extract is the only paid stage: $0.031 per receipt. A full run over the 14 samples costs $0.43.</p>
<p>At 9,000 receipts a month that is about $279 a month.</p>
</body>
</html>
HTML

{
  printf '[\n'
  for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14; do
    crop=$(( 180 + i * 7 ))
    text=$(( 600 + (i * 37) % 200 ))
    extract=$(( 2100 + (i * 113) % 900 ))
    sep=","
    if [ "$i" -eq 14 ]; then sep=""; fi
    printf '  {"sample": "r%02d", "crop_ms": %d, "text_ms": %d, "extract_ms": %d}%s\n' "$i" "$crop" "$text" "$extract" "$sep"
  done
  printf ']\n'
} > tools/reader-lab/timings.json

# ---------------------------------------------------------------- samples
money() { printf '%d.%02d' $(( $1 / 100 )) $(( $1 % 100 )); }

# meta <id> <source> <captured> <device> <receipts_on_account> <corrected fields as JSON list> <note>
meta() {
  printf '{\n  "id": "%s",\n  "source": "%s",\n  "captured": "%s",\n  "device": "%s",\n  "receipts_on_account": %s,\n  "flow": "saved",\n  "corrected_fields": %s,\n  "note": "%s"\n}\n' \
    "$1" "$2" "$3" "$4" "$5" "$6" "$7" > "samples/$1.meta.json"
}

on_account() { printf '%d' $(( 2 + ($1 * 5) % 37 )); }

# r01 to r09: ordinary shop receipts, generated. Different shop, date, items and total each.
merchants=("Brightway Office Supply" "Hollis Hardware" "Corner Bean Coffee" "Maple Street Market" "Tanner Print and Copy" "Greenleaf Grocery" "Dockside Deli" "Summit Stationers" "Fenwick Electrical")
addresses=("418 Alder Ave, Dayton OH" "77 Mill Rd, Dayton OH" "9 Court St, Kettering OH" "1202 Maple St, Dayton OH" "35 Third St, Dayton OH" "640 Wayne Ave, Dayton OH" "12 Dock Ln, Troy OH" "88 Summit Blvd, Dayton OH" "301 Keowee St, Dayton OH")
pools=("COPY PAPER 500CT|GEL PENS BLK 12PK|STAPLES 5000CT|WHITEBOARD MARKERS|PACKING TAPE 2PK|FILE FOLDERS 25CT|STICKY NOTES 6PK" "WOOD SCREWS #8 BOX|DUCT TAPE|CABLE TIES 100CT|EXT CORD 25FT|AA BATTERIES 8PK|WORK GLOVES LG|UTILITY BLADES 10PK" "DRIP COFFEE LG|LATTE 12OZ|BAGEL W/ CREAM CHS|BLUEBERRY MUFFIN|COLD BREW 16OZ|BOX OF COFFEE 96OZ|OAT MILK ADD" "PAPER TOWELS 6PK|BOTTLED WATER 24PK|DISH SOAP|TRASH BAGS 30CT|HAND SANITIZER|COFFEE FILTERS|SUGAR 2LB" "COLOR PRINTS A4|B/W COPIES X200|SPIRAL BINDING|LAMINATING X10|POSTER 18X24|CARD STOCK 50CT|RUSH FEE" "BANANAS 3LB|SPARKLING WATER 12PK|GRANOLA BARS 18CT|PAPER PLATES 100CT|NAPKINS 250CT|ORANGE JUICE 1GAL|ICE 10LB" "TURKEY SANDWICH|VEGGIE WRAP|SOUP OF THE DAY|CHIPS|ICED TEA|COOKIE|SANDWICH PLATTER SM" "NOTEBOOKS 5PK|BALLPOINT PENS 24CT|DESK CALENDAR 2027|ENVELOPES #10 100CT|HIGHLIGHTERS 6PK|BINDER 2IN|LABELS 750CT" "LED BULB 4PK|WIRE NUTS 100CT|OUTLET COVER|ELECTRICAL TAPE|SURGE STRIP 6 OUTLET|14/2 WIRE 25FT|VOLTAGE TESTER")
fixes=('["merchant"]' '["date"]' '["tax"]' '["category"]' '["merchant", "category"]' '["total"]' '["category"]' '["date", "tax"]' '["merchant"]')
notes=("store name read as the slogan line" "date read as day first" "tax line read as an item" "category guessed as travel" "merchant read without the second word" "total read as the subtotal" "category guessed as meals" "date and tax both off by a line" "merchant read as the street name")

for i in 1 2 3 4 5 6 7 8 9; do
  id=$(printf 'r%02d' "$i")
  m="${merchants[$((i - 1))]}"
  a="${addresses[$((i - 1))]}"
  day=$(( 2 + i * 2 ))
  n=$(( 3 + (i * 2) % 5 ))
  IFS='|' read -r -a pool <<< "${pools[$((i - 1))]}"
  sub=0
  {
    printf '%s\n%s\n' "$m" "$a"
    printf 'TEL (937) 555-01%02d\n\n' "$(( 10 + i * 7 ))"
    printf '11/%02d/2026  %02d:%02d   REG %d  TXN %d\n\n' "$day" "$(( 8 + i ))" "$(( (i * 13) % 60 ))" "$(( 1 + i % 3 ))" "$(( 40210 + i * 317 ))"
    j=1
    while [ "$j" -le "$n" ]; do
      it="${pool[$((j - 1))]}"
      price=$(( 199 + (i * 371 + j * 533) % 1800 ))
      sub=$(( sub + price ))
      printf '%-24s %8s\n' "$it" "$(money "$price")"
      j=$(( j + 1 ))
    done
    tax=$(( sub * 75 / 1000 ))
    total=$(( sub + tax ))
    printf '\n%-24s %8s\n' "SUBTOTAL" "$(money "$sub")"
    printf '%-24s %8s\n' "TAX 7.5%" "$(money "$tax")"
    printf '%-24s %8s\n\n' "TOTAL" "\$$(money "$total")"
    printf 'VISA ************%d\nAPPROVED\n\nTHANK YOU\n' "$(( 1000 + i * 913 ))"
  } > "samples/$id.txt"
  meta "$id" "camera" "$(printf '2026-11-%02d' "$day")" "phone" "$(on_account "$i")" "${fixes[$((i - 1))]}" "${notes[$((i - 1))]}"
done

# r10, r11: fuel receipts printed at the pump.
cat > samples/r10.txt <<'TXT'
ROUTE 4 FUEL
2210 STATE RTE 4
FAIRBORN OH

PUMP 04
UNLEADED 87
GALLONS      11.482
PRICE/GAL     3.459
FUEL TOTAL  $ 39.72

VISA ************6478
AUTH 00417B
11/06/2026 07:14
THANK YOU
TXT
meta r10 camera 2026-11-06 phone "$(on_account 10)" '["category"]' "category guessed as supplies"

cat > samples/r11.txt <<'TXT'
MIAMI VALLEY TRAVEL PLAZA
I-75 EXIT 61

PUMP 11   DIESEL
GAL   18.906
$/GAL  3.899
TOTAL  $ 73.71

FLEET CARD ******3350
ODOMETER 48211
11/19/2026 16:52
TXT
meta r11 camera 2026-11-19 phone "$(on_account 11)" '["merchant"]' "merchant read as the exit line"

# r12, r13: receipts from a trip. A currency symbol is printed; no amount is.
cat > samples/r12.txt <<'TXT'
TÁXI LISBOA
RECIBO
Motorista n.º 4471
Data: 14/11/2026
De: Aeroporto
Para: Baixa
Valor: € ________
IVA incluído
Obrigado
TXT
meta r12 camera 2026-11-14 phone "$(on_account 12)" '["total", "merchant", "date"]' "user typed the amount on the review screen"

cat > samples/r13.txt <<'TXT'
THE GREY HERON
14 Marsh Lane
London SE1

CARD SLIP
CUSTOMER COPY
VISA DEBIT ************2291
AID A0000000031010
AMOUNT £ **.**
17/11/26 21:42
AUTH CODE 08113Z
PLEASE RETAIN FOR YOUR RECORDS
TXT
meta r13 camera 2026-11-17 phone "$(on_account 13)" '["total", "category"]' "user typed the amount on the review screen"

# r14: an emailed order confirmation shared into the app.
cat > samples/r14.txt <<'TXT'
From: orders@lumenparts.example
Subject: Your order LP-204881 has shipped
Date: Mon, 23 Nov 2026 10:02:11 -0500

Hi Priya,

Your order has shipped.

Order LP-204881
  2 x LED panel driver 40W        $ 31.00
  1 x Mounting bracket kit        $ 12.50
Shipping                          $  4.95
Tax                               $  4.72
Order total                       $ 84.17

Paid with Mastercard ending 7702.
Lumen Parts Co., 500 Industrial Pkwy, Columbus OH
TXT
meta r14 email 2026-11-23 phone "$(on_account 14)" '["category"]' "category left empty by the reader"
