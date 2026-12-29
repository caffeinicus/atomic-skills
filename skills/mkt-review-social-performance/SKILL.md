---
name: mkt-review-social-performance
description: "When the user wants to know what's working on social: 'which posts did best', 'review my social analytics', 'what should I post more of', from an export or pasted numbers. Reviews results by pillar, format and hook, and says what to keep, stop and test next. Not for paid ads results or for planning themes (see mkt-plan-content-pillars)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "content-pillars (optional), social-calendar (optional)"
  outputs: "social-performance"
---

# Review social performance

**Job:** Find what is working in published posts and turn it into keep, stop and test decisions.

## Inputs

- **Results:** an analytics export (CSV), a screenshot transcription or pasted numbers, from the user.
  If none, ask once and stop if there are still none. Never invent results.
- `content-pillars` (optional): to group posts by pillar.
- `social-calendar` (optional): to compare what was planned with what was posted.

## Procedure

1. **Load every post** with its date, platform, format, topic and metrics. Tag each with a pillar when
   content-pillars exists; otherwise group by topic.
2. **Pick the measure that matches the goal.** Reach for awareness, engagement rate for resonance,
   clicks or follows for growth. Say which you used. Compare posts on rates, not raw totals, when reach varies.
3. **Rank** posts and find the top and bottom fifth. Look for what the top share: pillar, format,
   hook style, length, posting day.
4. **Compare groups:** average per pillar and per format, with the number of posts in each.
5. **Decide:** keep (working), stop (consistently weak), and up to three tests for next period, each
   with what changes, what's held the same, and the measure that decides it.
6. **Be honest about sample size.** Any group under five posts is a hunch, not a finding. Name outside
   factors (a viral repost, a holiday) that may explain an outlier.
7. **Route:** pillar shares or platform changes → `mkt-plan-content-pillars`; timing or mix →
   `mkt-plan-social-calendar`.

## Output

`.atomic/artifacts/social-performance.md`

```markdown
# Social performance: <date range>
- **Posts:** <N> · **Platforms:** <list> · **Measure:** <metric and why>

## Top posts
| Post | Platform | Pillar | Format | <measure> | Why it worked |
|------|----------|--------|--------|-----------|---------------|

## By pillar and format
| Group | Posts | Avg <measure> | Read |
|-------|-------|---------------|------|

## Decisions
- **Keep:** …
- **Stop:** …
- **Test next:** 1. <change> · held same: <…> · decided by: <metric>

## Caveats
- <sample size, outliers>

## Next
- <skill to run and why>
```

## Done when

- [ ] Every post from the results is counted
- [ ] The measure used is named and rates are used where reach differs
- [ ] Groups under five posts are labelled hunches
- [ ] At most three tests, each with the metric that decides it
