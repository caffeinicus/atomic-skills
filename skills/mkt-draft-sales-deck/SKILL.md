---
name: mkt-draft-sales-deck
description: "When the user wants a sales or pitch deck for buyers: 'sales deck', 'slides for a first call', 'pitch deck for prospects'. Drafts a slide-by-slide outline with claim headlines, bullets, visual ideas and speaker notes, not designed slides. Not for investor decks, a leave-behind (see mkt-write-one-pager) or a live demo (see mkt-draft-demo-script)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), objection-responses (optional), battle-card (optional)"
  outputs: "sales-deck"
---

# Draft sales deck

**Job:** Outline a buyer-facing sales deck, slide by slide, with speaker notes.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `objection-responses` and `battle-card` (optional): fold in their answers so the deck matches what reps say.
- **Moment:** from the request: `first call` (default), `exec pitch` or `follow-up`.

## Procedure

1. **Tell a story about the buyer, not the product.** Use this arc, dropping slides that don't fit the moment:
   1. Title: the outcome, not the company name
   2. What changed: why this problem matters now (ICP triggers)
   3. The cost of staying put (ICP pains, in their words)
   4. What good looks like (desired outcome)
   5. How we get you there: up to three capabilities, each mapped to a pain
   6. Proof
   7. Why us over the alternatives (battle card, if any)
   8. The questions you're probably asking (top objections)
   9. Pricing and packaging (`exec pitch` and `follow-up` only)
   10. Next step
2. **First calls get a discovery slide** after slide 3: three questions that let the buyer talk. Mark it
   `(discovery)` after the slide number so the rep knows to stop presenting and ask.
3. **Each slide:** a headline that is a full-sentence claim, at most three bullets, one visual idea, and
   speaker notes of at most 60 words.
4. **Keep it to 12 slides or fewer.** One idea per slide.
5. **Evidence rule:** proof, numbers and logos come from the inputs or the user; otherwise `[NEEDS]`.
6. Product's voice. List every `[NEEDS]` under Gaps.

## Output

`.atomic/artifacts/sales-deck.md`

```markdown
# Sales deck: <product> — <moment>
_For: <ICP segment> · <N> slides_

### Slide 1: <headline as a full-sentence claim>
- <bullet>
- **Visual:** <idea>
- **Notes:** <at most 60 words>

### Slide 2: …

### Slide 4 (discovery): <headline>
- **Ask:** <three questions>
- **Notes:** <at most 60 words>

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] 12 slides or fewer, each headline a full-sentence claim
- [ ] Every slide has a visual idea and speaker notes
- [ ] Pains and outcomes come from the ICP
- [ ] First-call decks have one slide marked `(discovery)`
- [ ] Deck ends with exactly one next step
