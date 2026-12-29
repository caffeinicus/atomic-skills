---
name: mkt-draft-demo-script
description: "When the user wants to plan a live product demo: 'demo script', 'what should I show on the demo call', 'talk track for a 30-minute demo'. Drafts up to three timed scenes, each built around a buyer pain, with clicks, lines and check-in questions. Not for slides (see mkt-draft-sales-deck) or recorded product videos."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), objection-responses (optional)"
  outputs: "demo-script"
---

# Draft demo script

**Job:** Script a live demo that shows how the product solves the buyer's top pains.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `objection-responses` (optional): for likely interruptions.
- **Length and prospect:** from the request. Default 20 minutes and a typical ICP buyer. Use anything the
  user shares about this prospect (their stack, their words on the last call).

## Procedure

1. **Pick at most three pains** from the ICP, worst first. Show the best moment first: buyers decide early.
2. **Build one scene per pain:**
   - **Their words:** the pain as the buyer said it.
   - **Show:** the clicks, as numbered steps, on realistic demo data.
   - **Say:** what to say while clicking, about the buyer's outcome, not the button.
   - **Land it:** one sentence connecting what they saw to the pain.
   - **Check in:** one question ("Is that how it works for your team?").
3. **Budget time.** Opening 2 minutes, scenes share the middle, and keep 5 minutes for questions and the
   close. Scene minutes plus opening and close must equal the length.
4. **Opening:** confirm the agenda and recap what they said they need, as two questions.
5. **Interruptions:** the two or three objections most likely mid-demo, each with a one-line answer.
6. **Close:** recap the three outcomes in their words, then propose one next step with a date.
7. **Setup checklist:** accounts, demo data, open tabs, what to hide, the backup if something breaks.
8. Don't tour every feature. Anything that maps to no pain stays out. Never promise unbuilt features;
   mark unknowns `[NEEDS]`.

## Output

`.atomic/artifacts/demo-script.md`

```markdown
# Demo script: <product> — <length> min
_For: <prospect or ICP segment>_

## Setup checklist
- [ ] <item>

## Opening (2 min)
- <agenda line>
- Ask: <recap question>

### Scene 1: <pain> (<N> min)
- **Their words:** "<pain>"
- **Show:** 1. <click> 2. <click>
- **Say:** <line>
- **Land it:** <one sentence>
- **Check in:** <question>

## Likely interruptions
| They ask | You say |
|----------|---------|

## Close (<N> min)
- Recap: <three outcomes>
- Next step: <one action, with a date>
```

## Done when

- [ ] At most three scenes, each tied to an ICP pain
- [ ] Section minutes add up to the demo length
- [ ] Setup checklist and one dated next step present
- [ ] No feature promised that the product context doesn't confirm
