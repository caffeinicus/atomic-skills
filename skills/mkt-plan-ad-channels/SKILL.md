---
name: mkt-plan-ad-channels
description: "When the user wants to decide whether and where to run paid ads: 'should we run ads', 'Google or Meta or LinkedIn', 'how should I split my ad budget', 'what CPA can we afford'. Plans channels, budget split, break-even CPA and a first test. Not for campaign setup inside one channel (see mkt-plan-ad-campaign) or ad copy (see mkt-write-ad-copy)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required)"
  outputs: "ad-channel-plan"
---

# Plan ad channels

**Job:** Decide whether paid ads make sense, on which channels, with what budget and target cost.

## Inputs

- `product`: `.atomic/context/product.md`, for price and model. If missing, tell the caller to run
  `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`, for where buyers are and how they search. If missing, tell the caller
  to run `mkt-define-icp`.
- **Money and goal:** from the user: monthly budget, goal (signups, demos, sales), and if known: customer
  lifetime value, gross margin, trial-to-paid rate. Ask once for what's missing. Never invent them;
  mark them `[NEEDS: …]` and show the maths with placeholders.

## Procedure

1. **Work out what a customer is worth** and the break-even cost per acquisition:
   lifetime value × gross margin. Then the target cost per signup or lead, using the conversion rate
   to paid. Show every step; label each number as given, from product context, or assumed.
2. **Say whether to run ads now.** Ads amplify something that already converts. If the budget can't buy
   enough clicks to learn anything in a month, or there's no working landing page or conversion
   tracking, say "not yet" and what to fix first.
3. **Match channels to intent:**
   - search (Google, Bing): people already looking for the solution;
   - social (Meta, TikTok): people who have the problem but aren't searching;
   - LinkedIn: when the buyer is defined by job title or company and the deal is worth a higher click cost.
   Pick at most two to start, and name one to skip and why.
4. **Split the budget.** Most of it on the channel closest to purchase intent, a smaller share to test the
   second. Keep about 20% in reserve for what works.
5. **Design the first test:** length (usually 2-4 weeks), the one metric that decides it, and the kill
   and scale thresholds tied to the break-even numbers.
6. **List prerequisites:** conversion tracking, landing page, offer.

## Output

`.atomic/artifacts/ad-channel-plan.md`

```markdown
# Ad channel plan: <product>
- **Verdict:** run now | not yet — <why>
- **Monthly budget:** <amount or [NEEDS]> · **Goal:** <goal>

## Unit economics
| Number | Value | Source |
|--------|-------|--------|
| Lifetime value | | given / product / assumed / [NEEDS] |
| Break-even CPA | | calculated |
| Target cost per <signup or lead> | | calculated |

## Channels
| Channel | Why | Share of budget |
|---------|-----|-----------------|
**Skip:** <channel — why>

## First test
- **Length:** <weeks> · **Decides it:** <metric>
- **Kill if:** <threshold> · **Scale if:** <threshold>

## Before spending
- [ ] <prerequisite>
```

## Done when

- [ ] Break-even CPA is calculated or shown as a formula with `[NEEDS]` values; no invented figures
- [ ] Verdict is run now or not yet, with a reason
- [ ] At most two channels, shares add to 100% including reserve, one channel skipped
- [ ] First test has a length, one deciding metric, and kill and scale thresholds
