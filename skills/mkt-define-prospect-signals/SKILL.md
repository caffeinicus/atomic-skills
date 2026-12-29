---
name: mkt-define-prospect-signals
description: "When the user wants to decide who to reach out to first: 'who should we target for outbound', 'buying signals', 'which prospects to prioritise', 'how do I build a lead list'. Defines observable signals, where to find them, qualifiers, disqualifiers and priority tiers. Not for researching one account (see mkt-research-prospect-account) or writing emails (see mkt-write-cold-email)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "icp (required), product (required)"
  outputs: "prospect-signals"
---

# Define prospect signals

**Job:** Define which prospects to contact first and the public signals that show they need it now.

## Inputs

- `icp`: `.atomic/artifacts/icp.md`, for segment, pains and triggers. If missing, tell the caller to run
  `mkt-define-icp`.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- **Data on hand:** from the user: tools or data sources they have (CRM, product signups, a licensed
  contact database). Ask once if unknown.

## Procedure

1. **Turn ICP triggers into observable signals.** A signal is something you can see from outside, with a
   date: a job post, a funding round, a launch, a tech change, a public complaint, a usage event in your
   own product. "Struggles with release notes" is a pain; "changelog page not updated in 90 days" is a signal.
2. **For each signal** say where to find it, how fresh it must be, and how strong it is: `strong`
   (shows the problem now), `medium` (makes it likely), `weak` (fit only).
3. **Qualifiers:** the firmographic must-haves (size, type, region, stack) from the ICP.
4. **Disqualifiers:** who to never contact: existing customers, open deals, competitors, segments in the
   ICP's "Not now", anyone who opted out.
5. **Tiers:** Tier 1 = qualified plus a strong signal (personal email); Tier 2 = qualified plus medium
   (light personalization); Tier 3 = qualified only (nurture, not cold email).
6. **Who to contact** at a qualified account: the role who feels the pain and the role who buys.
7. **Sourcing rules:** use your own data, public pages and licensed databases within their terms. Don't
   scrape sites that forbid it, and verify every email address before it enters a sequence.

## Output

`.atomic/artifacts/prospect-signals.md`

```markdown
# Prospect signals: <product>
- **Segment:** <from ICP> · **Contact:** <pain role> / <buying role>

## Signals
| Signal | Where to see it | Fresh within | Strength |
|--------|-----------------|--------------|----------|

## Qualifiers
- …
## Disqualifiers
- …

## Tiers
| Tier | Rule | Treatment |
|------|------|-----------|
| 1 | qualified + strong signal | personal email |
| 2 | qualified + medium signal | light personalization |
| 3 | qualified only | nurture, not cold email |

## Sourcing rules
- …
```

## Done when

- [ ] Every signal is observable from outside, with a source and freshness window
- [ ] Each signal is rated strong, medium or weak
- [ ] Disqualifiers include customers, open deals and opt-outs
- [ ] Three tiers, each with a treatment
