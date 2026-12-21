#!/usr/bin/env bash
# Shared generator for the event-tracking eval fixtures.
# Reads an event table on stdin and writes a typed event registry plus the files that capture each event.
#
#   bash fixture-registry.sh [--root DIR] [--common] [--catalog FILE] < table
#
# Table rows:   Event Name|side|path|function|props
#   side   b = browser call site (track), s = server call site (captureServer)
#          - = registry entry only: the case's own fixture writes the file that captures it.
#              For these rows field 3 is the source path shown in the catalogue and
#              field 4 is the side label (client / server / client + server).
#   props  comma-separated snake_case property names; may be empty
# A name may appear on several rows (one call site per row); it gets one registry entry.
#
#   --root DIR      write under DIR (default: the current directory)
#   --common        add about thirty events any SaaS product has (team, settings, notifications, support, ...)
#   --catalog FILE  also write the events as a markdown catalogue (event, side, properties, source)
set -euo pipefail

root="."
common=0
catalog=""
while [ $# -gt 0 ]; do
  case "$1" in
    --root) root="$2"; shift 2 ;;
    --common) common=1; shift ;;
    --catalog) catalog="$2"; shift 2 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

mkdir -p "$root/src/lib"

common_rows() {
cat <<'ROWS'
Account - Session - Started|b|src/hooks/useSession.ts|onSessionStarted|platform
Account - Deletion - Requested|s|src/app/api/account/delete/route.ts|requestDeletion|reason_code
Team - Invite - Sent|b|src/components/team/InviteDialog.tsx|onInviteSent|role,invite_count
Team - Invite - Accepted|s|src/app/api/team/invites/route.ts|acceptInvite|role
Team - Member - Removed|s|src/app/api/team/members/route.ts|removeMember|role
Team - Role - Changed|s|src/app/api/team/members/route.ts|changeRole|from_role,to_role
Settings - Profile - Updated|b|src/components/settings/ProfileForm.tsx|onProfileSaved|fields_changed
Settings - Password - Changed|s|src/app/api/account/password/route.ts|changePassword|
Settings - Two Factor - Enabled|s|src/app/api/account/two-factor/route.ts|enableTwoFactor|method
Settings - Notification Preferences - Updated|b|src/components/settings/NotificationPrefs.tsx|onPrefsSaved|channel,enabled
Settings - Language - Changed|b|src/components/settings/LanguagePicker.tsx|onLanguageChanged|locale
Settings - Timezone - Changed|b|src/components/settings/LanguagePicker.tsx|onTimezoneChanged|utc_offset
Notification - Email - Sent|s|src/workers/send-email.ts|sendEmail|template
Notification - Email - Bounced|s|src/app/api/webhooks/mail/route.ts|recordBounce|template,bounce_type
Notification - Push - Sent|s|src/workers/send-push.ts|sendPush|template
Notification - Digest - Sent|s|src/workers/weekly-digest.ts|sendDigest|item_count
Notification - Inbox - Viewed|b|src/components/notifications/InboxPanel.tsx|onInboxViewed|unread_count
Support - Help Article - Viewed|b|src/components/support/HelpPanel.tsx|onArticleViewed|article_slug
Support - Contact Form - Submitted|b|src/components/support/ContactForm.tsx|onContactSubmitted|topic
Support - Feedback - Submitted|b|src/components/support/FeedbackWidget.tsx|onFeedbackSubmitted|rating
Onboarding - Checklist - Viewed|b|src/components/onboarding/Checklist.tsx|onChecklistViewed|steps_done
Onboarding - Step - Completed|b|src/components/onboarding/Checklist.tsx|onStepCompleted|step
Onboarding - Checklist - Dismissed|b|src/components/onboarding/Checklist.tsx|onChecklistDismissed|steps_done
Onboarding - Tour - Completed|b|src/components/onboarding/Tour.tsx|onTourCompleted|steps_seen
Search - Query - Submitted|b|src/hooks/useSearch.ts|onSearchSubmitted|scope,result_count
Search - Result - Opened|b|src/hooks/useSearch.ts|onResultOpened|scope,position
Export - File - Requested|b|src/components/export/ExportMenu.tsx|onExportRequested|format
Export - File - Completed|s|src/workers/export-file.ts|completeExport|format,row_count
Integration - Accounting - Connected|s|src/app/api/integrations/accounting/route.ts|connectAccounting|provider
Integration - Accounting - Disconnected|s|src/app/api/integrations/accounting/route.ts|disconnectAccounting|provider
ROWS
}

