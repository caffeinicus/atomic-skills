---
name: mkt-write-ad-copy
description: "When the user wants ad text for social or LinkedIn ads: 'write Meta ads', 'LinkedIn ad copy', 'TikTok ad text', 'new angles, our ads are tired'. Writes 3-5 angles with variants inside each platform's text limits, each with a test hypothesis. Not for Google search ads (see mkt-write-google-rsa), images (see mkt-draft-ad-visual-brief) or organic posts (see mkt-write-social-posts)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), ad-campaign-plan (optional), ad-performance (optional)"
  outputs: "ad-copy"
---

# Write ad copy

**Job:** Write testable ad copy for one social or LinkedIn ad platform.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`, for pains, triggers and objections in the buyer's words. If missing,
  tell the caller to run `mkt-define-icp`.
- `ad-campaign-plan` (optional): write one set per ad group or ad set, matched to its message.
- `ad-performance` (optional): avoid angles that failed; build on winners; replace fatigued ones.
- **Platform:** from the request (Meta, LinkedIn, TikTok). Default Meta. One platform per run.

## Procedure

1. **Choose 3-5 angles,** each a different reason to care: a pain, a desired outcome, an objection
   answered, a trigger moment, or a comparison with the current way. Not the same message reworded.
2. **Write a hypothesis per angle:** "If we lead with <angle>, <audience> will <action> more than with
   <comparison>, measured by <metric>."
3. **Write two variants per angle** using the fields and limits in
   [references/ad-specs.md](references/ad-specs.md). The first line or headline must work alone: most
   people never expand the text.
4. **Speak to one person** in their words. Be specific: numbers, time saved, the exact moment of pain.
   One call to action per ad, matched to the landing page.
5. **Evidence rule:** claims, numbers and testimonials come from the inputs or the user; otherwise
   `[NEEDS: …]`. No claims the platform's ad policies forbid (guaranteed results, personal attributes
   like "Are you struggling with…?").
6. **Count characters** for every field and show the count.

## Output

`.atomic/artifacts/ad-copy.md`

```markdown
# Ad copy: <platform>
_For: <campaign / ad set, or ICP segment>_

### Angle 1: <angle>
- **Hypothesis:** If we lead with … measured by …
#### Variant A
| Field | Text | Chars |
|-------|------|-------|
| Primary text | | |
| Headline | | |
| Description | | |
| CTA button | | |
#### Variant B
…

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] 3-5 angles that differ in reason, each with a hypothesis naming a metric
- [ ] Two variants per angle, every field within its limit with the count shown
- [ ] One call to action per ad
- [ ] No invented claims; no policy-risky wording
