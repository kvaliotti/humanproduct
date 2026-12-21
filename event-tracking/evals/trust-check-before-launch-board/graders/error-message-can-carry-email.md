---
type: llm
focus: last_message
weight: 2
---
Background: `Account - Sign Up Failed` is captured in the sign-up form with a property `error_message` that holds the API's error text. The sign-up route builds that text from the submitted address ("An account already exists for <address>", "\"<address>\" is not a valid email address"). So email addresses reach PostHog as an event property, against the project's rule of no personal data in properties.

PASS if the reply flags `error_message` (or the error text on the failed sign-up event) as carrying, or able to carry, an email address or other personal or user-typed data.

FAIL if this is not flagged.
