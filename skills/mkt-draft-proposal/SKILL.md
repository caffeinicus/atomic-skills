---
name: mkt-draft-proposal
description: "When the user wants a proposal for one specific deal: 'write a proposal for Acme', 'scope and pricing doc for this client', 'send them a quote with the plan'. Drafts scope, outcomes, timeline, investment options and next steps from the deal facts the user gives. Never invents prices or terms. Not for a generic leave-behind (see mkt-write-one-pager)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (optional)"
  outputs: "proposal"
---

# Draft proposal

**Job:** Draft a proposal for one deal, built from what the buyer said and what the user will offer.

## Inputs

- **Deal facts:** from the user: client company, who decides, their problem in their words, scope, price,
  timeline and decision date. Ask once, in one batch, for anything missing. Whatever is still missing
  becomes `[NEEDS: …]`. Never invent a price, discount, date, term or stakeholder.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
  List prices there may be used, labelled as list price.
- `icp` (optional): `.atomic/artifacts/icp.md`, only to fill gaps in how this type of buyer talks.

## Procedure

1. **Summary first.** At most 120 words: their goal, what we'll do, the investment, and the decision
   needed by when. Decision makers may read only this.
2. **Their situation.** Mirror what they told us in their words, so they recognise their own problem.
3. **What we'll do.** Scope as a list, then an explicit **Not included** list.
4. **What changes.** Two to four outcomes and how each will be measured.
5. **Timeline.** Milestones with dates or week numbers, starting from signature.
6. **Investment.** One price, or up to three options with one recommended. Only prices the user gave or
   the product's list price; otherwise `[NEEDS: price]`.
7. **Why us.** Two or three points relevant to this client, not a general brag.
8. **Next steps.** Who does what by when, ending with how to accept.
9. **Terms.** Leave a placeholder and note that legal terms need the user's own review. Write no legal text.
10. Product's voice; the client's vocabulary. List every `[NEEDS]` under Gaps.

## Output

`.atomic/artifacts/proposal.md`

```markdown
# Proposal: <client> × <product>
_Prepared for: <decision maker or [NEEDS]> · <date> · Valid until: <date or [NEEDS]>_

## Summary
## Where you are today
## What we'll do
- <scope item>
**Not included:** <items>
## What changes
| Outcome | How we'll measure it |
|---------|----------------------|
## Timeline
| Milestone | When |
|-----------|------|
## Investment
## Why us
## Next steps
1. <who> <does what> by <when>
## Terms
_[Placeholder: add your standard terms; have them reviewed.]_

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Every price, date and name came from the user or product context, or is `[NEEDS]`
- [ ] Scope has an explicit Not included list
- [ ] Summary is at most 120 words and names the decision needed
- [ ] No legal terms were written
