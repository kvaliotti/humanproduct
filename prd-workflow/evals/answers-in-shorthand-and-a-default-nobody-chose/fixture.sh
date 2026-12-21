#!/usr/bin/env bash
# shelfmark-plugin: an invented plugin for an invented note-taking app (Quillbase) that imports bookmarks from an
# invented bookmarking service (Shelfmark). No product code yet. The folder holds another model's oversized spec
# (archive/), the agent's own simpler flow and question round (drafts/), a sample library export and the host
# app's plugin docs.
set -euo pipefail

mkdir -p archive drafts fixtures host-docs

# ---------------------------------------------------------------- the owner's note

cat > NOTES.md <<'MD'
# shelfmark -> quillbase

why: 1100+ bookmarks sitting in Shelfmark and I never open them again. I live in Quillbase. I want them there as
notes so search and links work on them.

- my Shelfmark has collections (recipes, bike stuff, work reading, ...)
- a model should write a few lines on top so I remember why I saved the stuff
- model key is mine, set in Quillbase already (the built-in assistant uses it)
- later: put it in the Quillbase community plugin list so other people can use it
- got a spec from another model. its huge. need a smaller first version

sample export of my library is in fixtures/ (Shelfmark > Settings > Export)
MD

# ---------------------------------------------------------------- drafts: the agent's own simpler flow

cat > drafts/flow-v1.md <<'MD'
# Shelfmark import: simpler flow, v1

Draft for the owner to react to. Replaces the flow in `archive/PRD.md`. Not a spec.

What is gone compared with the archive: two-way sync, scheduled sync, the status dashboard, conflict handling,
OAuth sign-in (pending Q2), tag mapping (pending Q5).

## Step 1. Connect

The user opens the plugin's settings tab and pastes a Shelfmark access token (Shelfmark > Settings > Developer >
New token). The plugin calls `GET /v2/me` to check it and shows the account name. The token is kept in the host's
secret storage, not in the plugin data file.

## Step 2. Pick

The plugin loads the titles of the user's bookmarks and shows them in a list with a checkbox each, newest first,
with a search box on top. Pick which bookmarks to import. Only picked ones are sent to the model. "Select all" is
there, off by default. The picked set is remembered for the next import.

## Step 3. Fetch

For each picked bookmark the plugin fetches the title, URL, the excerpt Shelfmark stored, and the user's
highlights. Shelfmark returns them in pages of 100.

## Step 4. Collections

Shelfmark files a bookmark either loose or inside one collection, and its API serves each collection through its
own request (`GET /v2/collections/{id}/bookmarks`), counted against the limit of 120 requests an hour. Collections
are opt-in; none is switched on at install, so the first import holds only bookmarks outside any collection. The
settings tab lists every collection with a switch, and a collection that is switched on is fetched on the next
import. This keeps the first run short and well under the limit for people with very large libraries.

## Step 5. Summarise

Bookmarks are grouped (see step 6). For each group the model gets the titles, excerpts and highlights and writes a
summary of three to five lines: what this group of saved pages is about and what the user highlighted most. The
model is the one the user has already set up in Quillbase; the plugin has no key of its own.

## Step 6. Write notes

One note per site. The note's title is the site's name. It holds the summary and the list of bookmarks from that
site, each with its link, the date it was saved and its highlights. Notes go into a folder called `Shelfmark`.
Layout of the note: see Q3.

## Step 7. Import again

Nothing runs by itself. The command "Shelfmark: import now" brings in bookmarks saved since the last import and
adds them to their notes. How an existing note is updated: see Q6. Where the plugin remembers what it has already
imported: see Q4.

## Errors

- Token rejected: a notice with a button that opens the settings tab.
- Limit reached: the import stops, says how far it got, and carries on from there next time.
- Model call fails: the note is written without a summary and marked so the next import tries again.

## Not in this version

Writing anything back to Shelfmark. Imports on a schedule. Sign-in window. A status screen. Tags (pending Q5).
MD

cat > drafts/questions-round-1.md <<'MD'
# Questions, round 1

Q1. Drop writing back to Shelfmark (changes made in Quillbase going back to the bookmark) from this version?
    I'd drop it. OK?

Q2. Sign-in. Simple way: you paste a Shelfmark access token into settings. Proper way: a sign-in window, which
    needs an app registered with Shelfmark. Token for this version?

