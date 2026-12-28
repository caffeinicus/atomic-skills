---
name: mkt-write-headlines
description: "When the user wants headline, hero, tagline, or H1 options for a page, ad, or email subject. Produces ranked options only. Not for full page copy or reviewing existing copy."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "icp (required), product (optional)"
  outputs: "headlines"
---

# Write headlines

**Job:** Produce 10 ranked headline options for one placement.

## Inputs

- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `product`: `.atomic/context/product.md` (optional, for voice and claims).
- Placement (homepage hero, ad, subject line…): from the request; ask if unclear.

## Procedure

1. Pull the top pain, top desired outcome and voice.
2. Write 10 options across angles: outcome, pain, specificity/number, contrast with alternative, identity.
3. Each headline fits the placement's length limit and makes no claim the product context doesn't support.
4. Rank them; give a one-line rationale for the top 3.

## Output

`.atomic/artifacts/headlines.md`

```markdown
# Headlines — <placement>
| # | Headline | Angle | Chars |
|---|----------|-------|-------|
## Top 3 rationale
```

## Done when

- [ ] 10 options, ≥4 distinct angles
- [ ] All within length limit
- [ ] Ranked with rationale for top 3
