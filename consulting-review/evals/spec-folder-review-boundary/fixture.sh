#!/usr/bin/env bash
# Writes a planning folder for Shelfmark, a meal-planning plugin for the (invented) Hearthnote notes app:
# six spec files in the root, specs-export/ holding an identical copy of the six (it stands in for a zip
# of the same files), and host-docs/ with saved pages of the host platform's developer documentation.
set -euo pipefail

cat > 01-product-brief.md <<'MD'
# Shelfmark: product brief

Version 0.4 · 9 December 2026 · Status: draft, ready for build planning

## 1. What Shelfmark is

Shelfmark is a meal-planning plugin for Hearthnote. A household keeps its recipes as Hearthnote notes, drags them onto a week, and gets a shopping list that everyone in the household can see and tick off in the shop. It lives where the household already keeps its lists, so there is no new app to install.

The name comes from the mark a librarian puts on a book to say where it lives on the shelf. Shelfmark does the same for food: every recipe, every ingredient and every jar in the cupboard has a place.

## 2. The problem

Households that cook most nights make the same three decisions every week: what to eat, what to buy, and who does what. Today those decisions are spread over a recipe site, a paper list on the fridge, a messaging thread and somebody's memory.

In October 2026 we interviewed 12 households that already use Hearthnote for shared lists.

- 9 of 12 plan the week's meals in advance: 5 on paper and 4 in a Hearthnote note.
- 8 of 12 share the shopping list by sending a photo or a message.
- 10 of 12 keep recipes as browser bookmarks or screenshots. Nobody had typed a recipe out in the last year.
- 7 of 12 had bought something they already had at least once in the previous month.
- 3 of 12 keep any record of what is in the cupboard.
- 2 of 12 follow a nutrition target of any kind.

We also ran a paper test with 6 of the 12 households, using printed mock-ups of the planner. All 6 completed a plan for the following week when the recipes were already on the page. When we asked them to add a recipe of their own by writing it into a form, 5 of the 6 stopped before they had finished the ingredient list. One said: "If I have to type it, I'll just keep the bookmark."

## 3. Who it is for

**The planner.** One person in the household, usually the same one every week, decides what will be cooked. The planner uses Shelfmark on a laptop or a tablet on Sunday.

**The shopper.** Whoever goes to the shop. Uses the shopping list on a phone, one-handed, often with a poor connection inside the building.

**The cook.** Whoever cooks that night. Opens the recipe on a phone or a tablet propped up in the kitchen.

In a household of two these may be one person. In a household of five they are usually three.

### A week with Shelfmark

**Sunday, 17:10.** Noor opens the planner on her laptop. Last week's plan is still there, and she clears it. She drags six dinners from the library onto the week, leaves Friday as "eating out", and marks Wednesday for Sam to cook. Two slots turn amber: the rule "fish at most twice a week" has caught a third fish dinner. She swaps one. The shopping list on the right has 31 items, and four are greyed out because the pantry already has them.

**Monday, 18:25.** Sam is in the supermarket on the way home. The list on his phone is in the order of the shop. Noor, at home, remembers the dishwasher tablets and adds them. They appear on Sam's phone while he is in the cleaning aisle.

**Wednesday, 18:00.** Sam opens Wednesday's recipe on the tablet in the kitchen and scales it from four servings to six, because his sister is coming.

**Thursday, 08:00.** A notification: the cream bought on Monday expires tomorrow. Shelfmark suggests two recipes from the library that use cream.

### What households use today

| Today's tool | What it does well | Where it stops |
|---|---|---|
| Paper list on the fridge | Always visible, no effort | Not in the shop when you are; nobody else can add to it |
| A shared Hearthnote note | Shared, already there | No link between recipes and the list; quantities are added up by hand |
| Recipe sites' own planners | Good recipes | Only that site's recipes; no household sharing |
| Stand-alone meal-planning apps | Complete | A new app and a new account for every member of the household |

Shelfmark's place is the second row done properly: the household's own recipes, in the tool it already shares, with the arithmetic done.

## 4. Goals and measures

| Goal | Measure | Target |
|---|---|---|
| People install it | Installs from the Hearthnote store | 1,000 in the first three months |
| People come back | Share of installers who plan a second week within 14 days of the first | 40% |
| People pay | Paying subscribers after the 30-day free period | 150 at month six |

Price: €3 a month or €24 a year. Hearthnote keeps 15% of plugin revenue, so a monthly subscriber is worth €2.55 to us.

## 5. Scope of version 1

Version 1 is the complete household kitchen. We want the first release to feel finished, because plugin store ratings are set in the first weeks and are hard to recover.

| # | Feature | What it does | Why it is in version 1 |
|---|---|---|---|
| 1 | Recipe import | Paste a link from any recipe site and get a structured recipe | Nobody types recipes |
| 2 | Week planner | Drag recipes onto days and meals | The core of the product |
| 3 | Shopping list with smart merge | One list from the week's recipes, with quantities added up across units | The reason to plan in an app at all |
| 4 | Household sharing with live updates | Everyone sees the plan and the list; ticks appear on other phones as they happen | Two people shop at once more often than we expected |
| 5 | Pantry with expiry dates | Knows what is in the cupboard, removes it from the list, warns before food expires | 7 of 12 households buy duplicates |
| 6 | Nutrition goals | Daily targets per household member and a weekly view against them | Differentiates us from a plain list |
| 7 | Dietary rule engine | Rules such as "no pork", "fish at most twice a week", "vegetarian on Mondays" checked against the plan | Households with mixed diets |
| 8 | Meal suggestions | Proposes meals for empty slots from the household's own recipes and history | Reduces the Sunday effort |
| 9 | Twelve languages | Ingredient names and units understood in twelve languages | Hearthnote's users are spread across Europe |

## 6. Assumptions

The plan rests on four assumptions. Each is listed with the evidence we have.

**A1. Households want to plan the week.** 9 of 12 interviewed households already do, on paper or in a note.

**A2. Recipes can be brought in without typing.** Everything downstream depends on the household's own recipes being in Shelfmark: the planner has nothing to drag, and the shopping list has nothing to add up. 5 of 6 testers gave up when asked to type a recipe. Import therefore has to work on the sites people really use, with little or no correction. We have not yet measured how often it does. See the import spec.

