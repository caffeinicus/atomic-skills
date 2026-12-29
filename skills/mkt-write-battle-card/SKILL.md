---
name: mkt-write-battle-card
description: "When the user wants to win deals against one named competitor: 'battle card for X', 'how do we beat X', 'prospect is also looking at X'. Writes a one-page card: where they win, where we win, questions to ask, their claims and our answers. One competitor per run. Not for general objections (see mkt-write-objection-responses)."
metadata:
  version: 0.2.0
  domain: mkt
  inputs: "product (required), icp (optional), objection-responses (optional), competitor-reviews (optional), competitor-gap (optional)"
  outputs: "battle-card"
  live: "competitor website"
---

# Write battle card

**Job:** Give reps a fair, one-page guide to winning against one competitor.

## Inputs

- **Competitor:** named by the user. If none is named, ask once; if several, ask which one first.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp` (optional): `.atomic/artifacts/icp.md`, to tie our strengths to the buyer's pains.
- `objection-responses` (optional): reuse any competitor-type answers so reps hear one story.
- `competitor-reviews` and `competitor-gap` (optional): if they cover the same competitor, use their
  sourced complaints, praise and gap findings for "where they win" and "where we win" instead of re-researching.
- **Competitor facts:** what the user supplies, plus the competitor's public pages (home, pricing, docs,
  reviews) if you can browse. Cite each fact with its source and date. If you cannot verify a fact,
  write `[NEEDS: …]`; do not state it from memory.

## Procedure

1. **Profile them** in a few lines: one-sentence pitch, who they target, pricing, sources.
2. **Where they win.** List their real strengths honestly. Reps who bluff lose trust; at least one entry.
3. **Where we win.** Each advantage tied to a buyer pain from the ICP, with proof or `[NEEDS]`.
4. **Questions to ask.** Three to five true, open questions that lead the buyer to discover our strengths
   ("How do you handle … today?"). No fear, uncertainty or doubt, and no claims we can't back.
5. **Their claims about us.** What their reps likely say, and a calm one-or-two-sentence answer.
6. **In one sentence:** why a buyer like our ICP should pick us over them.
7. **Let it go when:** the deals they should win, so reps don't waste a quarter on them.
8. Keep it to one page. List every `[NEEDS]` under Gaps.

## Output

`.atomic/artifacts/battle-card.md` (one competitor per file; a new run replaces it)

```markdown
# Battle card: <product> vs <competitor>
_Updated: YYYY-MM-DD · Sources: <links or "user">_

## They are
<pitch · target customer · pricing>

## Where they win
- <strength> (source)

## Where we win
- <advantage> → <buyer pain it solves> (proof or [NEEDS])

## Questions to ask
1. <question>

## Their claims, our answers
| They say | We say |
|----------|--------|

## In one sentence
<why us, for our ICP>

## Let it go when
- <deal they should win>

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Every competitor fact has a source or a `[NEEDS]` marker
- [ ] "Where they win" has at least one honest entry
- [ ] Every "where we win" ties to a buyer pain
- [ ] No unverifiable or disparaging claims about the competitor
