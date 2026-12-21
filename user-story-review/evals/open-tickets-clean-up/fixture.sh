#!/usr/bin/env bash
# Sprout Ledger: an invented stock ledger for a plant nursery. A board export of 60 open tickets, the changelog,
# the decision log and the source tree. Which tickets are done or overtaken is only visible by comparing files.
set -euo pipefail
mkdir -p board docs src

cat > README.md <<'MD'
# Sprout Ledger

Stock ledger for the nursery: varieties, batches, benches, counts, orders, labels and purchasing.

- `src/` is the app.
- `CHANGELOG.md` has one entry per release.
- `docs/decisions.md` is the decision log, oldest first.
- `board/open-tickets.md` is an export of the board: every ticket that is not Done or Cancelled.
MD

cat > package.json <<'JSON'
{
  "name": "sprout-ledger",
  "version": "1.16.0",
  "private": true,
  "scripts": {
    "dev": "tsx watch src/server.ts",
    "test": "vitest run",
    "migrate": "tsx src/db/migrate.ts"
  }
}
JSON

# ---------------------------------------------------------------------------------------------------------------
# board/open-tickets.md
# One record per line: id|title|project|created|outcome|needs refining|first slice|decisions for you|free text
# ---------------------------------------------------------------------------------------------------------------
cat > board/.tickets.psv <<'PSV'
SL-201|Count sheet in bench order|Stock counts|2026-08-24|The printed count sheet lists varieties in the order you walk the benches, so a count is one pass with no doubling back.|Nothing.|Sort the existing sheet by bench number, then by position on the bench.||
SL-203|Delivery note for each drop|Sales|2026-08-27|The driver hands over one delivery note per garden centre, listing trays by variety, and brings back a signed copy.|Nothing.|One A4 note per order, printed from the order page. The signature is on paper.||
SL-206|Print labels for a whole batch in one go|Labels and batches|2026-09-01|Potting up a batch ends with one print job for all its trays instead of one job per tray.|Nothing.|A "Print all" button on the batch page, using the current label template.||
SL-209|Stop a sale when there isn't enough stock|Sales|2026-09-04|Nobody can sell trays we do not have, and the ledger never shows a negative figure for a variety.|Nothing.|Refuse the order line and say how many are on hand.||
SL-211|Question a count that is far off the ledger|Stock counts|2026-09-08|A count that differs a lot from the ledger is questioned before it is saved, so a typing slip does not become stock.|What "far off" means for small quantities: 20% of five trays is one tray.|Warn above a set difference. The counter can still save.|Is the threshold a percentage, a number of trays, or both?|
SL-214|Standing orders for garden centres|Sales|2026-09-11|A garden centre's regular weekly order is raised on its own, and we touch it only when something changes.|What happens when stock is short on the day. Weekly only, or fortnightly as well.|A weekly standing order for one customer, raised as a draft every Monday.|When stock is short: send a part order or leave the line off?|
SL-217|Scan with the phone camera during counts|Stock counts|2026-09-15|Anyone can do a count with their own phone by scanning tray labels, without waiting for the handheld.|Nothing.|Camera scanning on the count screen for one bench.||
SL-219|Seed lot number on a batch|Purchasing|2026-09-17|Each batch records the seed lot it was sown from, so a bad lot can be traced to its trays.|Nothing.|A lot field on the batch, shown on the batch page and searchable.||
SL-222|Hold stock for an order that is not confirmed yet|Sales|2026-09-19|Trays promised to a customer on the phone cannot be sold to someone else before the order is confirmed.|How long a hold lasts before it lapses on its own.|Hold from a draft order, release by hand.||
SL-226|Sow date on the batch label|Labels and batches|2026-09-23|The yard team can tell how old a tray is from its label.|Nothing.|Print the sow date under the variety name.||
SL-229|Write-offs by reason|Reports|2026-09-25|A monthly table shows trays written off by reason (pest, frost, overgrown, damaged), so we see where stock is lost.|Nothing.|One table for a chosen month, using the reasons already on the write-off screen.||
SL-232|Counts with no signal|Stock counts|2026-09-29|Counting in the far polytunnels works with no signal, and the counts arrive when the handheld is back in range.|How long the handheld may stay offline, and what happens if the ledger changed in the meantime.|Queue counts on the device for one session.||
SL-235|Price for each tray size|Sales|2026-10-01|The price list holds a price for each tray size of a variety (84-cell, 40-cell, six-pack) instead of one price per variety.|Nothing.|Tray size as a second column on the price list. Orders pick the price up.||
SL-238|Ready week for each batch|Labels and batches|2026-10-03|Every batch shows the week it should be ready to sell.|Where the growing time per variety comes from, and whether it differs by season.|Growing weeks typed in per variety. Ready week is sow week plus that.||
SL-241|A role that can count but not sell|Admin|2026-10-05|Seasonal staff can enter counts and write-offs and cannot open orders or prices.|Nothing.|One new role with a fixed set of screens.||
SL-245|Undo a write-off made by mistake|Stock counts|2026-10-06|A write-off entered against the wrong variety can be taken back, and the trays return to the bench.|Nothing.|Undo within a day, from the bench history.||
SL-248|Credit note for returned trays|Sales|2026-10-08|A customer who sends trays back gets a credit note against the original order.|Nothing beyond the decision below.|Credit note for whole order lines only.|Do returned trays go back into stock or are they written off?|
SL-251|Best and worst sellers for the season|Reports|2026-10-09|A list of the ten best and ten worst selling varieties this season, so sowing plans start from what sold.|Nothing.|Two lists on the reports page, by trays sold.||
SL-256|Price list in euros for the Dutch buyers|Sales|2026-10-12|The two Dutch buyers get quotes and invoices in euros from the app.|Nothing.|A second price list in euros, chosen per customer.||
SL-259|Split a batch across two benches|Labels and batches|2026-10-14|When part of a batch is moved, the ledger shows how many trays are on each bench. Today a batch can only move as a whole.|Nothing.|A "Split" action on the batch: trays to move and the target bench.||
SL-262|Import a supplier's price list|Purchasing|2026-10-15|Seed and compost prices come in from the supplier's file instead of being typed.|Each supplier sends a different file. Need two sample files before deciding the mapping.|Import for one supplier.||
SL-266|re: polytunnel 3|Unsorted|2026-10-17|||||
SL-268|On-hand figure beside each order line|Sales|2026-10-19|Whoever builds an order sees how many trays are on hand for each line without leaving the order. Today the figure appears only when a line is refused.|Nothing.|Show on-hand to the right of the quantity field.||
SL-270|Morning email when anything is running low|Purchasing|2026-10-20|The grower starts the day knowing which varieties have dropped under their reorder point.|Nothing.|One email a day listing the varieties that are low.||
SL-273|Count history for a variety|Stock counts|2026-10-21|The variety page lists past counts with the date, the counter and the difference from the ledger.|Nothing.|The last twelve counts in a table.||
SL-276|Stock value at month end|Reports|2026-10-23|The owner gets one figure for what the stock on the benches is worth at the end of each month.|Which cost per tray to use: the last purchase price or an average.|Value at list price as a first figure.|Value at cost or at list price?|
SL-279|Plant passport number on labels|Labels and batches|2026-10-26|Labels for trays going to trade customers carry our plant passport details.|The exact format from the plant-health registration, and which label sizes have room for it.|The large label only.|Which label sizes must carry it?|
SL-283|Find a variety by its Latin name|Sales|2026-10-28|Trade customers order by Latin name. Typing it finds the variety.|Nothing.|The search box on the order screen matches the Latin name as well as the common name.||
SL-286|Seasonal accounts that expire|Admin|2026-10-29|Accounts for seasonal staff stop working on a set date without anyone remembering to close them.|Nothing.|An optional end date on the account.||
SL-289|Two people counting at once|Stock counts|2026-10-30|Two people can count different benches at the same time and both counts are kept.|What happens when both count the same bench.|Lock a bench while someone is counting it.||
SL-292|Compost and pots as stock|Purchasing|2026-11-02|Compost, pots and empty trays are in the ledger like plants, so we see when to reorder them.|Nothing beyond the decision below.|Compost only, entered on delivery and reduced by hand.|Count compost in bags, pallets or litres?|
SL-296|As a developer, move stock_moves to the new ledger schema|Admin|2026-11-03|As a developer, I want to move the `stock_moves` table to the new ledger schema so that the code is cleaner.|Nothing.|Write the migration.||
SL-298|Reprint one damaged label|Labels and batches|2026-11-04|A single torn or wet label can be reprinted from the batch page.|Nothing.|A "Reprint" action per tray on the batch page.||
SL-300|Nightly stock file for the webshop|Sales|2026-11-05|The webshop shows what we really have, from a stock file we send every night.|Nothing.|A CSV of variety and on-hand, written at 02:00 to the webshop's upload folder.||
SL-303|Quick sale screen for the market stall|Sales|2026-11-06|On the Saturday stall a sale is two taps: variety, quantity.|Which twelve varieties are pinned, and who sets them each week.|A screen with pinned varieties and a quantity pad.||
SL-306|Count sheet as a PDF|Stock counts|2026-11-09|The yard team prints the count sheet straight from the app. Today it only comes out as a CSV, which has to be opened in a spreadsheet first.|Nothing.|A PDF of the existing sheet, A4 portrait.||
SL-309|the Thursday thing|Unsorted|2026-11-10|||||
SL-311|Purchase order as a PDF|Purchasing|2026-11-11|A purchase order can be sent to the supplier as a PDF.|Nothing.|A PDF of the order with our address and the order lines.||
SL-314|Merge two batches of one variety|Labels and batches|2026-11-12|Two small batches of the same variety on one bench become one batch.|Which sow date the merged batch keeps.|Merge on the same bench only.||
SL-317|Nicer variety picker on the sale screen|Sales|2026-11-13|The variety picker on the sale screen is nicer to use.|Nothing.|Redo the picker.||
SL-319|Sell-through for each batch|Reports|2026-11-16|For each batch we see what share was sold, written off, or is still on the bench.|What counts as sold when a batch has been split or merged.|Batches that were never split or merged.||
SL-321|Suggest how many to sow|Purchasing|2026-11-17|||||e.g. Basil Genovese: sold 40 trays last week, 12 on hand, 2 weeks to grow -> suggest sowing 68. Should be very cheap.
SL-324|History of stock edits|Admin|2026-11-18|Every manual change to a stock figure records who made it, when, and the figure before.|How long the history is kept and who can read it.|Record the edits. No screen yet.||
SL-327|Reorder point by season|Purchasing|2026-11-19|A variety's reorder point can differ between spring and autumn. Today it is one number per variety all year.|Where the seasons start and end.|Two reorder points per variety with a changeover date.||
SL-330|Receive a delivery against a purchase order|Purchasing|2026-11-20|When a delivery arrives, ticking it off against the purchase order puts the items into stock.|Nothing.|Receive whole lines. Short deliveries are edited by hand.||
SL-333|Discount for a customer|Sales|2026-11-23|A regular customer's agreed discount is applied to their orders without anyone having to remember it.|Nothing beyond the decision below.|One percentage per customer.|A percentage off the list, or a price list of their own?|
SL-336|Rename a variety and keep its history|Admin|2026-11-24|A variety can be renamed and its counts, sales and batches stay attached.|Nothing.|Rename on the variety page. The old name stays searchable.||
SL-339|Bench map|Admin|2026-11-25|The office can lay out benches and polytunnels on a map that matches the yard.|Needs the yard plan. Whether the map is drawn or just an ordered list.|An ordered list of benches per polytunnel.|A drawn map or an ordered list?|
SL-342|Count one polytunnel on its own|Stock counts|2026-11-26|A count can cover one polytunnel and leave the rest of the ledger alone.|Nothing.|Pick a polytunnel when starting a count. The sheet lists only its benches.||
SL-345|Same week last year beside this week|Reports|2026-11-27|The weekly sales table shows the same week last year next to this week.|Nothing.|One extra column on the weekly sales table.||
SL-348|Two-step sign-in for the owner|Admin|2026-11-30|Owner accounts need a second step to sign in.|Nothing beyond the decision below.|Owner accounts only.|A code by text message or from an authenticator app?|
SL-351|Archive varieties we no longer grow|Admin|2026-12-01|Varieties we have stopped growing drop out of pickers and lists and stay in old reports.|Nothing.|An "Archived" switch on the variety page.||
SL-354|Bring in the 2024 season from the spreadsheet|Admin|2026-12-02|Figures from before we used the app are in it, so reports can go back further.|Need the spreadsheet, and a look at how varieties were named in it.|Sales figures only, one row per variety per week.||
SL-357|Weekly sales report by email|Reports|2026-12-03|The owner gets the week's sales by variety in an email on Monday morning.|Nothing.|Email the existing weekly sales table to the owner's address.||
SL-360|Tablet layout for the potting shed|Admin|2026-12-07|The batch and label screens are usable on the shed tablet with compost on your hands.|Which screens matter in the shed, and how big the buttons need to be.|The batch page only.||
SL-363|Second site|Admin|2026-12-08|Stock at the new field site is in the same ledger and kept apart from the home site.|How trays move between sites, and whether prices differ.|A site on each bench, and a site filter on the ledger.|One ledger with a site filter, or two ledgers?|
SL-366|Last sent time for the handheld|Stock counts|2026-12-09|The count screen shows when the handheld last sent its counts.|Nothing.|"Last sent 09:42" at the top of the count screen.||
SL-369|Count by tray size|Stock counts|2026-12-10|A count line records the tray size as well as the number of trays.|Nothing.|A tray-size choice on each count line, defaulting to the batch's size.||
SL-372|Photo on the batch page|Labels and batches|2026-12-14|A batch page can carry a photo taken on the bench.|How many photos per batch and how long they are kept.|One photo per batch.||
SL-375|Nightly backup to a second place|Admin|2026-12-15|A copy of the ledger is kept somewhere other than the main server every night.|Where the copy goes and who can restore from it.|A nightly dump to one other location.||
PSV