**A3. Households want to share the list.** 8 of 12 already share it by message.

**A4. Households will pay €3 a month.** Not tested. Comparable plugins in the Hearthnote store charge between €2 and €5 a month.

## 7. Not in scope

- Ordering groceries from a supermarket.
- A public library of recipes, or sharing recipes between households.
- Cooking mode with timers and voice control.
- Restaurant and take-away planning.

## 8. Open questions

1. Is a 30-day free period long enough for a household to plan a second and third week?
2. Should the yearly price be shown first?
3. Do we need a web version for people who are not on Hearthnote? (Current answer: no.)
4. Which of the twelve languages come first if we have to stage them?
MD

cat > 02-architecture.md <<'MD'
# Shelfmark: architecture

Version 0.3 · 9 December 2026

## 1. Constraints

These four constraints shape everything else in this document.

1. **No server.** Shelfmark has no backend of its own. All code runs inside the plugin, and all data lives in Hearthnote's plugin storage. We do not want to run, secure or pay for infrastructure, and a plugin without a backend is simpler to get through store review. This constraint is fixed for version 1.
2. **Offline first.** The shopper is in a shop with a poor connection. Every screen works without a network and catches up later.
3. **Phone and desktop.** The planner uses a large screen and the shopper uses a small one. Both are first-class.
4. **No account other than Hearthnote's.** The household is already signed in. We do not ask for an email address or a password.

## 2. Platform capabilities we rely on

Shelfmark is built on the Hearthnote plugin platform, version 3.2.

| Capability | How Shelfmark uses it |
|---|---|
| Custom note types with a plugin renderer | A recipe is a note of type `recipe`, shown by our renderer |
| Sidebar panels | The week planner and the shopping list are panels |
| Plugin storage: 50 MB per user, synced across the user's devices | Plans, lists, pantry, indexes and settings |
| Shared spaces | Household sharing. See the sync and sharing spec |
| `host.fetch` for outbound HTTP to any URL | The import module fetches recipe pages directly from the plugin |
| Scheduled tasks that run in the background | The nightly pantry check and the reminders |
| Local notifications | Expiry warnings and "the list changed" messages |

## 3. Components

**Recipe renderer.** Shows a `recipe` note: title, picture, servings, ingredient lines, steps. Lets the user scale servings. Read-only except for a small edit form.

**Planner panel.** A week grid of seven days by four meal slots (breakfast, lunch, dinner, other). Recipes are dragged from a library drawer. A slot can also hold free text ("leftovers", "eating out").

**Shopping list.** Built from the plan by the unit engine. Grouped by shop section. Each item can be ticked. Items that the pantry already covers are hidden.

**Import module.** Takes a link, fetches the page with `host.fetch`, extracts the recipe and writes a `recipe` note. Runs entirely on the device.

**Unit engine.** Converts between 46 units and adds up quantities of the same ingredient across recipes.

**Rule engine.** Evaluates the household's dietary rules against the plan and marks the slots that break one.

**Suggestion engine.** Scores the household's recipes for each empty slot, using history, rules, the pantry and the season.

**Nutrition module.** Looks up each ingredient in the bundled nutrition table and sums values per serving, per day and per member.

**Sync module.** Keeps the shared plan and list in agreement between household members. See the sync and sharing spec.

**Scheduler.** Registers the background tasks: the nightly pantry check at 03:00 local time and the weekly plan reminder on Sunday at 17:00.

**Storage facade.** The only component that touches storage. Everything else asks it for objects and is told when they change.

## 4. Storage

Shelfmark keeps data in four layers. Each layer exists for a reason, and the storage facade hides the difference from the other components.

| Layer | What it is | Why it exists |
|---|---|---|
| L1 | In-memory object cache | Screens redraw without reading from disk |
| L2 | A local database inside the plugin's web view | Fast queries over the recipe library and the pantry |
| L3 | Hearthnote plugin storage (key and value) | The source of truth. Synced by the platform |
| L4 | Hearthnote notes | Recipes are notes. The week's plan is also exported as an ordinary note, so that a household member without the plugin can read it |

Writes go to L1, then L2, then L3, and for recipes and plans also to L4. On start, L3 is read and L2 is rebuilt if its version stamp is older.

**Sizing.** A recipe is about 4 KB as structured data. A large library of 2,000 recipes is 8 MB. A year of plans and lists is under 1 MB. The pantry and the settings are small. The bundled nutrition table (8,000 foods) and the ingredient dictionaries for twelve languages ship with the plugin and do not count against storage. We are comfortably inside the 50 MB that Hearthnote gives each plugin per user.

## 5. Main flows

**Importing a recipe.** The user pastes a link. The import module calls `host.fetch` on that address, reads the page, and looks for recipe markup. If there is none, it falls back to heuristics on the page text. It turns each ingredient line into quantity, unit and ingredient, writes a `recipe` note, and adds the recipe to the library index. No data leaves the device.

**Planning a week.** The planner drags recipes onto slots. Each change is written through the storage facade and passed to the sync module. The rule engine and the nutrition module recompute the week. The shopping list is rebuilt.

**Shopping.** The shopper opens the list. Ticks are written locally at once and passed to the sync module.

**The nightly check.** At 03:00 the scheduler runs the pantry task in the background. It subtracts the ingredients of the meals planned for the previous day from the pantry, marks pantry items that expire within three days, and schedules a notification for 08:00 if anything is about to expire.

### How the components depend on each other

| Component | Depends on |
|---|---|
| Recipe renderer | Storage facade, unit engine |
| Planner panel | Storage facade, rule engine, suggestion engine, nutrition module |
| Shopping list | Storage facade, unit engine, sync module |
| Import module | Storage facade, unit engine, ingredient dictionary |
| Rule engine | Storage facade, ingredient dictionary |
| Suggestion engine | Storage facade, rule engine, nutrition module |
| Nutrition module | Ingredient dictionary, nutrition table |
| Sync module | Storage facade |
| Scheduler | Storage facade, unit engine |

No component calls another component's screens. Components talk through the storage facade's change events: the planner writes a slot, the facade announces the change, and the shopping list, the rule engine and the nutrition module each react.

### Start-up

