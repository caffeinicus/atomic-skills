---
name: mkt-write-objection-responses
description: "When the user wants answers to the pushback buyers give: 'how do we handle objections', 'prospects say it's too expensive', 'what should reps say when…'. Writes a short spoken response, proof and follow-up question per objection. Not for a competitor-specific card (see mkt-write-battle-card)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "icp (required), product (required), win-loss (optional)"
  outputs: "objection-responses"
---

# Write objection responses

**Job:** Give reps a short, honest answer to each objection buyers raise.

## Inputs

- `icp`: `.atomic/artifacts/icp.md`, for its Objections and the buyer's words. If missing, tell the caller
  to run `mkt-define-icp`.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `win-loss` (optional): `.atomic/artifacts/win-loss.md`. Real loss reasons outrank assumed ones.
- Any objections the user lists in the request.

## Procedure

1. **Collect objections** from the ICP, win-loss and the user. Merge ones that voice the same worry in
   different words. Keep at most 10, the most common or most costly first.
2. **Tag each** with one type: price, timing, fit, risk, competitor, status quo, or authority.
3. **Name the real worry** behind it in one line. "Too expensive" usually means "I'm not sure it pays off".
4. **Write the response** a rep can say out loud in under 20 seconds, at most three sentences:
   agree with whatever is true, answer the real worry, then point to proof.
5. **Attach proof** from `product`, `icp`, `win-loss` or the user. If there is none, write
   `[NEEDS: <the proof that would help>]`. Never invent numbers, customers or quotes.
6. **Add one follow-up question** that keeps the conversation moving.
7. **Add a "don't say"** line: the tempting reply that backfires (arguing, discounting at once, bashing a
   competitor).
8. **Flag honest no-fits.** If the objection is right for this buyer, say so and when to walk away.
9. Write in the product's voice. List every `[NEEDS]` under Gaps.

## Output

`.atomic/artifacts/objection-responses.md`

```markdown
# Objection responses
_Sources: icp, product<, win-loss>_

## 1. "<objection, in the buyer's words>"
- **Type:** price | timing | fit | risk | competitor | status quo | authority
- **Real worry:** <one line>
- **Say:** <at most three sentences>
- **Proof:** <fact and its source, or [NEEDS: …]>
- **Ask next:** <one question>
- **Don't say:** <the reply that backfires>
- **Walk away if:** <when it is a genuine no-fit, or "n/a">

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Every objection in the ICP has a response
- [ ] Each "Say" is at most three sentences
- [ ] Every proof has a source or a `[NEEDS]` marker
- [ ] Each objection has a type and a follow-up question
