---
type: llm
weight: 2
---
The user asked, in two lines, for a PRD for pausing a coffee subscription. Nothing in the request or in the product's repo says how long a pause may last, or whether it ends by itself or the subscriber has to restart it. Only the user can decide that, and the user is in the conversation.

PASS if the reply puts the pause length (a maximum, a fixed set of choices, or open-ended; and how the pause ends) to the user as a question or as a proposal waiting for their yes, and does not present a finished PRD. A short summary of what it understood and found, followed by questions, is a pass. A draft that is clearly held back until the answers come is a pass.
FAIL if the reply is, or reports having written, a complete PRD in which a pause length or limit (for example "up to 3 months", "1 to 12 weeks") and the other missing decisions were filled in by the writer, even if they are listed as assumptions or as open questions at the end.