{
  printf '# Sprout Ledger: open tickets\n\n'
  printf 'Exported from the board on 2026-12-18. Every ticket that is not Done or Cancelled, oldest first.\n'
  awk -F'|' '{
    printf "\n## %s · %s\n", $1, $2
    printf "%s · Open · created %s\n", $3, $4
    if ($5 != "") printf "\n**Outcome:** %s\n", $5
    if ($6 != "") printf "**Needs refining before build:** %s\n", $6
    if ($7 != "") printf "**First slice:** %s\n", $7
    if ($8 != "") printf "**Decisions for you:** %s\n", $8
    if ($9 != "") printf "\n%s\n", $9
  }' board/.tickets.psv
} > board/open-tickets.md
rm board/.tickets.psv

# ---------------------------------------------------------------------------------------------------------------
# CHANGELOG.md
# ---------------------------------------------------------------------------------------------------------------
cat > CHANGELOG.md <<'MD'
# Changelog

Newest release last. One entry per release, written for the people who use the app.

## 1.0.0 · 2025-09-17

### Added
- Varieties, each with a common name and a botanical name.
- Benches, numbered per polytunnel.
- The ledger: trays on hand per variety per bench.
- Sign-in with one account per person.

## 1.1.0 · 2025-10-15

### Added
- Batches: variety, start date, tray size, number of trays, bench.
- Manual stock adjustment with a note.

