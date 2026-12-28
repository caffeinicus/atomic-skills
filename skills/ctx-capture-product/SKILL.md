---
name: ctx-capture-product
description: "When the user wants to set up or update shared product context: what the product is, who it's for, pricing, positioning, voice. Run first so other skills stop re-asking. Not for ICP detail (see mkt-define-icp)."
metadata:
  version: 0.1.0
  domain: ctx
  inputs: ""
  outputs: "product"
---

# Capture product context

**Job:** Produce `.atomic/context/product.md`, the shared facts every other skill reads.

## Inputs

None required. If `.atomic/context/product.md` already exists, read it and only ask about gaps or changes.
Prefer facts you can read (README, website copy, package.json, pricing page) over asking.

## Procedure

1. Gather what you can from the repo or URLs the user gives.
2. Ask the user only for what's still missing, in one batch.
3. Write the file using the template. Mark anything unconfirmed as `TBD`.

## Output

`.atomic/context/product.md`

```markdown
# Product context
- **Name:**
- **One-line description:**
- **Category:**
- **Primary audience:**
- **Core problem solved:**
- **Key features (top 3):**
- **Pricing model:**
- **Main alternatives:**
- **Voice & tone:**
- **Tech stack (if software):**
_Updated: YYYY-MM-DD_
```

## Done when

- [ ] File exists at the path above
- [ ] No field is blank (use `TBD`)
- [ ] Updated date is set