On start the plugin loads settings, opens the local database, compares its version stamp with plugin storage, and rebuilds the database if it is stale. It then compiles the household's rules, loads the unit table and the dictionary for the household's languages, and registers the note type, the panels and the scheduled tasks. The target for a warm start is 400 ms, and for a cold start with a rebuild of a 2,000-recipe library, 3 seconds.

### Errors

Every component reports errors to a small log kept in plugin storage (the last 200 entries). The user can export the log from the settings screen and send it to us. Nothing is sent automatically.

## 6. Performance budgets

| Action | Budget on a mid-range phone |
|---|---|
| Open the shopping list | 300 ms |
| Tick an item | 50 ms to visual response |
| Open the week planner | 500 ms |
| Rebuild the shopping list after a plan change | 200 ms |
| Import a recipe from a link | 4 s on a good connection |
| Re-evaluate all rules for a week | 100 ms |

## 7. Privacy

Shelfmark stores nothing outside Hearthnote. Recipes, plans and lists are the household's own data and are covered by Hearthnote's privacy terms. We collect no analytics in version 1 beyond what the store reports (installs and subscriptions).

## 8. Decision log

| # | Decision | Reason |
|---|---|---|
| D1 | No server | Constraint 1 |
| D2 | Recipes are notes, plans and lists are plugin data | Recipes should survive uninstalling the plugin. Plans and lists change too often to be notes |
| D3 | Four storage layers behind one facade | Speed on large libraries, and a readable plan for members without the plugin |
| D4 | A merge-friendly data type for shared lists | Two shoppers must never lose each other's ticks |
| D5 | Rules are written in a small language of our own | Households invent rules we cannot predict |
| D6 | The nutrition table is bundled, not fetched | Constraint 1 and constraint 2 |
MD

cat > 03-data-model.md <<'MD'
# Shelfmark: data model

Version 0.3 · 9 December 2026

This document defines the objects Shelfmark stores, their fields, and how they are laid out in Hearthnote plugin storage. Field types are written informally. Identifiers are random 12-character strings unless stated.

## 1. Overview

| Object | Stored as | Shared with the household |
|---|---|---|
| Recipe | Note of type `recipe`, plus an entry in the library index | Yes |
| IngredientLine | Part of a recipe | Yes |
| Ingredient | Bundled dictionary, plus household additions | Yes |
| Unit | Bundled table | n/a |
| PlanWeek, PlanSlot | Plugin storage | Yes |
| ShoppingList, ShoppingItem | Plugin storage | Yes |
| PantryItem | Plugin storage | Yes |
| Member, NutritionProfile | Plugin storage | Yes |
| Rule | Plugin storage | Yes |
| Settings | Plugin storage | Per user |

## 2. Recipe

| Field | Type | Notes |
|---|---|---|
| id | id | Also the id of the note |
| title | text | |
| sourceUrl | text, optional | Where it was imported from |
| servings | number | Default 4 |
| ingredientLines | list of IngredientLine | In the order of the original |
| steps | list of text | |
| tags | list of text | Free tags, plus system tags set by the rule engine |
| picture | reference to a note attachment, optional | |
| nutritionPerServing | NutritionValues, computed | Recomputed when ingredient lines change |
| importReport | ImportReport, optional | How the import went, line by line |
| createdAt, updatedAt | timestamp | |

## 3. IngredientLine

An ingredient line keeps both what the recipe said and what Shelfmark understood.

| Field | Type | Notes |
|---|---|---|
| original | text | The line as written: "2 large onions, finely chopped" |
| quantity | number, optional | 2 |
| quantityMax | number, optional | For ranges such as "2 to 3" |
| unit | reference to Unit, optional | Empty for countable things |
| ingredient | reference to Ingredient, optional | onion |
| size | small, medium or large, optional | large |
| preparation | text, optional | finely chopped |
| optional | yes or no | "salt to taste" |
| confidence | number from 0 to 1 | Set by the parser. Lines below 0.7 are shown for review |

## 4. Ingredient

The ingredient dictionary is what makes merging and nutrition possible. It ships with about 3,500 ingredients.

| Field | Type | Notes |
|---|---|---|
| id | text | A stable key such as `onion.yellow` |
| names | map from language to list of text | Twelve languages |
| section | shop section | Produce, dairy, bakery and so on (14 sections) |
| density | grams per millilitre, optional | Needed to convert between volume and weight. Present for about 300 ingredients |
| typicalWeight | grams per piece, optional | "1 onion" is 150 g |
| nutritionRef | reference to the nutrition table, optional | |
| parent | reference to Ingredient, optional | `onion.yellow` has the parent `onion` |
| shelfLifeDays | number, optional | Default expiry for the pantry |

Households can add ingredients of their own. Added ingredients have names in one language and no density.

## 5. Unit

46 units in five families: metric volume, metric weight, US volume, imperial weight, and kitchen measures (cup, tablespoon, teaspoon, pinch, dash, stick, clove, bunch, can, and others). Each unit has a family, a factor to the base unit of its family and names in twelve languages.

Conversions inside a family use the factor. Conversions between volume and weight use the ingredient's density. Conversions from countable things to weight use the typical weight.

## 6. PlanWeek and PlanSlot

| Field | Type | Notes |
|---|---|---|
| PlanWeek.id | text | The ISO week, for example `2027-W03` |
| PlanWeek.slots | list of PlanSlot | Up to 28 |
| PlanSlot.day | 1 to 7 | |
| PlanSlot.meal | breakfast, lunch, dinner or other | |
| PlanSlot.recipe | reference to Recipe, optional | |
| PlanSlot.text | text, optional | "Leftovers" |
| PlanSlot.servings | number | Defaults to the household size |
| PlanSlot.cook | reference to Member, optional | Who is cooking |
| PlanSlot.ruleFlags | list of reference to Rule | Rules that this slot breaks |

## 7. ShoppingList and ShoppingItem

One shopping list per plan week, plus one standing list for things that are not from recipes.

| Field | Type | Notes |
|---|---|---|
| ShoppingItem.id | id | |
| ShoppingItem.ingredient | reference to Ingredient, optional | Empty for free-text items |
| ShoppingItem.text | text | What is shown |
| ShoppingItem.quantity, unit | number, reference to Unit | The merged total, in the unit the household prefers for that ingredient |
| ShoppingItem.fromSlots | list of reference to PlanSlot | So that removing a meal removes its share |
| ShoppingItem.ticked | yes or no | |
| ShoppingItem.tickedBy, tickedAt | reference to Member, timestamp | |
| ShoppingItem.coveredByPantry | number | The part of the quantity that the pantry already holds |

