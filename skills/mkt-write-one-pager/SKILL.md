---
name: mkt-write-one-pager
description: "When the user wants a one-page leave-behind or sales sheet: 'one-pager', 'something my champion can forward to their boss', 'a PDF to send after the call'. Writes about 250 words for the person the champion forwards it to. Not for slides (see mkt-draft-sales-deck) or a priced deal document (see mkt-draft-proposal)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), objection-responses (optional)"
  outputs: "one-pager"
---

# Write one-pager

**Job:** Write a one-page summary a champion can forward to the person who signs off.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `objection-responses` (optional): to answer the top objection before it's raised.
- **Reader:** from the request (e.g. CFO, head of engineering). Default: the budget holder at an ICP company.

## Procedure

1. **Write for the reader, not the champion.** The reader didn't see the demo and gives this a minute.
2. **Headline:** the outcome the reader cares about, in plain words, under 12 words.
3. **Problem:** two or three lines in the buyer's words from the ICP, including what it costs today.
4. **How it works:** three short steps.
5. **Why it matters:** three benefits, each with proof from `product` or the user, or `[NEEDS]`.
6. **Proof:** one customer quote, metric or logo line. Never invent one; use `[NEEDS]`.
7. **Answer the top objection** in one line (from objection-responses or the ICP).
8. **One next step** with pricing if the product context has it.
9. **Fit one page:** about 250 words, 300 at most. Cut adjectives before facts. Product's voice.

## Output

`.atomic/artifacts/one-pager.md`

```markdown
# <Headline: the reader's outcome>
_For: <reader> · <product name>_

**The problem.** <2-3 lines>

**How it works.**
1. <step>
2. <step>
3. <step>

**Why it matters.**
- <benefit> — <proof or [NEEDS]>

> "<quote>" — <name, role, company> or [NEEDS: customer quote]

**But what about <top objection>?** <one line>

**Next step:** <one action> · <pricing>

---
Gaps: <[NEEDS] items, or "none">
```

## Done when

- [ ] At most 300 words above the Gaps line
- [ ] Problem uses the buyer's words from the ICP
- [ ] Exactly one next step
- [ ] No invented quote, metric or customer
