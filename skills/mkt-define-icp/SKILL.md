---
name: mkt-define-icp
description: "When the user wants to define or sharpen their ideal customer profile, target persona, or who they sell to: firmographics, pains, triggers, objections. Not for writing copy (see mkt-write-headlines)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required)"
  outputs: "icp"
---

# Define ICP

**Job:** Produce one ideal customer profile artifact.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, stop and tell the caller to run `ctx-capture-product` first.

## Procedure

1. Read product context.
2. Ask the user (once) for evidence: best current customers, churned customers, sales call notes. Use what they give; label assumptions.
3. Pick **one** primary segment. List others under "Not now".
4. Fill the template. Pains and triggers must be phrased in the customer's words, not feature language.

## Output

`.atomic/artifacts/icp.md`

```markdown
# ICP
## Segment
- Who (role, company type/size):
- Buying context:
## Pains (customer's words)
1.
## Triggers (why now)
1.
## Desired outcome
## Objections
1.
## Where they hang out
## Not now (other segments)
## Evidence vs. assumption
```

## Done when

- [ ] Exactly one primary segment
- [ ] ≥3 pains, ≥2 triggers, ≥2 objections
- [ ] Assumptions are labelled