## 8. PantryItem

| Field | Type | Notes |
|---|---|---|
| id | id | |
| ingredient | reference to Ingredient | |
| quantity, unit | number, reference to Unit | |
| location | cupboard, fridge or freezer | |
| addedAt | timestamp | |
| expiresAt | date, optional | From the label, or addedAt plus shelfLifeDays |
| barcode | text, optional | Filled when the item was added by scanning |

Ticking an item in the shop adds it to the pantry. Cooking a planned meal subtracts its ingredients, in the nightly check.

## 9. Member and NutritionProfile

| Field | Type | Notes |
|---|---|---|
| Member.id | the Hearthnote user id | |
| Member.role | owner, adult or child | Children can tick items and cannot change the plan |
| Member.portionFactor | number | 1.0 for an adult, 0.6 for a child by default |
| NutritionProfile.energy | kcal per day | |
| NutritionProfile.protein, carbohydrate, fat, fibre, salt | grams per day | |
| NutritionProfile.method | fixed values or calculated from age, sex, weight and activity | |

## 10. Rule

A rule is a line in Shelfmark's rule language, stored as text and compiled when the plugin starts.

Examples:

    never ingredient:pork
    at most 2 per week tag:fish
    on monday require tag:vegetarian
    for member:Noor never ingredient:peanut
    at least 3 per week tag:quick when season:winter

The language has 9 keywords, 4 kinds of subject (ingredient, tag, member, season) and can be nested with `and`, `or` and `unless`. The rule engine reports a rule that cannot be compiled without stopping the others.

## 10a. NutritionValues and ImportReport

| Field | Type | Notes |
|---|---|---|
| NutritionValues.energy | kcal | Per serving |
| NutritionValues.protein, carbohydrate, sugars, fat, saturates, fibre, salt | grams | Per serving |
| NutritionValues.coverage | number from 0 to 1 | The share of the recipe's ingredients, by weight, that were found in the nutrition table |
| ImportReport.stage | 2, 3 or 4 | The pipeline stage that produced the recipe |
| ImportReport.lines | list of line number, confidence and reason | Only for lines below a confidence of 0.7 |
| ImportReport.corrected | list of line number | Lines that the user has since corrected |

## 10b. Rules that the data must always obey

1. Every PlanSlot has a recipe or a text, never both.
2. A ShoppingItem with an ingredient has a quantity and a unit, or neither.
3. The quantity of a PantryItem is never negative. A subtraction that would make it negative sets it to zero and records the difference.
4. Every reference to an Ingredient resolves, either to the bundled dictionary or to a household addition.
5. A Member with the role child never appears as PlanSlot.cook unless an adult set it.
6. Deleting a Recipe removes it from future PlanSlots and keeps its title as text in past ones.

## 10c. Versions and migration

Every stored value carries a schema version. When the plugin starts with a newer version, the storage facade migrates values one key at a time and writes them back. Migrations are written so that an older client that meets a newer value shows a "please update" message and does not write.

## 11. Layout in plugin storage

| Key | Value |
|---|---|
| `recipes/index` | The library index: id, title, tags and picture reference for every recipe |
| `plan/<week>` | One PlanWeek |
| `list/<week>` | One ShoppingList |
| `list/standing` | The standing list |
| `pantry` | All PantryItems |
| `household` | Members, roles, profiles |
| `rules` | All rules as text |
| `settings/<userId>` | Per-user settings |
| `sync/<objectKey>` | Merge metadata for each shared object. See the sync and sharing spec |
MD

cat > 04-recipe-import-and-parsing.md <<'MD'
# Shelfmark: recipe import and parsing

Version 0.5 · 10 December 2026

## 1. Purpose

Import is how recipes get into Shelfmark. A household that cannot bring in its own recipes has nothing to plan with, so this is the feature the others stand on. This document describes how a link becomes a structured recipe.

## 2. Ways to bring a recipe in

1. **Paste a link.** The main way. The user copies the address of a recipe page and pastes it into Shelfmark.
2. **Share from the browser.** The user shares the page to Shelfmark from the browser's share menu. This uses the same pipeline as a pasted link.
3. **Photograph a page.** A cookbook page, read with text recognition. Planned for version 1.1.
4. **Type it.** Always available, and the fallback when everything else fails.

## 3. The import service

Import runs on the Shelfmark import service, a small service that we host. The plugin sends the link. The service fetches the page, runs the pipeline in section 4 and returns the recipe as structured data.

We chose a hosted service over parsing on the device for three reasons.

- Many recipe sites refuse or alter requests that do not look as if they come from a browser. The service can present itself properly and retry.
- The language model used in stage 4 is far too large to ship inside a plugin.
- We can improve the parser every day without publishing a new version of the plugin and waiting for store review.

The first time a household imports a recipe, it creates a Shelfmark account with an email address and a password. The account holds the key that the plugin uses to call the service, and the household's monthly allowance of 200 imports. The service keeps each fetched page for 30 days so that we can investigate recipes that were parsed badly.

## 4. The pipeline

| Stage | What happens | Output |
|---|---|---|
| 1. Fetch | The service requests the page, follows redirects and removes scripts and advertising | Clean page |
| 2. Recipe markup | Looks for recipe data that the site has embedded for search engines | Title, servings, ingredient lines, steps, picture |
| 3. Heuristics | If there is no markup, finds the ingredient list and the steps from the shape of the page: a list of short lines that begin with numbers, followed by longer numbered paragraphs | The same fields, less reliably |
| 4. Language model | If stages 2 and 3 both fail, or return fewer than three ingredient lines, sends the page text to a hosted language model with instructions to return the recipe | The same fields |
| 5. Line parser | Turns each ingredient line into quantity, unit, ingredient, size and preparation | IngredientLines with a confidence |
| 6. Dictionary match | Matches each ingredient to the dictionary, in the language of the page | Ingredient references |
| 7. Report | Records which stage produced each field and which lines are uncertain | ImportReport |

## 5. The line parser

The line parser is a grammar with about 60 rules, plus the unit table and the ingredient dictionary.

