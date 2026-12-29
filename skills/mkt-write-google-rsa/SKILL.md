---
name: mkt-write-google-rsa
description: "When the user wants a Google search ad: 'responsive search ad', 'Google Ads headlines', 'RSA for this keyword', 'search ad copy'. Writes 15 headlines (max 30 characters), 4 descriptions (max 90), display paths and pins for one ad group, counting every character. Not for social ads (see mkt-write-ad-copy) or campaign structure (see mkt-plan-ad-campaign)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (optional), ad-campaign-plan (optional)"
  outputs: "google-rsa"
---

# Write Google RSA

**Job:** Write one responsive search ad for one ad group, to Google's exact limits.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp` (optional): `.atomic/artifacts/icp.md`, for the words buyers search with.
- `ad-campaign-plan` (optional): take the ad group's keywords, message and landing page from it.
- **Ad group:** its main keywords and landing page, from the request or the campaign plan. If neither has
  keywords, ask once.

## Procedure

1. **Read the keywords** and note the main phrase searchers type.
2. **Write 15 headlines, each at most 30 characters,** that make sense in any order, because Google mixes them:
   - 3-5 contain the main keyword or a close variant;
   - 3-4 state benefits or outcomes;
   - 2-3 give proof or specifics (price, free plan, a number from the product context);
   - 2-3 answer objections or reduce risk;
   - 1-2 calls to action.
   No two headlines say the same thing.
3. **Write 4 descriptions, each at most 90 characters,** each complete on its own: one benefit-led, one
   proof-led, one objection-led, one with a call to action.
4. **Display paths:** two path fields, each at most 15 characters (e.g. `/changelog/tool`).
5. **Pins:** pin only when needed (a keyword headline to position 1, or a required disclaimer). Pinning
   too much reduces Google's ability to optimise; say why each pin exists.
6. **Count every character** (spaces included) and show the count. Rewrite anything over the limit.
7. **Evidence rule:** prices and claims come from the product context or user; otherwise `[NEEDS]`.
   No superlatives you can't prove ("best", "#1").

## Output

`.atomic/artifacts/google-rsa.md`

```markdown
# Google RSA: <ad group>
- **Keywords:** <list> · **Landing page:** <URL or [NEEDS]>
- **Display URL:** <domain>/<path1>/<path2>

## Headlines (max 30)
| # | Headline | Chars | Type | Pin |
|---|----------|-------|------|-----|
| H1 | | | keyword | 1 or — |

## Descriptions (max 90)
| # | Description | Chars |
|---|-------------|-------|
| D1 | | |

## Pins
- <pin — why, or "none">

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Exactly 15 headlines, each at most 30 characters with the count shown
- [ ] Exactly 4 descriptions, each at most 90 characters
- [ ] At least three headlines contain the main keyword
- [ ] Two display paths of at most 15 characters; every pin has a reason
