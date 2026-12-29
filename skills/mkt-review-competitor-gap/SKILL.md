---
name: mkt-review-competitor-gap
description: "When the user wants to compare their position with a competitor's: 'where are we weaker than X', 'what is X missing that we have', 'competitive gap analysis', 'where can we beat X'. Compares the competitor research with our product and marketing, sorting each finding into four boxes with evidence. Needs competitor research; see mkt-research-competitor-timeline and its siblings."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (optional), competitor-timeline (optional), competitor-funnel (optional), competitor-signals (optional), competitor-reviews (optional), competitor-content (optional)"
  outputs: "competitor-gap"
---

# Review competitor gap

**Job:** Compare one competitor's strengths and weaknesses with ours, finding by finding, with evidence.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- **Competitor research:** any of `competitor-timeline`, `competitor-funnel`, `competitor-signals`,
  `competitor-reviews`, `competitor-content` in `.atomic/artifacts/`. At least one is required. If none
  exist, tell the caller which research skills to run and stop. Use only artifacts about the same competitor.
- `icp` (optional): to weigh findings by what the buyer cares about.
- **Our side:** anything the user says about our own funnel, content or results. Unknowns about us are
  `[NEEDS]`, not assumed.

## Procedure

1. **Pull findings** from each research artifact, keeping its evidence label and source.
2. **Compare each with us,** and sort it into one box:
   - **Their weakness, our strength:** attack here.
   - **Their strength, our gap:** decide whether to close it or avoid competing on it.
   - **Both strong:** table stakes; don't lead with it.
   - **Both weak:** an open opportunity for whoever moves first.
3. **Weigh by the buyer.** Rank findings in each box by how much the ICP cares (high, medium, low).
4. **Keep evidence attached:** every finding cites the artifact and its evidence label. Inferences stay
   labelled inferred.
5. **List what we don't know** about ourselves or them that would change a call.

## Output

`.atomic/artifacts/competitor-gap.md`

```markdown
# Competitor gap: <product> vs <competitor>
_Research used: <artifacts>_

## Their weakness, our strength
| Finding | Buyer cares | Evidence |
|---------|-------------|----------|

## Their strength, our gap
| Finding | Buyer cares | Evidence | Close or avoid? |
|---------|-------------|----------|-----------------|

## Both strong
- …
## Both weak
- …

## Unknowns
- [NEEDS: …]
```

## Done when

- [ ] Every finding sits in one of the four boxes and cites its artifact and evidence label
- [ ] Findings are weighed by how much the buyer cares
- [ ] Unknowns about our side are `[NEEDS]`, not assumed