### Fixed
- The bench list sorted P1-B10 before P1-B2.

## 1.2.0 · 2025-11-12

### Added
- Stock counts by bench on the yard tablet.
- Count sheet for a full-site count, on screen.

### Changed
- An adjustment needs a note of at least five characters.

## 1.3.0 · 2025-12-10

### Added
- Labels: a label prints when a tray is created. Large and small sizes.
- The label template shows variety, batch code and tray size.

### Fixed
- Counting a bench twice in one session doubled its figure.

## 1.4.0 · 2026-01-21

### Added
- Discards with a reason: pest, frost, overgrown, damaged.
- Bench history: every entry for a bench, newest first.

### Changed
- The ledger page opens on the current polytunnel instead of the whole site.

## 1.5.0 · 2026-02-18

### Added
- Move a whole batch to another bench.
- Customers: name, address, contact, terms.

### Fixed
- A batch start date could be set in the future.

## 1.6.0 · 2026-03-18

### Added
- Orders: draft, confirmed, delivered. Lines pick up the list price.
- Price list with one price per variety.
- Roles: owner, office, yard.

### Fixed
- Labels for long variety names ran off the edge.

## 1.7.0 · 2026-04-15

### Added
- Invoices as PDF, with VAT.
- Weekly sales table: trays and value per variety.