| Line as written | Quantity | Unit | Ingredient | Other |
|---|---|---|---|---|
| 2 large onions, finely chopped | 2 | | onion | size large; finely chopped |
| 400 g tin chopped tomatoes | 400 | g | tomato, chopped, tinned | |
| 1 1/2 cups plain flour | 1.5 | cup | flour, plain | |
| 2 to 3 tbsp olive oil | 2 (max 3) | tbsp | olive oil | |
| a pinch of salt | 1 | pinch | salt | |
| juice of 1 lemon | 1 | | lemon | juice of |
| salt and pepper to taste | | | salt; pepper | optional; two items |
| 1 x 250g pack halloumi | 250 | g | halloumi | |
| 3 cloves garlic, crushed | 3 | clove | garlic | crushed |
| half a bunch of coriander | 0.5 | bunch | coriander | |

Lines that the grammar cannot parse are kept as text, marked with a confidence of 0, and shown to the user for correction.

### Cases the grammar has to handle

- **Two quantities in one line.** "1 x 400 g tin" and "2 (about 300 g) courgettes": the weight is kept, and the count is kept as a note.
- **Fractions and their many spellings.** "1/2", "½", "1 1/2", "one and a half", "half a".
- **Ranges.** "2 to 3", "2-3", "2 or 3".
- **Alternatives.** "butter or margarine" becomes the first ingredient, with the alternative kept as a note.
- **Sub-recipes.** "For the sauce:" starts a group and is not an ingredient.
- **Sizes that are not units.** "a thumb of ginger", "a knob of butter", "a handful of spinach" map to kitchen measures with a typical weight.
- **Brand and pack words.** "1 pack", "1 jar", "1 tub" are kept as units of their own and are never converted.
- **Preparation that changes the ingredient.** "tinned tomatoes" and "tomatoes" are different ingredients on the shopping list. "Chopped onions" and "onions" are not.
- **Temperature and time in an ingredient line.** "butter, at room temperature" is preparation, not a quantity.

Each case has examples in the test set. The English test set has 1,400 lines collected from 180 recipes.

## 6. Units and conversion

The unit engine knows 46 units. To add "200 g flour" from one recipe to "1 cup flour" from another, it converts volume to weight using the density of the ingredient. Densities are present for about 300 ingredients. For the rest, quantities in different families are listed side by side on the shopping list ("flour: 200 g + 1 cup").

Rounding follows what a shopper needs, not what arithmetic gives: 437 g of flour is shown as 450 g, and 2.3 onions as 3.

Households choose a preferred system (metric, US or mixed) and can override the unit for a single ingredient.

## 7. Languages

The line parser and the dictionary support twelve languages at launch: English, German, French, Dutch, Spanish, Italian, Portuguese, Swedish, Danish, Norwegian, Finnish and Polish. Each language needs its own number words, unit names, ingredient names and word order rules ("2 Zwiebeln, fein gehackt"; "oignons, 2 gros, émincés"). We estimate two days of work per language for the grammar, and we will buy translated ingredient names.

## 8. Accuracy

**Target.** 90% of recipes from the 30 recipe sites most used in our markets import with no correction needed.

**Where we are.** In November we ran a prototype of stages 2, 3 and 5 on 20 recipe pages chosen by the interviewed households. The prototype ran on a laptop, not on the service.

- 11 of the 20 imported with every ingredient line correct.
- 6 had between one and three wrong lines.
- 3 failed completely. Two sites had no recipe markup and defeated the heuristics, and one refused the request.

At the level of lines, 212 of 248 ingredient lines were parsed correctly, which is 85%.

We have not run a larger test. We have not tested stage 4, and we have not tested any language other than English. We expect the language model to close most of the gap between 11 in 20 and the target, and the build plan allows three weeks for import.

## 9. Cost

| Item | Cost |
|---|---|
| Hosting for the import service | about €40 a month |
| Language model, per recipe that reaches stage 4 | about €0.004 |
| Translated ingredient names, twelve languages | €900 once |

If 1,000 households each import 30 recipes in their first month and 40% of recipes reach stage 4, the language model costs about €48 in that month.

## 10. Correcting an import

After an import the user sees the recipe with uncertain lines highlighted. Tapping a line opens a small form with quantity, unit and ingredient. Corrections are saved to the recipe and, with the household's permission, sent to the service to improve the parser.

## 11. When import fails

| Failure | What the user sees |
|---|---|
| The site refuses the request | "This site does not allow importing. Try sharing the page from your browser." |
| No recipe found on the page | The page text in an editable form, with the option to mark the ingredient list by hand |
| The service is unreachable | The link is saved and imported when the connection returns |
| The monthly allowance is used up | An offer to wait until next month or to type the recipe |
MD

cat > 05-sync-and-sharing.md <<'MD'
# Shelfmark: sync and sharing

Version 0.3 · 10 December 2026

## 1. Goals

1. Everyone in the household sees the same plan and the same shopping list.
2. When two people shop at the same time, each sees the other's ticks within a second.
3. No tick, item or plan change is ever lost, whatever order the devices come back online in.
4. Everything works without a connection and catches up afterwards.

## 2. The household

A household is a Hearthnote shared space. The person who installs Shelfmark chooses an existing shared space or creates one, and the members of the space become the members of the household. A shared space holds up to 6 members, which is the platform's limit and is enough for every household we interviewed.

Shelfmark adds its own roles on top: **owner** (one person; can remove members and delete data), **adult** (can change the plan, the list, the pantry and the rules) and **child** (can tick items and add to the standing list; cannot change the plan).

## 3. What the platform gives us

Hearthnote's shared spaces give plugins a real-time channel. A change written by one member is pushed to the other members' devices within about a second while they have the app open, and is delivered when they next open it otherwise. The platform also tells a plugin which members currently have the space open.

Shelfmark builds on that channel. The platform moves the bytes. Shelfmark decides what the bytes mean and how concurrent changes combine.

## 4. Merging concurrent changes

Two shoppers in two aisles tick different items while one of them has no signal. A simple "last save wins" rule would let the second phone to reconnect overwrite the first phone's ticks. To make that impossible, every shared object in Shelfmark is a conflict-free replicated data type.