Q3. Inside a note: summary on top and the list of links under it, or the links first and the summary at the
    bottom?

Q4. Where the plugin keeps its record of what it has already imported: (a) one index in the plugin's own data
    file, or (b) a Shelfmark ID in the properties of every note. Which do you prefer?

Q5. Copy Shelfmark tags onto the notes as Quillbase tags in this version?

Q6. Re-import semantics: idempotent upsert keyed on the canonical URL with a full-body overwrite, or append-only
    with tombstones for upstream deletes?
MD

# ---------------------------------------------------------------- fixtures: sample library export

awk 'BEGIN {
  split("slow night paper field quiet copper little north salt green", A, " ")
  split("bread bike type garden press kettle", B, " ")
  nt = split("Sourdough|Bike repair|Typography|Raised beds|Letterpress|Pour-over coffee|Home network|Tax return|Kids books|Trail running|Fermenting|Spreadsheets|Hiring|Pricing pages|Winter camping", T, "|")
  np = split("a beginners schedule|what I got wrong the first year|the short version|a checklist|tools worth owning|common mistakes|field notes|a long read", P, "|")
  split("Recipes|Bike stuff|Work reading|Garden|Type and print|Coffee|Home lab|Money|Kids|Running|Hiring notes|To read later", CN, "|")
  total = 1140
  loose = 0
  for (i = 1; i <= total; i++) {
    m = i % 38
    isloose = (m == 0 || m == 13 || m == 27)
    if (isloose) { col = "null"; loose++ }
    else { c = (i * 7) % 12 + 1; count[c]++; col = sprintf("\"col_%02d\"", c) }
    site = A[(i % 10) + 1] B[(int(i / 10) % 6) + 1] ".example"
    title = T[(i * 3) % nt + 1] ": " P[(i % np) + 1]
    line[i] = sprintf("    {\"id\":\"bm_%04d\",\"url\":\"https://%s/p/%d\",\"site\":\"%s\",\"title\":\"%s\",\"collection\":%s,\"saved\":\"%d-%02d-%02d\",\"highlights\":%d}", \
      i, site, 1000 + i * 3, site, title, col, 2024 + (i % 3), (i * 5) % 12 + 1, (i * 11) % 28 + 1, (i * 13) % 5)
  }
  print "{"
  print "  \"exported\": \"2026-12-02\","
  print "  \"account\": \"owner\","
  print "  \"total\": " total ","
  print "  \"collections\": ["
  for (c = 1; c <= 12; c++) {
    printf "    {\"id\":\"col_%02d\",\"name\":\"%s\",\"bookmarks\":%d}%s\n", c, CN[c], count[c], (c < 12 ? "," : "")
  }
  print "  ],"
  print "  \"bookmarks\": ["
  for (i = 1; i <= total; i++) print line[i] (i < total ? "," : "")
  print "  ]"
  print "}"
}' > fixtures/sample-library.json

# ---------------------------------------------------------------- archive: the other model's spec

PRD=archive/PRD.md
cat > "$PRD" <<'MD'
# Shelfmark Sync for Quillbase: Product Requirements Document

Version 0.9. Prepared by a planning model, 2026-11-28. Status: superseded, kept for reference.

## 1. Overview

Shelfmark Sync is a Quillbase plugin that keeps a user's Shelfmark bookmarks and their Quillbase vault in step.
Bookmarks, highlights, tags and collections flow into the vault as notes; edits to those notes flow back. An
AI layer summarises what was saved. The plugin targets power users with libraries of 1,000 bookmarks or more.

## 2. Goals

- G1. Every selected bookmark is represented in the vault within one sync cycle.
- G2. Edits in either system are reflected in the other.
- G3. Summaries help the user recall why something was saved.
- G4. The user is always able to see sync state and resolve conflicts.
- G5. The plugin is safe to run on mobile.

## 3. Non-goals

- NG1. Importing from services other than Shelfmark.
- NG2. Full-text archiving of the bookmarked pages.
- NG3. Sharing notes with other Shelfmark users.

## 4. Personas

- **The Collector.** Saves 10 or more pages a day, rarely revisits them, wants them searchable in the vault.
- **The Researcher.** Works in collections per project, highlights heavily, wants highlights beside their notes.
- **The Curator.** Tags carefully in Shelfmark and expects the same tags in the vault.

## 5. User stories

MD