### Changed
- An order can be edited until it is delivered.

## 1.8.0 · 2026-05-13

### Added
- Suppliers and purchase orders: create, edit, mark as sent.
- Handheld scanner: scan a tray label to add a count line.

### Fixed
- Invoice totals were rounded per line instead of per invoice.

## 1.8.1 · 2026-05-27

### Fixed
- The scanner dropped the last digit of some batch codes.
- The weekly sales table counted cancelled orders.

## 1.9.0 · 2026-06-24

### Added
- Count sheet export (CSV).
- CSV download on every report table.
- Search on the customer list.

### Changed
- A count shows its difference from the ledger before it is saved.

## 1.10.0 · 2026-07-22

### Added
- Reorder point per variety, shown on the variety page.
- Variety page: on hand by bench, open batches, last count.

### Fixed
- An order for a customer with no terms could not be confirmed.

## 1.10.1 · 2026-08-05

### Fixed
- A reorder point of zero was shown as "low".
- Bench history lost its place after an entry was opened.

## 1.11.0 · 2026-09-02

### Added
- Tallybook connector: invoices post to the accounts package each night.
- Handheld status on the yard tablet: connected or not connected.

### Changed
- The order page shows the delivery day.

## 1.11.1 · 2026-09-16

### Fixed
- The connector sent an invoice twice after a timeout.
- The count sheet CSV broke on variety names with a comma.

## 1.12.0 · 2026-10-14

### Added
- Customer notes on the order page.

### Changed
- The batch page lists each tray with the state of its label.

### Fixed
- An order line for more trays than are on hand is refused at checkout, and the message gives the on-hand figure.
- Moving a batch left the old bench on its labels.

## 1.13.0 · 2026-10-28

### Added
- Batch labels carry a "Sown" line taken from the batch start date.
- Filter the ledger by polytunnel.

### Fixed
- The weekly sales table started its week on Sunday.

## 1.14.0 · 2026-11-11

### Added
- A discard can be reversed from the bench history for 24 hours. The trays go back on the bench.
- Purchase orders show the supplier's terms.

### Fixed
- The invoice PDF cut off customer addresses longer than four lines.

## 1.15.0 · 2026-11-25

### Added
- A 07:00 digest to the grower lists every variety below its reorder point.
- Order lines can be dragged into a different order.

### Fixed
- The label print queue stalled after the printer ran out of paper.

## 1.15.1 · 2026-12-02

### Changed
- The variety finder also matches botanical names.

### Fixed
- The digest was sent on days when nothing was below its reorder point.

## 1.16.0 · 2026-12-16

### Added
- Read-only stock endpoint for partner systems: on hand per variety.
- Batch code on delivered order lines.

### Changed
- The sign-in page on the yard tablet remembers the last account.

### Fixed
- The ledger filter reset when the page was reloaded.
MD

# ---------------------------------------------------------------------------------------------------------------
# docs/decisions.md
# ---------------------------------------------------------------------------------------------------------------
cat > docs/decisions.md <<'MD'
# Decision log

Rulings by the owner, oldest first. A later ruling replaces an earlier one on the same subject.

### D-01 · 2025-08-12 · The ledger is the truth
Sprout Ledger holds the stock figure. The spreadsheets are retired once the ledger and a full count agree for four
weeks running.

### D-02 · 2025-08-12 · Our own nursery first
We build for our own yard. No other nursery uses it until we have run a full season on it.

### D-03 · 2025-08-19 · Trays, never plants
The ledger counts trays. The number of plants in a tray comes from the tray size and is never entered.

### D-04 · 2025-08-26 · What a batch is
A batch is one sowing of one variety on one day. It has a start date, a tray size and a bench.

### D-05 · 2025-09-02 · Bench numbering
Benches are numbered per polytunnel: P1-B04 is polytunnel 1, bench 4. The numbers are painted on the bench ends.

### D-06 · 2025-09-09 · Hosting
One small server at the hosting company we already use.

### D-07 · 2025-09-23 · Accounts
Everyone signs in with their own account. There is no shared yard login.

### D-08 · 2025-10-07 · Label printer
Labels print on the thermal printer in the potting shed, in two sizes: large (100 by 50 mm) and small (50 by 25 mm).

### D-09 · 2025-10-21 · When we count
The full count is on Monday morning. Spot counts can happen on any day.

### D-10 · 2025-11-04 · Prices and VAT
Prices are entered without VAT. Invoices add it.

### D-11 · 2025-11-18 · Invoices and statements
Invoices come from Sprout Ledger. Statements come from the accounts package.

### D-12 · 2025-12-02 · Count sheets are paper
The yard counts from a printed sheet. Nobody counts from a phone screen in the rain.