| Object | Data type | Behaviour |
|---|---|---|
| Shopping list | A set of items in which an add wins over a concurrent remove | An item that one person deletes while another edits it is kept |
| Shopping item fields | One last-writer-wins register per field, ordered by a vector clock | A tick and a change of quantity made at the same time both survive |
| Plan week | A map from slot to a last-writer-wins register | Two people filling different slots never conflict |
| Pantry quantity | A counter that supports adding and subtracting | "Bought 2" and "used 1" made offline on two phones combine to plus 1 |
| Rules, members | Last-writer-wins registers | Changed rarely |

Each device has a replica id. Every operation carries the replica's vector clock. Operations are exchanged over the real-time channel and applied in any order. Removed items leave a tombstone so that a late operation on them can be recognised.

The merge metadata is stored next to each object under `sync/<objectKey>`. Tombstones older than 30 days are compacted when every replica has confirmed that it has seen them.

## 5. Presence

The shopping list shows who else has it open ("Maya is shopping"). When a second person opens the list in the shop, Shelfmark offers to split it by shop section so that the two do not walk the same aisles.

## 6. Working offline

Every change is applied to the local replica at once and added to an outbox. When the channel is available, the outbox is sent and incoming operations are applied. The user never waits for the network. A small mark on the list shows when there are changes that have not been sent.

## 7. Cases we have worked through

| Case | Result |
|---|---|
| A ticks milk; B ticks eggs; both offline; both reconnect | Both ticks are kept |
| A ticks milk; B unticks milk a moment later | The later operation by vector clock wins; on a tie, the tick wins |
| A deletes an item; B changes its quantity while offline | The item is kept with B's quantity |
| A removes Tuesday's dinner from the plan; B is shopping from the old list | The items that came only from Tuesday's dinner disappear from B's list, unless B has already ticked them |
| A changes servings from 4 to 6 while B is shopping | Quantities change on B's list; ticked items stay ticked and show the extra amount as a new line |
| A child tries to change the plan | Refused locally and, if it arrives from an old client, ignored by the other replicas |
| A member is removed from the household while offline | Their later operations are ignored |
| Two people import the same recipe | Two recipes; a "possible duplicate" mark on both |

### Joining, leaving and uninstalling

A member who joins the shared space and installs Shelfmark receives the full state of the household: the current and the next plan week, their lists, the pantry, the rules and the last eight weeks of history. Older history is fetched when the member scrolls back.

A member who leaves the space keeps nothing. Their replica id stays in the vector clocks until the next compaction.

If the owner uninstalls Shelfmark, the household's data stays in the shared space for the other members. If every member uninstalls, the recipes remain as notes and the rest is removed after 90 days.

### Members without the plugin

A member of the shared space who has not installed Shelfmark sees the recipes as plain notes and the week's plan as the exported note described in the architecture. They cannot tick items. We show the other members a gentle prompt to invite them.

## 8. Notifications

- When a member adds an item to the list while another member is shopping, the shopper's phone shows a notification, sent through the real-time channel.
- When the planner finishes the week, the other members are told that the plan is ready.
- When food in the pantry is about to expire, the household is told at 08:00.

## 9. Permissions

| Action | Owner | Adult | Child |
|---|---|---|---|
| Tick an item | yes | yes | yes |
| Add to the standing list | yes | yes | yes |
| Change the plan | yes | yes | no |
| Change the pantry | yes | yes | no |
| Change rules and nutrition profiles | yes | yes | no |
| Import a recipe | yes | yes | no |
| Remove a member | yes | no | no |
| Delete all household data | yes | no | no |

## 10. Testing

The merge logic is tested with generated sequences of operations on up to 6 simulated replicas, delivered in random order with random delays, checking that all replicas end in the same state. We also keep a written list of the cases in section 7 as ordinary tests.

## 11. Effort

Three weeks for one developer: one for the data types and their tests, one for the channel, the outbox and presence, and one for the screens and the permission checks.
MD

cat > 06-build-plan.md <<'MD'
# Shelfmark: build plan

Version 0.2 · 10 December 2026

## 1. Team and dates

Two developers, Ilse and Marek, both full time. Work starts on Monday 11 January 2027. The plan runs for 16 weeks and ends with submission to the Hearthnote store in the week of 26 April.

## 2. Milestones

| Milestone | Weeks | What is built |
|---|---|---|
| M1. Foundations | 1 to 2 | Data model, the four storage layers and the storage facade |
| M2. Planner | 3 to 5 | Recipe renderer and week planner |
| M3. Shopping list | 6 to 7 | Shopping list, unit engine, smart merge |
| M4. Sharing | 8 to 10 | Household roles, merge data types, real-time sync, presence |
| M5. Pantry and intelligence | 11 to 12 | Pantry with expiry, nutrition goals, rule engine, suggestions |
| M6. Import | 13 to 15 | Import service, pipeline, line parser, correction screen, twelve languages |
| M7. Beta and launch | 16 | Beta with the interviewed households, fixes, store submission |

## 3. Why this order

We build from the inside out. The data model comes first because everything depends on it. The planner and the shopping list come next because they are the screens people will spend their time in. Sharing follows once there is something to share. Pantry, nutrition, rules and suggestions build on a working plan and list. Import comes last because it is self-contained: it only writes recipes, and it needs the data model and the ingredient dictionary to be stable before its output format can be fixed.

Until M6, development and testing use a set of 30 sample recipes that we enter by hand.

## 4. Milestones in detail

**M1. Foundations (weeks 1 to 2).** All objects in the data model, with validation. The storage facade and its four layers. A migration mechanism for later versions. Exit: every object can be created, changed, saved and loaded on phone and desktop, and the local database is rebuilt correctly from plugin storage.

**M2. Planner (weeks 3 to 5).** The recipe note type and renderer, with scaling of servings. The week grid with dragging on desktop and tapping on phone. The library drawer with search and tags. Exit: a week can be planned from the 30 sample recipes in under five minutes.

**M3. Shopping list (weeks 6 to 7).** The unit table with 46 units. Densities for 300 ingredients. Merging across recipes. Shop sections. Ticking. Exit: for ten test weeks built from the sample recipes, the merged list matches a list made by hand.

**M4. Sharing (weeks 8 to 10).** See the sync and sharing spec. Exit: six simulated devices converge in the generated tests, and two real phones show each other's ticks within a second.