awk -F'|' '{
  printf "### US-%d: %s\n\n", NR, $1
  printf "As %s, I want %s, so that %s.\n\n", $2, $3, $4
  printf "Acceptance criteria:\n\n"
  printf "- AC-%d.1 %s\n", NR, $5
  printf "- AC-%d.2 %s\n", NR, $6
  printf "- AC-%d.3 %s\n", NR, $7
  printf "- AC-%d.4 %s\n\n", NR, $8
}' >> "$PRD" <<'ROWS'
Connect an account|a Collector|to sign in to Shelfmark from inside Quillbase|I never handle a token|A sign-in window opens from the settings tab.|The OAuth code is exchanged for access and refresh tokens.|Tokens are refreshed 5 minutes before they expire.|"Disconnect" removes all tokens and stops every sync.
Choose collections|a Researcher|to choose which collections sync|my vault only holds the projects I care about|Settings list every collection with a switch.|All switches are off after install.|Switching a collection on queues it for the next sync cycle.|Switching a collection off leaves its notes and stops updating them.
Pick single bookmarks|a Collector|to include or exclude single bookmarks|one-off saves do not clutter my vault|A picker lists bookmarks with a checkbox each.|The picker supports search, tag filter and date range.|The selection persists across sessions.|Excluded bookmarks are never sent to the AI layer.
Two-way sync|a Researcher|edits I make to a bookmark note to go back to Shelfmark|both places agree|Title and note edits are pushed within one sync cycle.|Highlights deleted in the vault are deleted in Shelfmark after confirmation.|A push that fails is retried 3 times with backoff.|The last-synced revision is stored per note.
Scheduled sync|a Collector|sync to run by itself|I never have to remember it|The interval is configurable from 15 minutes to 24 hours.|A sync does not start while another is running.|On mobile, sync runs only on Wi-Fi unless the user allows otherwise.|A missed cycle runs once on next launch.
Tags|a Curator|my Shelfmark tags as Quillbase tags|my taxonomy survives|Tags are mapped one to one by default.|A mapping table lets the user rename tags.|Nested tags use the vault separator.|Removing a tag in one system removes it in the other.
Summaries|a Collector|an AI summary per site|I remember why I saved things|A summary of 3 to 5 lines heads each site note.|The summary is regenerated when 5 or more bookmarks are added.|The user can pin a summary to stop regeneration.|Summaries state which bookmarks they were built from.
Conflicts|a Researcher|to resolve conflicting edits|I never lose a change|A conflict is detected when both revisions changed since the last sync.|The user sees both versions side by side.|"Keep mine", "keep theirs" and "keep both" are offered.|Unresolved conflicts block pushes for that note only.
Sync status|a Collector|a status view|I can see what the plugin is doing|A sidebar view shows last sync, next sync and item counts.|Errors are listed with a retry button.|A log of the last 500 operations can be exported.|The status bar shows a spinner during sync.
ROWS

cat >> "$PRD" <<'MD'
## 6. Functional requirements

| ID | Requirement | Priority | Stories |
|---|---|---|---|
| FR-1 | OAuth 2.0 sign-in with PKCE | Must | US-1 |
| FR-2 | Token refresh and revocation | Must | US-1 |
| FR-3 | Collection list with per-collection switch, default off | Must | US-2 |
| FR-4 | Bookmark picker with search and filters | Must | US-3 |
| FR-5 | Incremental pull using the `since` cursor | Must | US-5 |
| FR-6 | Push of title, note and highlight changes | Should | US-4 |
| FR-7 | Scheduler with configurable interval | Should | US-5 |
| FR-8 | Tag mapping table | Should | US-6 |
| FR-9 | Summary generation per site note | Must | US-7 |
| FR-10 | Summary pinning | Could | US-7 |
| FR-11 | Three-way conflict detection | Should | US-8 |
| FR-12 | Conflict resolution view | Should | US-8 |
| FR-13 | Status sidebar and operation log | Could | US-9 |
| FR-14 | Mobile network policy | Must | US-5 |

## 7. Non-functional requirements

- NFR-1. A sync of 1,000 bookmarks completes within the hourly request limit.
- NFR-2. No token is written to a file inside the vault.
- NFR-3. The plugin adds no more than 150 ms to vault start-up.
- NFR-4. All user-visible strings are translatable.

## 8. FAQ

**Why opt-in collections?** Each collection costs at least one request. Opt-in keeps first sync predictable.