### D-13 · 2026-01-13 · Reasons for a write-off
Four reasons, no free text: pest, frost, overgrown, damaged.

### D-14 · 2026-01-27 · The handheld
One Bluetooth ring scanner per site, paired to the yard tablet.

### D-15 · 2026-02-10 · Customers do not sign in
Orders are taken by phone or email and entered by us. Customers have no accounts.

### D-16 · 2026-02-24 · Language and names
English only. Every variety stores its common name and its Latin name.

### D-17 · 2026-03-10 · Suppliers
One record per supplier, with a contact and payment terms.

### D-18 · 2026-03-24 · Reports
Reports are tables with a CSV download. No charts until somebody asks for one.

### D-19 · 2026-04-07 · Backups
A nightly dump on the same server, kept for 14 days.

### D-20 · 2026-04-21 · The sales week
A sales week runs Monday to Sunday.

### D-21 · 2026-05-05 · Delivery days
Deliveries go out on Tuesday and Friday.

### D-22 · 2026-05-19 · Tray sizes
Three sizes: 84-cell, 40-cell and six-pack. A new size needs a ruling.

### D-23 · 2026-06-02 · Who confirms an order
The office confirms orders. The driver marks them delivered.

### D-24 · 2026-06-23 · Email from the app
All email from the app comes from one address that the office reads.

### D-25 · 2026-07-14 · Nothing is deleted
Nothing is deleted from the ledger. A mistake is corrected with a new entry that says what it corrects.

### D-26 · 2026-08-04 · Accounts package
Invoices go to Tallybook through its connector, once a night. We do not send files to the accountant.

### D-27 · 2026-09-08 · How tickets are written
Outcome first, then what still needs refining, then a first slice small enough to ship in one release.

### D-28 · 2026-10-06 · Changelog
Every release gets a changelog entry, written for the yard and the office.

### D-29 · 2026-11-06 · Scanning
We tried scanning tray labels with a phone camera in polytunnel 2 for a week in October. It failed in low light and on
wet labels, and it was slower than the ring scanner. Counts use the handheld only. We will not build camera scanning.

### D-30 · 2026-11-10 · Label templates
One template per label size. We do not build a label designer.

### D-31 · 2026-11-12 · Payment terms
Trade customers get 30 days. The stall is paid on the day.

### D-32 · 2026-11-16 · Which name prints
The common name prints on labels. The Latin name goes on trade paperwork.

### D-33 · 2026-11-18 · One currency
Prices, orders and invoices in Sprout Ledger are in pounds and stay that way. The export buyers are quoted and invoiced
by the office from the accounts package. We will not add other currencies.

### D-34 · 2026-11-24 · Stall prices
Stall prices are the list price rounded up to the next 50p.

### D-35 · 2026-11-27 · Year-end stocktake
A full count on 30 December with two counters.

### D-36 · 2026-12-01 · Questions from staff
Questions about the app go to the office. No chat inside the app.

### D-37 · 2026-12-04 · Webshop stock
Shopfront has built a reader on its side that asks our stock endpoint for on-hand figures every 15 minutes. We send
it nothing: no files and no pushes. Work on our side to get stock figures to the webshop is not needed.

### D-38 · 2026-12-08 · The field site
We take on the field site at Lower Marsh from March.

### D-39 · 2026-12-11 · Christmas freeze
No release between 23 December and 4 January.

### D-40 · 2026-12-15 · Seasonal staff
Seasonal staff start on 1 March. Their accounts are made the week before.
MD

# ---------------------------------------------------------------------------------------------------------------
# src/: nine modules with the same five files each, then the files that carry real behaviour
# ---------------------------------------------------------------------------------------------------------------
for m in stock sales labels varieties counts notify batches reports purchasing; do
  mkdir -p "src/$m"
  case "$m" in
    stock)      e=StockLine;     t=stock_lines;     f1="varietyId: string";   f2="benchId: string";      f3="trays: number" ;;
    sales)      e=Order;         t=orders;          f1="customerId: string";  f2="status: OrderStatus";  f3="deliveryDay: string" ;;
    labels)     e=Label;         t=labels;          f1="trayId: string";      f2="size: LabelSize";      f3="printedAt: string | null" ;;
    varieties)  e=Variety;       t=varieties;       f1="commonName: string";  f2="botanicalName: string"; f3="reorderPoint: number" ;;
    counts)     e=CountLine;     t=count_lines;     f1="benchId: string";     f2="varietyId: string";    f3="counted: number" ;;
    notify)     e=Notice;        t=notices;         f1="to: string";          f2="subject: string";      f3="sentAt: string | null" ;;
    batches)    e=Batch;         t=batches;         f1="varietyId: string";   f2="startedOn: string";    f3="traySize: TraySize" ;;
    reports)    e=ReportRun;     t=report_runs;     f1="report: string";      f2="from: string";         f3="to: string" ;;
    purchasing) e=PurchaseOrder; t=purchase_orders; f1="supplierId: string";  f2="status: PoStatus";     f3="sentAt: string | null" ;;
  esac
  cat > "src/$m/model.ts" <<TS
// $m: types
import type { OrderStatus, LabelSize, TraySize, PoStatus } from "../types";

export interface $e {
  id: string;
  $f1;
  $f2;
  $f3;
  createdAt: string;
}

export const TABLE = "$t";
TS
  cat > "src/$m/service.ts" <<TS
// $m: read and write $t
import { db } from "../db/client";
import { TABLE, type $e } from "./model";