{
  cat
  if [ "$common" = 1 ]; then common_rows; fi
} | awk -F'|' -v root="$root" -v catalog="$catalog" '
function key(name,   k) {
  k = toupper(name)
  gsub(/[^A-Z0-9]+/, "_", k)
  sub(/^_+/, "", k); sub(/_+$/, "", k)
  return k
}
function camel(s,   parts, n, i, out) {
  n = split(s, parts, "_")
  out = parts[1]
  for (i = 2; i <= n; i++) out = out toupper(substr(parts[i], 1, 1)) substr(parts[i], 2)
  return out
}
function propobj(props, src,   parts, n, i, out) {
  if (props == "") return "{}"
  n = split(props, parts, ",")
  out = "{ "
  for (i = 1; i <= n; i++) out = out parts[i] ": " src "." camel(parts[i]) (i < n ? ", " : " ")
  return out "}"
}
function areaof(name,   a) {
  a = name
  sub(/ - .*/, "", a)
  gsub(/\[/, "", a)
  gsub(/\]/, "", a)
  return a
}
function dirof(path,   d) {
  d = path
  sub(/\/[^\/]*$/, "", d)
  return d
}
function slug(fn,   s) {
  s = fn
  gsub(/[A-Z]/, "-&", s)
  return tolower(s)
}
NF >= 2 && $1 != "" {
  name = $1; side = $2; path = $3; fn = $4; props = $5
  area = areaof(name)
  if (!(area in areaSeen)) { areaSeen[area] = 1; areas[++nAreas] = area }
  if (!(name in nameSeen)) {
    nameSeen[name] = 1
    areaCount[area]++
    areaNames[area, areaCount[area]] = name
    nameProps[name] = props
  }
  if (side == "-") {
    sideLabel[name] = fn
    sources[name] = (name in sources ? sources[name] ", " : "") "`" path "`"
    next
  }
  label = (side == "b" ? "client" : "server")
  if (!(name in sideLabel)) sideLabel[name] = label
  else if (index(sideLabel[name], label) == 0) sideLabel[name] = "client + server"
  sources[name] = (name in sources ? sources[name] ", " : "") "`" path "`"

  file = root "/" path
  if (!(file in fileSeen)) {
    fileSeen[file] = 1
    system("mkdir -p \"" dirof(file) "\"")
    if (side == "b") {
      print "import { track } from \"@/lib/analytics\";" > file
      print "import { EVENTS } from \"@/lib/analytics-events\";" >> file
      print "import type { UiContext } from \"@/lib/ui-context\";" >> file
    } else {
      print "import { captureServer } from \"@/lib/analytics-server\";" > file
      print "import { EVENTS } from \"@/lib/analytics-events\";" >> file
      print "import { store } from \"@/lib/store\";" >> file
      print "import type { JobInput } from \"@/lib/jobs\";" >> file
    }
  }
  print "" >> file
  if (side == "b") {
    nb++
    obj = propobj(props, "ctx")
    if (nb % 3 == 1) {
      print "export function " fn "(ctx: UiContext) {" >> file
      print "  track(EVENTS." key(name) ", " obj ");" >> file
      print "}" >> file
    } else if (nb % 3 == 2) {
      print "export function " fn "(ctx: UiContext) {" >> file
      print "  if (!ctx.userId) return;" >> file
      print "  ctx.onDone?.();" >> file
      print "  track(EVENTS." key(name) ", " obj ");" >> file
      print "}" >> file
    } else {
      print "export async function " fn "(ctx: UiContext) {" >> file
      seg = tolower(area)
      gsub(/ /, "-", seg)
      act = slug(fn)
      sub(/^on-/, "", act)
      print "  const res = await ctx.api.post(\"/api/" seg "/" act "\", ctx.payload);" >> file
      print "  if (!res.ok) {" >> file
      print "    ctx.showError(res.status);" >> file
      print "    return;" >> file
      print "  }" >> file
      print "  track(EVENTS." key(name) ", " obj ");" >> file
      print "}" >> file
    }
  } else {
    ns++
    obj = propobj(props, "input")
    if (ns % 3 == 1) {
      print "export async function " fn "(input: JobInput) {" >> file
      print "  const row = await store.write(\"" slug(fn) "\", input);" >> file
      print "  captureServer(input.userId, EVENTS." key(name) ", " obj ");" >> file
      print "  return row;" >> file
      print "}" >> file
    } else if (ns % 3 == 2) {
      print "export async function " fn "(input: JobInput) {" >> file
      print "  if (!input.userId) return null;" >> file
      print "  const row = await store.write(\"" slug(fn) "\", input);" >> file
      print "  if (!row) return null;" >> file
      print "  captureServer(input.userId, EVENTS." key(name) ", " obj ");" >> file
      print "  return row;" >> file
      print "}" >> file
    } else {
      print "export async function " fn "(input: JobInput) {" >> file
      print "  await store.transaction(async (tx) => {" >> file
      print "    await tx.write(\"" slug(fn) "\", input);" >> file
      print "  });" >> file
      print "  captureServer(input.userId, EVENTS." key(name) ", " obj ");" >> file
      print "}" >> file
    }
  }
  close(file)
}
END {
  reg = root "/src/lib/analytics-events.ts"
  print "/**" > reg
  print " * Analytics event registry: the only place an event name is written." >> reg
  print " *" >> reg
  print " * Convention: `Area - Subarea - Action`" >> reg
  print " *   - Title Case words, \" - \" (space, hyphen, space) between the parts" >> reg
  print " *   - the action is in the past tense (Started, Completed, Sent)" >> reg
  print " *   - `Area - Action` when there is no subarea" >> reg
  print " *" >> reg
  print " * Add the constant here first. track() and captureServer() accept EventName only," >> reg
  print " * so an inline string does not compile." >> reg
  print " */" >> reg
  print "export const EVENTS = {" >> reg
  for (a = 1; a <= nAreas; a++) {
    area = areas[a]
    print "  // " area >> reg
    for (i = 1; i <= areaCount[area]; i++) {
      name = areaNames[area, i]
      print "  " key(name) ": \"" name "\"," >> reg
    }
  }
  print "} as const;" >> reg
  print "" >> reg
  print "export type EventKey = keyof typeof EVENTS;" >> reg
  print "export type EventName = (typeof EVENTS)[EventKey];" >> reg
  close(reg)

  if (catalog != "") {
    system("mkdir -p \"" dirof(catalog) "\"")
    print "# Event catalogue" > catalog
    print "" >> catalog
    print "One row per event in the app registry (`src/lib/analytics-events.ts`). Side says where the capture call runs. Properties are the event properties sent with it." >> catalog
    for (a = 1; a <= nAreas; a++) {
      area = areas[a]
      print "" >> catalog
      print "## " area >> catalog
      print "" >> catalog
      print "| Event | Side | Properties | Source |" >> catalog
      print "|---|---|---|---|" >> catalog
      for (i = 1; i <= areaCount[area]; i++) {
        name = areaNames[area, i]
        p = nameProps[name]
        gsub(/,/, ", ", p)
        if (p == "") p = "none"
        print "| `" name "` | " sideLabel[name] " | " p " | " sources[name] " |" >> catalog
      }
    }
    close(catalog)
  }
}
'