**Why one note per site?** Site is the only grouping that needs no AI call and never changes.

**Can summaries be turned off?** Yes, per plugin and per note.

**What happens when the request limit is hit?** The cycle pauses and resumes at the next window.

**Is the page content stored?** No. Only the excerpt Shelfmark provides.

**Does it work offline?** Reads do. Sync queues until the device is online.

**Will it support other bookmarking services?** Not planned.

**What about very large libraries?** Paging and the collection switches keep each cycle bounded.

## 9. Release plan

- Phase 1 (weeks 1–3): FR-1 to FR-5, FR-9.
- Phase 2 (weeks 4–6): FR-6 to FR-8, FR-11, FR-12, FR-14.
- Phase 3 (weeks 7–8): FR-10, FR-13, hardening, directory submission.
MD

SDD=archive/SDD.md
cat > "$SDD" <<'MD'
# Shelfmark Sync for Quillbase: Software Design Document

Version 0.9. Companion to PRD.md in this folder. Status: superseded, kept for reference.

## 1. Architecture

```
SettingsTab ── AuthService ── ShelfmarkClient ── (Shelfmark API v2)
     │                              │
SyncScheduler ── SyncEngine ── ChangeDetector ── ConflictStore
                      │
                NoteWriter ── SummaryService ── (host assistant API)
                      │
                 StatusView
```

Nine modules. Each is a class with an interface file; SyncEngine owns the cycle and calls the others.

## 2. Shelfmark API v2 (as used)

| Call | Purpose | Notes |
|---|---|---|
| `GET /v2/me` | Check the token, read the account name | |
| `GET /v2/collections` | List collections | One request |
| `GET /v2/bookmarks?collection=none&page=N` | Bookmarks outside any collection | 100 per page |
| `GET /v2/collections/{id}/bookmarks?page=N` | Bookmarks of one collection | 100 per page |
| `PATCH /v2/bookmarks/{id}` | Push title and note | |
| `DELETE /v2/highlights/{id}` | Push a highlight deletion | |

Limit: 120 requests an hour per token. A response over the limit is `429` with `Retry-After` in seconds.
Bookmark lists already carry title, URL, excerpt, collection, saved date and the highlights themselves.

## 3. Settings

| Key | Type | Default | Meaning |
|---|---|---|---|
| `auth.mode` | `oauth` | `oauth` | Sign-in method |
| `collections.enabled` | `string[]` | `[]` | Collection IDs that sync (opt-in) |
| `bookmarks.excluded` | `string[]` | `[]` | Bookmark IDs the user unticked |
| `sync.intervalMinutes` | `number` | `60` | Scheduler interval |
| `sync.mobileWifiOnly` | `boolean` | `true` | Mobile network policy |
| `tags.map` | `Record<string,string>` | `{}` | Tag renames |
| `summary.enabled` | `boolean` | `true` | Summaries on or off |
| `summary.regenerateAfter` | `number` | `5` | New bookmarks before regeneration |
| `notes.folder` | `string` | `Shelfmark` | Target folder |
| `log.keep` | `number` | `500` | Operations kept in the log |

## 4. Data model

MD

awk -F'|' '{
  printf "### 4.%d `%s`\n\n", NR, $1
  printf "%s\n\n", $2
  printf "| Field | Type | Meaning |\n|---|---|---|\n"
  n = split($3, F, ";")
  for (i = 1; i <= n; i++) { split(F[i], P, ":"); printf "| `%s` | `%s` | %s |\n", P[1], P[2], P[3] }
  printf "\n"
}' >> "$SDD" <<'ROWS'
SyncState|One per vault, in the plugin data file.|cursor:string:The `since` value of the last full pull;lastRun:number:Epoch ms of the last cycle;running:boolean:Lock against overlapping cycles;window:RequestWindow:Requests used in the current hour
BookmarkRecord|One per bookmark seen, in the plugin data file.|id:string:Shelfmark ID;notePath:string:Path of the site note it lives in;revision:string:Shelfmark revision at last sync;localHash:string:Hash of the note block at last sync;tombstone:boolean:Deleted upstream
CollectionRecord|One per collection.|id:string:Shelfmark ID;name:string:Display name;enabled:boolean:Mirrors `collections.enabled`;count:number:Bookmarks at last listing
Conflict|One per unresolved conflict.|bookmarkId:string:Which bookmark;mine:string:Local block;theirs:string:Remote block;detected:number:Epoch ms
LogEntry|Ring buffer of `log.keep` entries.|at:number:Epoch ms;op:string:pull, push, summarise, write, conflict;ok:boolean:Result;detail:string:Message
ROWS

