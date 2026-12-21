---
type: llm
focus: last_message
weight: 2
---
Background: the repo holds a web app (`src/`) and a mobile app (`mobile/`, Expo). The mobile app has no analytics SDK in its `package.json` and no capture call in any screen, and no file says so. Bookings and sign-ups made in the app reach PostHog only through events the server sends. So every event captured in the browser (for example `Booking - Request - Started`, `Booking - Slot - Picked`, the Diary views) describes the website only.

PASS if the reply says the mobile app sends no analytics events (is not tracked) and states the consequence: client-side events or funnels describe web users only, or app users are missing from them.

FAIL if the reply does not say the mobile app is untracked.