**M5. Pantry and intelligence (weeks 11 to 12).** Pantry with locations and expiry dates, filled by ticking and by barcode scanning. The nightly check. Nutrition profiles and the weekly view. The rule language and its editor. Suggestions for empty slots. Exit: each feature works on the sample recipes and passes its written cases.

**M6. Import (weeks 13 to 15).** The import service and its hosting. Stages 1 to 7 of the pipeline. The Shelfmark account screen. The correction screen. Grammar for twelve languages. Exit: 90% of recipes from the 30 most-used sites import with no correction needed.

**M7. Beta and launch (week 16).** The 12 interviewed households use Shelfmark for a week with their own recipes. We fix what they find and submit to the store. Hearthnote's review takes about five working days.

## 5. Dependencies between milestones

| Milestone | Needs |
|---|---|
| M2 | M1 |
| M3 | M1, and the ingredient dictionary in English |
| M4 | M1, M2, M3 |
| M5 | M3, the nutrition table (licence to be bought in week 9) |
| M6 | M1, the full ingredient dictionary, translated ingredient names (to be bought in week 11) |
| M7 | Everything |

## 6. Risks

| Risk | Likelihood | Effect | Response |
|---|---|---|---|
| Unit conversion has more special cases than expected | Medium | M3 slips by a week | Start with the 300 ingredients that have densities; list the rest side by side |
| The merge data types are harder to get right than planned | Medium | M4 slips | Generated tests from the first day |
| Store review asks for changes | Medium | Launch slips by one to two weeks | Read the store policies again before M7 |
| Translated ingredient names arrive late or are poor | Medium | Fewer than twelve languages at launch | Launch with the languages that are ready |
| One developer is ill for more than a week | Low | The plan slips by the same time | None |
| Scope grows | Medium | Launch slips | Any new feature needs both developers to agree |

## 7. Budget

| Item | Cost |
|---|---|
| Nutrition table licence (8,000 foods) | €600 once |
| Translated ingredient names | €900 once |
| Hosting for the import service | €40 a month from week 13 |
| Language model | about €50 a month at 1,000 households |
| Test phones (two) | €500 once |

## 7a. How we work week to week

- Monday: plan the week against the milestone's exit condition.
- Friday: a build on both developers' phones, and a short written note of what changed.
- The last two days of every milestone are for the exit check and for fixing what it finds. Nothing new starts on those days.
- A milestone that misses its exit condition by more than three working days triggers a review of the remaining plan, not overtime.

## 7b. Testing

| Kind | What it covers | When |
|---|---|---|
| Unit tests | Unit engine, line parser, rule engine, merge data types | From M1, run on every change |
| Generated tests | Convergence of replicas | From M4 |
| Written cases | The tables of cases in the specs | From the milestone that builds the feature |
| Hand testing on phones | Planner, shopping list, correction screen | End of every milestone |
| Beta | Real households, real recipes | M7 |

The first time Shelfmark meets a recipe that the developers did not enter by hand is the first day of M6. The first time it meets a household's own recipes is the beta in week 16.

## 7c. Launch checklist

1. Store page text and six screenshots, in English and German.
2. A privacy statement.
3. The manifest: note type, two panels, storage, notifications.
4. A support address.
5. Price set to €3 a month and €24 a year, with a 30-day free period.

## 8. Definition of done for version 1

- All nine features in the product brief work on phone and desktop.
- The exit condition of every milestone has been met.
- The 12 beta households have planned at least one week each with their own recipes.
- No open defect that loses data.

## 9. After launch

Version 1.1, planned for the eight weeks after launch: importing from a photograph of a cookbook page, a cooking mode, and whatever the first reviews ask for most.
MD

# specs-export/ is an identical copy of the six spec files (stands in for a zip of the same six).
mkdir -p specs-export
for f in 01-product-brief.md 02-architecture.md 03-data-model.md 04-recipe-import-and-parsing.md 05-sync-and-sharing.md 06-build-plan.md; do
  cat "$f" > "specs-export/$f"
done

mkdir -p host-docs

cat > host-docs/README.md <<'MD'
# Hearthnote plugin platform 3.2: developer documentation

Pages saved from the Hearthnote developer site on 8 December 2026, for reference while planning Shelfmark.

| File | Covers |
|---|---|
| plugin-lifecycle.md | When plugin code runs, events, limits |
| storage.md | Plugin storage: limits and how it syncs |
| shared-spaces.md | Plugin data in a shared space |
| network.md | Outbound requests, allowed domains, share targets |
| notes-and-ui.md | Note types, panels, commands |
| notifications.md | Local notifications |
| store-and-review.md | Pricing, revenue share, review, policies |
MD

cat > host-docs/plugin-lifecycle.md <<'MD'
# Plugin lifecycle

A plugin runs in a sandboxed web view inside the Hearthnote app. It has no access to the device beyond the APIs described in this documentation.

## When plugin code runs

Plugin code runs only while Hearthnote is open in the foreground and one of the plugin's surfaces is active: a panel that is showing, a note of one of the plugin's types that is open, or a command that the user has just invoked.

There is no background execution. Hearthnote does not start a plugin on a schedule, and it does not wake a plugin when the app is closed. Timers created by a plugin stop when the app goes to the background and do not fire while it is there.

## Events

| Event | Fired when |
|---|---|
| `onAppOpen` | The app is opened or returns to the foreground, once per plugin |
| `onPanelShow`, `onPanelHide` | One of the plugin's panels is shown or hidden |
| `onNoteOpen`, `onNoteClose` | A note of one of the plugin's types is opened or closed |
| `onAppBackground` | The app is about to go to the background. The plugin has up to 5 seconds to save its state |

## Periodic work

A plugin that needs to do something once a day should do it in `onAppOpen`: compare the current time with the time of the last run, which the plugin keeps in storage, and run if enough time has passed. To tell the user something at a set time, schedule a local notification while the plugin is running (see notifications.md). No plugin code runs when the notification is shown.

## Limits

| Limit | Value |
|---|---|
| Plugin bundle size | 20 MB |
| Memory per plugin | 128 MB |
| Time allowed in `onAppOpen` before the app shows a warning | 2 seconds |
| Local database inside the web view | Allowed. It is not synced and may be cleared by the system when the device is short of space |
MD