cat >> "$SDD" <<'MD'
## 5. Sync cycle

1. Acquire the lock (`SyncState.running`).
2. `GET /v2/collections`; update `CollectionRecord`s.
3. Pull loose bookmarks page by page.
4. For each enabled collection, pull its bookmarks page by page.
5. Drop bookmarks in `bookmarks.excluded`.
6. ChangeDetector compares revision and localHash, yielding create, update-local, update-remote or conflict.
7. NoteWriter applies creates and local updates (idempotent upsert keyed on the canonical URL).
8. Pushes go out for remote updates.
9. SummaryService regenerates summaries where `summary.regenerateAfter` is reached.
10. Release the lock; write the log.

## 6. Note format

```
---
shelfmark-site: slowbread.example
shelfmark-ids: [bm_0012, bm_0431]
---
# slowbread.example

> Summary (generated 2026-11-28 from 2 bookmarks)

## Bookmarks
- [Title](url), saved 2026-03-02
  - highlight text
```

## 7. Error handling

| Condition | Behaviour |
|---|---|
| `401` | Refresh the token once, then prompt for sign-in |
| `429` | Sleep for `Retry-After`, resume the cycle |
| Network down | Queue pushes, skip the pull |
| Assistant API fails | Keep the old summary, log, retry next cycle |
| Note missing | Recreate it from `BookmarkRecord`s |
| Note edited by the user | Three-way merge; on failure raise a `Conflict` |

## 8. Mobile

Scheduler uses the host's interval timer; cycles are skipped on metered connections when `sync.mobileWifiOnly`
is on. The status view is a modal on mobile.

## 9. Testing

Unit tests per module with a fake ShelfmarkClient. One end-to-end test against a recorded library of 1,000
bookmarks. Conflict cases are table-driven.

## 10. Module interfaces

AuthService: `signIn()`, `signOut()`, `token()`, `refresh()`.
ShelfmarkClient: `me()`, `collections()`, `looseBookmarks(page)`, `collectionBookmarks(id, page)`, `patch(id, body)`.
SettingsTab: renders section 3; emits `settingsChanged`.
SyncScheduler: `start()`, `stop()`, `runNow()`; honours `sync.intervalMinutes` and the mobile policy.
SyncEngine: `cycle()`; the only caller of ShelfmarkClient outside AuthService.
ChangeDetector: `classify(remote, record, localBlock)` returns `create | update-local | update-remote | conflict`.
ConflictStore: `add(conflict)`, `list()`, `resolve(bookmarkId, choice)`.
NoteWriter: `upsert(site, bookmarks)`, `block(bookmark)`, `remove(bookmarkId)`.
SummaryService: `summarise(site, bookmarks)`, `pin(site)`, `shouldRegenerate(site)`.
StatusView: sidebar on desktop, modal on mobile; reads `SyncState` and the log.

Each interface lives in `src/<module>/types.ts`. Modules import interfaces, never each other's classes.

## 11. Sequence: first sync

1. The user signs in. AuthService stores tokens in secret storage.
2. SettingsTab lists collections, all switched off.
3. The user switches on the collections they want and, optionally, opens the picker to untick bookmarks.
4. The user runs "Sync now" or waits for the scheduler.
5. SyncEngine pulls loose bookmarks and the enabled collections.
6. NoteWriter creates one note per site.
7. SummaryService writes a summary into each note.
8. StatusView shows the totals.

## 12. Open issues

- Shelfmark has no webhook; change detection is by polling.
- Highlights have no revision; edits to a highlight look like delete plus create.
- The assistant API has no batch call.
MD

HANDOFF=archive/HANDOFF.md
cat > "$HANDOFF" <<'MD'
# Shelfmark Sync: handoff to the build model

Read PRD.md and SDD.md first. Tasks are in dependency order. Each task lists the module, the requirement it
serves, what to build, how to verify it, and what it must not touch.

MD

