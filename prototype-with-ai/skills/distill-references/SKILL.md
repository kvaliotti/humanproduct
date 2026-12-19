---
name: distill-references
description: Start a prototype from a product that already gets the experience right. Recreate the reference, write down why it works, then build the user's experience from those principles.
disable-model-invocation: true
argument-hint: "[screenshots, product names, or what kind of reference to find]"
---

# Distill references

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

Use it when another product has this feature done well, when one product "gets" this kind of experience even in another category, or when a new product has no design foundation yet. It works for landing pages too.

1. **References.** Take the user's screenshots. Without any, search (a design-reference tool when one is connected, otherwise the web) and bring back three to five candidates for the user to choose from, including one from outside the category. Ask what to take from each and what to leave.
2. **Recreate** the chosen reference faithfully in plain HTML and CSS, and compare your screenshot with the original. Recreating it is how the structure gets understood.
3. **Principles.** Write five to eight lines on why it works: the structure, the order things appear in, where the emphasis sits, and what it gets the user to do. Save them beside the recreation.
4. **Build** the user's experience from the principles and the session brief, in a fresh sub-agent that gets the principles and the recreation. Take the structure and the behaviour; leave the other product's name, logo, characters and illustrations.
   - In an existing product: adapt it to the design system, and report what could not be adapted as new component proposals.
   - With no product yet: the recreation is the foundation. Then change the type, colour and shape until it is the user's own, and write the tokens down as the start of a design system.

End the build on the checks in `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`.