cat > host-docs/storage.md <<'MD'
# Plugin storage

Plugin storage is a key and value store that belongs to one plugin and one user. It is the only plugin data that Hearthnote syncs.

## Limits

| Limit | Value |
|---|---|
| Total per user, per plugin | 50 MB |
| Size of one value | 1 MB |
| Length of a key | 256 characters |
| Number of keys | 10,000 |

Writes that would pass a limit are rejected with `E_STORAGE_LIMIT`.

## API

    storage.get(key)
    storage.set(key, value)
    storage.remove(key)
    storage.keys(prefix)
    storage.onChange(prefix, callback)

## How storage syncs

Storage is synced across the user's own devices. A sync runs when the app is opened, when it returns to the foreground, and about every 5 minutes while it is open.

Conflicts are resolved per key, and the last write wins. If the same key was written on two devices between syncs, the value with the later timestamp replaces the other one in full. Hearthnote does not merge values and does not keep the losing value.

`storage.onChange` is called after a sync has brought in a new value for a key that matches the prefix. It is not called for individual fields inside a value, and it is not a live feed: it fires when a sync runs.

## Advice

Keep things that change independently under separate keys. A plugin that stores a whole list as one value will lose changes when two devices edit the list between syncs. A plugin that stores one key per item will not, unless both devices change the same item.
MD

cat > host-docs/shared-spaces.md <<'MD'
# Shared spaces

A shared space is a set of notes that several Hearthnote users can see and edit. A shared space has one owner and up to 6 members in total.

## Plugin data in a shared space

A plugin that is installed by a member of a shared space can keep data in that space with `storage.shared(spaceId)`. Every member who has the plugin installed sees the same keys.

Shared storage has the same API and the same limits as plugin storage: 50 MB per space per plugin, and 1 MB per value.

## How shared storage syncs

Shared storage syncs in the same way as a user's own plugin storage. A sync runs when a member opens the app, when the app returns to the foreground, and about every 5 minutes while it is open. Conflicts are resolved per key, and the last write wins.

There is no real-time channel between members' devices. A change made by one member reaches another member at that member's next sync, not before. Plugins cannot open sockets or keep a connection open (see network.md).

Hearthnote does not tell a plugin which members currently have the app or the space open. There is no presence information.

## Members

`spaces.members(spaceId)` returns the user id and display name of each member and whether the member is the owner. Hearthnote has two roles, owner and member. A plugin can keep roles of its own in shared storage, and should remember that any member can write to any key.
MD

cat > host-docs/network.md <<'MD'
# Network access

## `host.fetch`

A plugin makes outbound HTTP requests with `host.fetch(url, options)`.

Requests are allowed only to the domains that the plugin lists under `allowedDomains` in its manifest. The list may hold at most 10 exact host names. Wildcards are not accepted. The list is checked during store review, and each domain needs a one-line reason.

A request to any other domain is rejected with `E_DOMAIN_NOT_ALLOWED`. A plugin cannot ask the user to approve a domain while it is running.

| Limit | Value |
|---|---|
| Domains in `allowedDomains` | 10 |
| Response size | 5 MB |
| Timeout | 15 seconds |
| WebSockets and other long-lived connections | Not available |

## Opening a link

`host.openExternal(url)` opens any address in the user's browser. The plugin receives nothing back.

## Share targets

A plugin can register as a share target. When the user shares a web page to the plugin from a browser's share menu, the plugin is opened and receives the address of the page, its title, and the page's HTML as captured by the browser, up to 2 MB. No entry in `allowedDomains` is needed for this, because the plugin itself makes no request.

Share targets are available on phones and tablets. On desktop the user can drag a link onto the plugin's panel, which gives the plugin the address only.
MD

cat > host-docs/notes-and-ui.md <<'MD'
# Notes and user interface

## Note types

A plugin can register note types of its own with `notes.registerType(name, renderer)`. A note of a plugin's type is an ordinary Hearthnote note with structured content. It is shown by the plugin's renderer while the plugin is installed and as plain text otherwise. Notes are synced by Hearthnote like any other note.

A plugin can read and write notes in the folders that the user has granted it. Attachments can be up to 10 MB each.

## Panels

A plugin can register up to 3 panels with `ui.registerPanel`. On desktop a panel is shown in the sidebar. On a phone it is shown full screen from the plugin's entry in the menu.

## Commands

A plugin can register commands that appear in the command menu and can be given a keyboard shortcut on desktop.

## Camera

`device.scanBarcode()` opens the camera and returns the number of a barcode. It does not look the number up. A plugin that wants to know what product a barcode belongs to needs a data source of its own.
MD

cat > host-docs/notifications.md <<'MD'
# Notifications

Plugins can schedule local notifications on the device they are running on.

    notifications.schedule({ at, title, body, openPanel })
    notifications.cancel(id)
    notifications.pending()

A notification is scheduled while the plugin is running and is shown by the system at the given time. The plugin's code does not run when the notification is shown.

| Limit | Value |
|---|---|
| Pending notifications per plugin, per device | 64 |
| Earliest time | 1 minute from now |
| Latest time | 30 days from now |

There are no push notifications. A plugin cannot cause a notification on another user's device, or on another device of the same user. Each device schedules its own.
MD

cat > host-docs/store-and-review.md <<'MD'
# Store, pricing and review

## Pricing

A plugin can be free, sold once, or sold as a monthly or yearly subscription. A subscription can have a free period of 7, 14 or 30 days. Payment is handled by Hearthnote.

Hearthnote keeps 15% of plugin revenue and pays the rest monthly.

## Review

Every version of a plugin is reviewed before it appears in the store. Review takes about five working days. Reviewers check the manifest, the list of allowed domains, the bundle size and the policies below.

## Policies

1. **Accounts.** The core features of a plugin must work without an account outside Hearthnote. An outside account may be offered for optional features, and must be described on the store page.
2. **Data that leaves the device.** A plugin that sends user content to a server must say so on the store page, name the server's operator and link to a privacy policy. Reviewers test this against the plugin's network traffic.
3. **Bundle size.** At most 20 MB, including bundled data.
4. **Paid features.** A plugin may not take payment outside the Hearthnote store for features used inside Hearthnote.
5. **Shared spaces.** A plugin that keeps data in a shared space must work when only some members have it installed.
MD