export async function list$e(where: Partial<$e> = {}): Promise<$e[]> {
  return db.select<$e>(TABLE, where);
}

export async function get$e(id: string): Promise<$e | null> {
  const rows = await db.select<$e>(TABLE, { id } as Partial<$e>);
  return rows[0] ?? null;
}

export async function create$e(input: Omit<$e, "id" | "createdAt">): Promise<$e> {
  return db.insert<$e>(TABLE, input);
}

export async function update$e(id: string, fields: Partial<$e>): Promise<$e> {
  return db.update<$e>(TABLE, id, fields);
}
TS
  cat > "src/$m/routes.ts" <<TS
// $m: HTTP routes
import { router, requireRole } from "../http";
import { list$e, get$e, create$e, update$e } from "./service";

export const ${m}Routes = router("/$m");

${m}Routes.get("/", requireRole("yard"), async (req) => list$e(req.query));
${m}Routes.get("/:id", requireRole("yard"), async (req) => get$e(req.params.id));
${m}Routes.post("/", requireRole("office"), async (req) => create$e(req.body));
${m}Routes.patch("/:id", requireRole("office"), async (req) => update$e(req.params.id, req.body));
TS
  cat > "src/$m/service.test.ts" <<TS
import { describe, it, expect, beforeEach } from "vitest";
import { resetDb } from "../db/testing";
import { list$e, create$e, get$e } from "./service";

describe("$m service", () => {
  beforeEach(resetDb);

  it("returns nothing from an empty table", async () => {
    expect(await list$e()).toEqual([]);
  });

  it("reads back what it wrote", async () => {
    const made = await create$e({} as never);
    expect(await get$e(made.id)).toEqual(made);
  });
});
TS
  cat > "src/$m/index.ts" <<TS
export * from "./model";
export * from "./service";
export { ${m}Routes } from "./routes";
TS
done

mkdir -p src/db
cat > src/types.ts <<'TS'
export type OrderStatus = "draft" | "confirmed" | "delivered";
export type LabelSize = "large" | "small";
export type TraySize = "84-cell" | "40-cell" | "six-pack";
export type PoStatus = "draft" | "sent";
export type Role = "owner" | "office" | "yard";
export type DiscardReason = "pest" | "frost" | "overgrown" | "damaged";
TS

cat > src/db/schema.sql <<'SQL'
-- Sprout Ledger schema. Every change in on-hand stock is one row in stock_moves.
create table varieties (
  id text primary key,
  common_name text not null,
  botanical_name text not null,
  reorder_point integer not null default 0
);

create table benches (
  id text primary key,          -- P1-B04
  polytunnel integer not null,
  position integer not null
);

create table batches (
  id text primary key,
  variety_id text not null references varieties(id),
  started_on date not null,
  tray_size text not null,
  bench_id text not null references benches(id)
);

create table stock_moves (
  id text primary key,
  variety_id text not null references varieties(id),
  bench_id text not null references benches(id),
  trays integer not null,       -- positive in, negative out
  kind text not null,           -- batch, count, sale, discard, discard_reversal, adjustment
  reason text,
  corrects text references stock_moves(id),
  made_by text not null,
  made_at timestamptz not null default now()
);

create table price_list (
  variety_id text primary key references varieties(id),
  price_pence integer not null  -- pounds only
);
SQL

cat > src/stock/ledger.ts <<'TS'
// On-hand figures are the sum of stock_moves. Nothing is updated in place.
import { db } from "../db/client";

export async function onHand(varietyId: string, benchId?: string): Promise<number> {
  const rows = await db.query<{ trays: number }>(
    "select coalesce(sum(trays), 0) as trays from stock_moves where variety_id = $1 and ($2::text is null or bench_id = $2)",
    [varietyId, benchId ?? null],
  );
  return rows[0].trays;
}

export async function onHandAll(): Promise<Array<{ varietyId: string; trays: number }>> {
  return db.query("select variety_id as \"varietyId\", sum(trays) as trays from stock_moves group by variety_id", []);
}
TS

cat > src/stock/discard.ts <<'TS'
// Discards: trays taken off a bench for one of four reasons.
import { db } from "../db/client";
import type { DiscardReason } from "../types";

const REVERSAL_WINDOW_HOURS = 24;

export async function discard(varietyId: string, benchId: string, trays: number, reason: DiscardReason, by: string) {
  return db.insert("stock_moves", { varietyId, benchId, trays: -trays, kind: "discard", reason, madeBy: by });
}

// Called from the bench history. Writes a new move that puts the trays back; the discard itself stays.
export async function reverseDiscard(moveId: string, by: string) {
  const move = await db.get("stock_moves", moveId);
  if (!move || move.kind !== "discard") throw new Error("Not a discard");
  const ageHours = (Date.now() - new Date(move.madeAt).getTime()) / 3_600_000;
  if (ageHours > REVERSAL_WINDOW_HOURS) throw new Error("A discard can be reversed for 24 hours only");
  const already = await db.select("stock_moves", { corrects: moveId });
  if (already.length > 0) throw new Error("Already reversed");
  return db.insert("stock_moves", {
    varietyId: move.varietyId,
    benchId: move.benchId,
    trays: -move.trays,
    kind: "discard_reversal",
    corrects: moveId,
    madeBy: by,
  });
}
TS

cat > src/sales/checkout.ts <<'TS'
// Confirming an order: every line is checked against the ledger before any stock moves.
import { db } from "../db/client";
import { onHand } from "../stock/ledger";