cat > "$root/src/lib/analytics.ts" <<'TS'
import posthog from "posthog-js";
import type { EventName } from "./analytics-events";

type Props = Record<string, string | number | boolean | null | undefined>;

let started = false;

export function initAnalytics() {
  if (started || typeof window === "undefined") return;
  posthog.init(process.env.NEXT_PUBLIC_POSTHOG_KEY!, {
    api_host: "https://eu.i.posthog.com",
    capture_pageview: true,
    autocapture: false,
    person_profiles: "identified_only",
  });
  started = true;
}

export function identify(userId: string, traits: Props = {}) {
  if (!started) return;
  posthog.identify(userId, traits);
}

export function resetAnalytics() {
  if (!started) return;
  posthog.reset();
}

/** Browser capture. Event names come from the registry. */
export function track(event: EventName, properties: Props = {}) {
  if (!started) return;
  posthog.capture(event, properties);
}
TS

cat > "$root/src/lib/analytics-server.ts" <<'TS'
import { PostHog } from "posthog-node";
import type { EventName } from "./analytics-events";

const client = new PostHog(process.env.POSTHOG_KEY!, { host: "https://eu.i.posthog.com" });

/** Server capture. A real user id, or no capture at all. */
export function captureServer(
  userId: string | null | undefined,
  event: EventName,
  properties: Record<string, unknown> = {},
) {
  if (!userId) return;
  client.capture({ distinctId: userId, event, properties });
}

export async function flushAnalytics() {
  await client.shutdown();
}
TS

cat > "$root/src/lib/ui-context.ts" <<'TS'
/** What a screen hands to its event handlers. Screens extend this with their own fields. */
export type UiContext = {
  userId: string | null;
  api: { post: (path: string, body: unknown) => Promise<{ ok: boolean; status: number }> };
  payload: unknown;
  onDone?: () => void;
  showError: (status: number) => void;
  [field: string]: any;
};
TS

cat > "$root/src/lib/jobs.ts" <<'TS'
/** Input of a route handler or a queue job after auth and validation. */
export type JobInput = {
  userId: string | null;
  [field: string]: any;
};
TS

cat > "$root/src/lib/db.ts" <<'TS'
import { PrismaClient } from "@prisma/client";

export const db = new PrismaClient();
TS

cat > "$root/src/lib/store.ts" <<'TS'
import { db } from "./db";

/** One-row write helper for simple handlers. Anything with more than one table uses db directly. */
export const store = {
  write(table: string, row: Record<string, unknown>) {
    return (db as any)[table].create({ data: row });
  },
  transaction<T>(fn: (tx: typeof store) => Promise<T>) {
    return db.$transaction(() => fn(store));
  },
};
TS
