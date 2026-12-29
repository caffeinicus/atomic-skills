---
name: mkt-plan-content-pillars
description: "When the user wants to decide what to post about on social: 'what should we post about', 'content themes', 'content pillars', 'which platforms should we be on'. Plans 3-5 recurring pillars tied to the buyer's pains, plus platforms, accounts and mix. Not for dated schedules (see mkt-plan-social-calendar) or writing posts (see mkt-write-social-posts)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), social-performance (optional)"
  outputs: "content-pillars"
---

# Plan content pillars

**Job:** Decide the few recurring topics, platforms and accounts a brand posts from.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `social-performance` (optional): `.atomic/artifacts/social-performance.md`. What already worked outranks
  what should work.
- **Constraints:** from the request: who posts, hours per week, platforms already in use. Ask once if unknown.

## Procedure

1. **Pick platforms** where the ICP already spends time ("Where they hang out"), at most three. Say why
   each, and name one platform to skip and why. Fewer platforms done well beats everywhere done badly.
2. **Pick the account.** Founder or person-led accounts usually outperform brand accounts for small
   companies; say which account posts which pillar.
3. **Define 3-5 pillars.** Each pillar is a topic the brand can talk about for a year, that the ICP cares
   about and the brand has standing on. For each:
   - the buyer pain or trigger it serves (from the ICP, in their words);
   - why we can credibly talk about it (product, experience, data);
   - three example post ideas;
   - the formats that fit (post, thread, carousel, short video, build in public).
4. **Set the mix.** A share per pillar adding to 100%, with at most one pillar about the product itself
   at 25% or less. People follow for what they learn, not for ads.
5. **Set a cadence** the stated hours can sustain for three months. Consistency beats volume.
6. **Say what not to post:** topics off-brand, risky or unrelated to the ICP.

## Output

`.atomic/artifacts/content-pillars.md`

```markdown
# Content pillars: <product>
- **Platforms:** <platform — why> · **Skip:** <platform — why>
- **Accounts:** <account — pillars it posts>
- **Cadence:** <posts per week per platform>

## Pillars
### Pillar 1: <name> — <share>%
- **Serves:** "<buyer pain or trigger>"
- **Standing:** <why we can talk about it>
- **Ideas:** 1. … 2. … 3. …
- **Formats:** <formats>

## Don't post
- <topic — why>
```

## Done when

- [ ] 3-5 pillars, each tied to an ICP pain or trigger in the buyer's words
- [ ] Shares add to 100%; the product pillar is at most 25%
- [ ] At most three platforms, each with a reason, and one skipped platform
- [ ] Cadence fits the stated time