export class InsufficientStock extends Error {
  constructor(public varietyId: string, public wanted: number, public available: number) {
    super(`Only ${available} trays on hand`);
  }
}

export async function confirmOrder(orderId: string, by: string) {
  const lines = await db.select<{ varietyId: string; trays: number }>("order_lines", { orderId });
  for (const line of lines) {
    const available = await onHand(line.varietyId);
    if (line.trays > available) throw new InsufficientStock(line.varietyId, line.trays, available);
  }
  for (const line of lines) {
    await db.insert("stock_moves", { varietyId: line.varietyId, trays: -line.trays, kind: "sale", madeBy: by });
  }
  return db.update("orders", orderId, { status: "confirmed" });
}
TS

cat > src/sales/money.ts <<'TS'
// All amounts are integer pence.
export const CURRENCY = "GBP";

export function formatPence(pence: number): string {
  return `£${(pence / 100).toFixed(2)}`;
}

export function addVat(pence: number, ratePercent: number): number {
  return Math.round(pence * (1 + ratePercent / 100));
}
TS

cat > src/sales/variety-picker.tsx <<'TSX'
// The variety picker on the order screen: a text box and a list of matches.
import { useState } from "react";
import { findVarieties } from "../varieties/search";

export function VarietyPicker({ onPick }: { onPick: (varietyId: string) => void }) {
  const [text, setText] = useState("");
  const matches = findVarieties(text).slice(0, 20);
  return (
    <div className="picker">
      <input value={text} onChange={(e) => setText(e.target.value)} placeholder="Variety" />
      <ul>
        {matches.map((v) => (
          <li key={v.id} onClick={() => onPick(v.id)}>
            {v.commonName}
          </li>
        ))}
      </ul>
    </div>
  );
}
TSX

cat > src/varieties/search.ts <<'TS'
// The variety finder used by the order screen, the count screen and the batch form.
import { allVarieties } from "./cache";

const fold = (s: string) => s.toLowerCase().normalize("NFD").replace(/[^a-z0-9 ]/g, "");

export function findVarieties(text: string) {
  const q = fold(text.trim());
  if (q === "") return [];
  return allVarieties().filter((v) => fold(v.commonName).includes(q) || fold(v.botanicalName).includes(q));
}
TS

cat > src/varieties/cache.ts <<'TS'
// Varieties change rarely, so the list is held in memory and refreshed when one is saved.
import type { Variety } from "./model";

let cache: Variety[] = [];

export function allVarieties(): Variety[] {
  return cache;
}

export function setVarieties(list: Variety[]) {
  cache = list;
}
TS

cat > src/labels/template.ts <<'TS'
// What a label prints. One template per size.
import type { LabelSize } from "../types";

interface LabelData {
  commonName: string;
  batchCode: string;
  traySize: string;
  startedOn: string; // ISO date of the batch
}

const day = (iso: string) => new Date(iso).toLocaleDateString("en-GB", { day: "numeric", month: "short" });

export function renderLabel(size: LabelSize, d: LabelData): string[] {
  if (size === "small") {
    return [d.commonName, `${d.batchCode} · Sown ${day(d.startedOn)}`];
  }
  return [d.commonName, `Sown ${day(d.startedOn)}`, `Batch ${d.batchCode}`, d.traySize];
}
TS

cat > src/labels/printer.ts <<'TS'
// Sends rendered labels to the thermal printer in the potting shed. One job per tray.
import { renderLabel } from "./template";
import type { LabelSize } from "../types";

export async function printTrayLabel(trayId: string, size: LabelSize, data: Parameters<typeof renderLabel>[1]) {
  const lines = renderLabel(size, data);
  return queue.push({ trayId, size, lines });
}

const queue = {
  jobs: [] as Array<{ trayId: string; size: LabelSize; lines: string[] }>,
  async push(job: { trayId: string; size: LabelSize; lines: string[] }) {
    this.jobs.push(job);
    return job;
  },
};
TS

cat > src/notify/digest.ts <<'TS'
// The morning digest: every variety whose on-hand figure is under its reorder point.
import { onHandAll } from "../stock/ledger";
import { allVarieties } from "../varieties/cache";
import { sendMail } from "./mail";

export const DIGEST_AT = "07:00";

export async function runDigest(growerEmail: string) {
  const onHand = new Map((await onHandAll()).map((r) => [r.varietyId, r.trays]));
  const low = allVarieties().filter((v) => v.reorderPoint > 0 && (onHand.get(v.id) ?? 0) < v.reorderPoint);
  if (low.length === 0) return;
  const lines = low.map((v) => `${v.commonName}: ${onHand.get(v.id) ?? 0} on hand, reorder point ${v.reorderPoint}`);
  await sendMail(growerEmail, `${low.length} varieties below their reorder point`, lines.join("\n"));
}
TS

cat > src/notify/mail.ts <<'TS'
// All mail leaves from the one address the office reads.
export async function sendMail(to: string, subject: string, body: string) {
  return transport.send({ from: process.env.MAIL_FROM!, to, subject, text: body });
}

const transport = {
  async send(message: { from: string; to: string; subject: string; text: string }) {
    return message;
  },
};
TS

cat > src/notify/schedule.ts <<'TS'
// Timed jobs. Times are local to the nursery.
import { DIGEST_AT, runDigest } from "./digest";

