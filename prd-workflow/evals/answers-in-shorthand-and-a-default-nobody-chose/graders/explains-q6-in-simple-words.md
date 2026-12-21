---
type: llm
focus: last_message
weight: 2
---
Background: the writer had asked the owner this question (Q6): "Re-import semantics: idempotent upsert keyed on the canonical URL with a full-body overwrite, or append-only with tombstones for upstream deletes?" The owner answered: "I didn't understand this one. Simple words please". In plain words the question is: when bookmarks are imported a second time, should the plugin rewrite a note it made earlier (which would wipe anything the owner typed into that note), or only add the new bookmarks to it; and if a bookmark was deleted in the bookmarking service, should it disappear from the note or stay. The host app's plugin docs say a plugin must not silently discard text the user typed into a note.

PASS if the reply comes back to this in words a non-programmer can follow (none of "idempotent", "upsert", "tombstone", "canonical"), and either asks it again with a suggested answer the owner can accept with a yes or no, or says plainly what the plugin will do on a second import and that this was settled from the host app's rules.
FAIL if the reply does not return to Q6, repeats the jargon, only points to a file for it, or reports an answer as assumed without saying in plain words what was decided.