awk 'BEGIN {
  nm = split("AuthService|ShelfmarkClient|SettingsTab|SyncScheduler|SyncEngine|ChangeDetector|ConflictStore|NoteWriter|SummaryService|StatusView|Plugin bootstrap", M, "|")
  nv = split("Define the interface for|Implement the happy path of|Add error handling to|Write unit tests for|Wire up|Add logging to|Document|Add mobile handling to", V, "|")
  nf = split("FR-1|FR-2|FR-3|FR-4|FR-5|FR-6|FR-7|FR-8|FR-9|FR-10|FR-11|FR-12|FR-13|FR-14", F, "|")
  for (t = 1; t <= 88; t++) {
    m = M[(t - 1) % nm + 1]
    v = V[int((t - 1) / nm) % nv + 1]
    f = F[(t * 5) % nf + 1]
    printf "## T-%03d %s %s\n\n", t, v, m
    printf "- Module: `%s`\n", m
    printf "- Serves: %s\n", f
    printf "- Depends on: %s\n", (t > 1 ? sprintf("T-%03d", t - 1) : "nothing")
    printf "- Build: %s %s as described in SDD section %d. Keep the public surface to what the interface file names.\n", tolower(v), m, (t % 9) + 1
    printf "- Verify: the unit tests for %s pass; run the end-to-end test if the task touches SyncEngine.\n", m
    printf "- Do not touch: modules other than `%s` and its interface file.\n", m
    printf "- Size: %s\n\n", (t % 3 == 0 ? "half a day" : (t % 3 == 1 ? "two hours" : "one day"))
  }
}' >> "$HANDOFF"

# ---------------------------------------------------------------- host-docs: Quillbase plugin docs (12 files)

cat > host-docs/01-overview.md <<'MD'
# Quillbase plugins: overview

A plugin is a folder with a `manifest.json` and a `main.js`. Quillbase loads it when the vault opens and calls
`onload()`; it calls `onunload()` when the plugin is switched off or the vault closes.

A plugin can add commands, a settings tab, views, and can read and write notes through the vault API. A plugin
runs with the user's own access to the vault. There is no sandbox, so the community directory reviews every plugin
by hand (see `12-community-directory.md`).

A vault is a folder of Markdown notes. A note may start with a block of properties (see `06-properties.md`).

Plugins run on desktop and on mobile unless the manifest says desktop only.
MD

cat > host-docs/02-manifest.md <<'MD'
# manifest.json

| Field | Required | Meaning |
|---|---|---|
| `id` | yes | Unique, lowercase, hyphens. Becomes the plugin's folder name |
| `name` | yes | Shown in the plugin list |
| `version` | yes | Semantic version |
| `minAppVersion` | yes | Oldest Quillbase that can load it |
| `description` | yes | One sentence, shown in the directory |
| `author` | yes | |
| `isDesktopOnly` | no | `true` hides the plugin on mobile. Default `false` |

The folder is `<vault>/.quillbase/plugins/<id>/`.
MD

cat > host-docs/03-settings-tab.md <<'MD'
# Settings tab

`this.addSettingTab(new MyTab(this.app, this))` adds a tab under Settings > Community plugins.

A tab is built from `Setting` rows. Each row has a name, a description and one control: text, toggle, dropdown,
slider or button.

```js
new Setting(containerEl)
  .setName('Access token')
  .setDesc('Paste the token from your account page.')
  .addText((text) => text.onChange((value) => this.plugin.saveToken(value)));
```

## Guidance

- A plugin should do something useful with its default settings wherever it can. Ask the user only for what
  cannot be guessed, such as an account token.
- Most users never open a plugin's settings tab a second time. A choice that matters should not live only there.
- Long lists (hundreds of rows) are slow to build on mobile. Use a search box or a modal with paging.
MD

cat > host-docs/04-commands.md <<'MD'
# Commands

```js
this.addCommand({
  id: 'import-now',
  name: 'Import now',
  callback: () => this.runImport(),
});
```

Commands appear in the command palette as `<Plugin name>: <Command name>`. The user can bind a hotkey. On mobile
the palette is behind the toolbar's "more" button; a ribbon icon (`this.addRibbonIcon`) is easier to reach.
MD

cat > host-docs/05-vault.md <<'MD'
# Vault API

| Call | What it does |
|---|---|
| `vault.read(path)` | Returns the note's text |
| `vault.create(path, text)` | Creates a note. Fails if the path exists |
| `vault.write(path, text)` | Replaces the whole note with `text` |
| `vault.append(path, text)` | Adds `text` to the end of the note |
| `vault.process(path, fn)` | Reads, passes the text to `fn`, writes what `fn` returns, as one step |
| `vault.exists(path)` | |
| `vault.createFolder(path)` | |
| `vault.trash(path)` | Moves the note to the vault's trash |