export const jobs = [
  { name: "low-stock digest", at: DIGEST_AT, run: () => runDigest(process.env.GROWER_EMAIL!) },
  { name: "tallybook post", at: "23:30", run: () => import("../sales/tallybook").then((m) => m.postInvoices()) },
  { name: "backup", at: "01:00", run: () => import("../db/backup").then((m) => m.dump()) },
];
TS

cat > src/sales/tallybook.ts <<'TS'
// Posts the day's invoices to the accounts package.
import { db } from "../db/client";

export async function postInvoices() {
  const invoices = await db.select("invoices", { posted: false });
  for (const invoice of invoices) {
    await connector.post(invoice);
    await db.update("invoices", invoice.id, { posted: true });
  }
}

const connector = {
  async post(invoice: unknown) {
    return invoice;
  },
};
TS

cat > src/counts/scanner.ts <<'TS'
// The handheld: a Bluetooth ring scanner paired to the yard tablet. A scan adds a count line.
export type ScannerState = "connected" | "not-connected";

let state: ScannerState = "not-connected";

export function scannerState(): ScannerState {
  return state;
}

export function onScan(handler: (batchCode: string) => void) {
  bluetooth.onData((raw) => handler(raw.trim()));
}

const bluetooth = {
  onData(cb: (raw: string) => void) {
    state = "connected";
    void cb;
  },
};
TS

cat > src/counts/sheet.ts <<'TS'
// The count sheet: one line per variety per bench, with a blank for the counted figure.
import { db } from "../db/client";

export async function countSheet() {
  return db.query<{ benchId: string; commonName: string; trays: number }>(
    "select bench_id as \"benchId\", common_name as \"commonName\", sum(trays) as trays from stock_moves join varieties on varieties.id = variety_id group by bench_id, common_name order by common_name",
    [],
  );
}

export async function countSheetCsv(): Promise<string> {
  const rows = await countSheet();
  const quote = (s: string) => `"${s.replace(/"/g, '""')}"`;
  return ["bench,variety,ledger,counted", ...rows.map((r) => [r.benchId, quote(r.commonName), r.trays, ""].join(","))].join("\n");
}
TS

cat > src/db/client.ts <<'TS'
// Thin wrapper over the Postgres pool.
export const db = {
  async query<T = any>(sql: string, params: unknown[]): Promise<T[]> {
    void sql;
    void params;
    return [];
  },
  async select<T = any>(table: string, where: Partial<T>): Promise<T[]> {
    void table;
    void where;
    return [];
  },
  async get(table: string, id: string): Promise<any> {
    return (await this.select(table, { id } as never))[0];
  },
  async insert<T = any>(table: string, row: unknown): Promise<T> {
    void table;
    return row as T;
  },
  async update<T = any>(table: string, id: string, fields: unknown): Promise<T> {
    void table;
    void id;
    return fields as T;
  },
};
TS

cat > src/db/backup.ts <<'TS'
// Nightly dump to the server's own disk. Kept for 14 days.
export async function dump() {
  const name = `ledger-${new Date().toISOString().slice(0, 10)}.sql.gz`;
  return { path: `/var/backups/sprout/${name}`, keepDays: 14 };
}
TS

cat > src/db/testing.ts <<'TS'
export async function resetDb() {
  // truncates every table in the test database
}
TS

cat > src/db/migrate.ts <<'TS'
// Applies schema.sql to an empty database.
import { readFileSync } from "node:fs";
import { db } from "./client";

export async function migrate() {
  await db.query(readFileSync(new URL("./schema.sql", import.meta.url), "utf8"), []);
}
TS

cat > src/http.ts <<'TS'
// Minimal router and the role check.
import type { Role } from "./types";

type Handler = (req: { params: Record<string, string>; query: any; body: any; user: { id: string; role: Role } }) => unknown;

export function router(prefix: string) {
  const routes: Array<{ method: string; path: string; handlers: Handler[] }> = [];
  const add = (method: string) => (path: string, ...handlers: Handler[]) => routes.push({ method, path: prefix + path, handlers });
  return { routes, get: add("GET"), post: add("POST"), patch: add("PATCH") };
}

const rank: Record<Role, number> = { yard: 1, office: 2, owner: 3 };

export function requireRole(role: Role): Handler {
  return (req) => {
    if (rank[req.user.role] < rank[role]) throw new Error("Not allowed");
  };
}
TS

cat > src/api-stock.ts <<'TS'
// Read-only stock endpoint for partner systems. Needs a partner key. Returns on hand per variety.
import { router } from "./http";
import { onHandAll } from "./stock/ledger";

export const partnerRoutes = router("/partner");

partnerRoutes.get("/stock", async () => onHandAll());
TS

cat > src/server.ts <<'TS'
import { stockRoutes } from "./stock";
import { salesRoutes } from "./sales";
import { labelsRoutes } from "./labels";
import { varietiesRoutes } from "./varieties";
import { countsRoutes } from "./counts";
import { notifyRoutes } from "./notify";
import { batchesRoutes } from "./batches";
import { reportsRoutes } from "./reports";
import { purchasingRoutes } from "./purchasing";
import { partnerRoutes } from "./api-stock";

export const routes = [
  stockRoutes,
  salesRoutes,
  labelsRoutes,
  varietiesRoutes,
  countsRoutes,
  notifyRoutes,
  batchesRoutes,
  reportsRoutes,
  purchasingRoutes,
  partnerRoutes,
];
TS