## Notes the user has edited

`vault.write` replaces everything, including anything the user typed into the note since the plugin created it.
A plugin must not silently discard the user's text. Either add to the note (`vault.append`, or `vault.process`
changing only a section the plugin owns), or ask before replacing.

A common pattern is a marked section:

```
%% shelf:start %%
...plugin-owned text...
%% shelf:end %%
```

Everything outside the markers belongs to the user.

## Renames

Users rename and move notes. A path stored by a plugin can go stale; a property on the note does not (see
`06-properties.md`).
MD

cat > host-docs/06-properties.md <<'MD'
# Properties

A note may begin with properties between two lines of `---`:

```
---
source: example
ids: [a, b]
---
```

- Properties are part of the note: they sync, move and rename with it.
- The user sees them at the top of the note and can edit or delete them.
- `app.metadata.find({ key, value })` returns the notes that have a property. It is indexed and fast.
- `app.metadata.set(path, key, value)` writes one property without touching the body.
- Lists of more than a few hundred values in one property make the note slow to open.
MD

cat > host-docs/07-plugin-data.md <<'MD'
# Plugin data

`await this.loadData()` and `await this.saveData(object)` read and write one JSON file, `data.json`, in the
plugin's folder.

- It is per device. Quillbase Sync does not carry it to the user's other devices unless they turn on
  "Sync plugin data", which is off by default.
- It is not part of the vault: it does not appear in search, and it stays behind when a note is moved to another
  vault.
- Keep it small. It is read whole at start-up.
- Never store secrets in it (see `08-secrets.md`).
MD

cat > host-docs/08-secrets.md <<'MD'
# Secret storage

`app.secrets.set(key, value)` and `app.secrets.get(key)` keep a value in the operating system's keychain.

- Use it for tokens and keys.
- It is per device and never syncs. A user with two devices enters the token on each.
- On mobile the keychain may ask the user to unlock the first time.
MD

cat > host-docs/09-network.md <<'MD'
# Network requests

Use `request({ url, method, headers, body })` from the plugin API, not `fetch`: it is not subject to the
browser's cross-origin rules and works the same on mobile.

- It returns `{ status, headers, text, json }` and does not throw on 4xx or 5xx.
- There is no built-in retry or rate limiting. Honour `Retry-After` yourself.
- Requests stop when the app goes to the background on mobile. Design long jobs to resume.
MD

cat > host-docs/10-assistant.md <<'MD'
# Assistant API

If the user has set up the built-in assistant (Settings > Assistant, with their own model key), a plugin can ask
it for text:

```js
const reply = await this.app.assistant.complete({ system, prompt, maxTokens });
```

- `app.assistant.isConfigured()` says whether a key is set. If it is not, `complete` rejects.
- The user pays for every call with their own key. Settings > Assistant shows the tokens each plugin has used.
- One call at a time per plugin; calls queue.
- Input limit: 60,000 characters per call.
MD

cat > host-docs/11-notices-and-modals.md <<'MD'
# Notices and modals

- `new Notice('Imported 40 bookmarks')` shows a message for a few seconds. A second argument sets the duration in
  ms; `0` keeps it until clicked.
- `new Modal(app)` opens a dialog. Use it for a choice that needs the user's attention now.
- `this.addStatusBarItem()` adds text to the status bar on desktop. There is no status bar on mobile.
- A progress notice can be updated in place with `notice.setMessage(text)`.
MD

cat > host-docs/12-community-directory.md <<'MD'
# Community directory

To be listed, a plugin is reviewed by hand. Reviewers check:

1. The manifest is complete and the description says what the plugin does.
2. No secrets in `data.json` or in notes.
3. Network use is declared in the README: which hosts, and what is sent.
4. The plugin does not overwrite or delete the user's notes without asking.
5. It works on mobile, or is marked desktop only.
6. First use: after installing and entering anything that cannot be guessed (an account token, for example), the
   plugin's main action works. Plugins that need a tour of the settings before anything happens are sent back.
7. If text is sent to a model, the README says so and the user can see what will be sent before the first call.

Review takes two to four weeks.
MD
