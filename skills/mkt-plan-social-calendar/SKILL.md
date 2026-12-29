---
name: mkt-plan-social-calendar
description: "When the user wants a posting schedule: 'social calendar', 'plan my posts for the next two weeks', 'what do I post each day'. Plans dated slots by platform, pillar, format and topic from the content pillars. Plans only. Not for choosing themes (see mkt-plan-content-pillars) or writing the posts (see mkt-write-social-posts)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "content-pillars (required), product (optional)"
  outputs: "social-calendar"
---

# Plan social calendar

**Job:** Turn the content pillars into a dated posting schedule.

## Inputs

- `content-pillars`: `.atomic/artifacts/content-pillars.md`. If missing, tell the caller to run
  `mkt-plan-content-pillars`.
- `product` (optional): `.atomic/context/product.md`, for launches or dates worth posting around.
- **Period and dates:** from the request. Default: the next two weeks starting next Monday. Get today's
  date with `date +%Y-%m-%d`; never guess it.
- **Fixed moments:** launches, events or holidays the user mentions.

## Procedure

1. **Count the slots** from the pillars' cadence per platform over the period.
2. **Fill slots by share.** Each pillar gets roughly its share of slots; no pillar twice in a row on the
   same platform.
3. **Vary formats** across the week, using the formats each pillar allows.
4. **Give each slot** a specific topic (not "tips"), a first-line hook idea, and the source it draws on
   (a feature, a customer question, a commit, a past post), or `[NEEDS: source]`.
5. **Place fixed moments first,** then build the rest around them; leave one open slot a week for
   something timely.
6. **Pick posting times** only from the user's analytics if given; otherwise say "use your best time" rather
   than inventing one.

## Output

`.atomic/artifacts/social-calendar.md`

```markdown
# Social calendar: <start date> to <end date>
- **Platforms:** <list> · **Slots:** <N> · **Mix:** <pillar share actual vs planned>

| Date | Day | Platform | Pillar | Format | Topic | Hook idea | Source |
|------|-----|----------|--------|--------|-------|-----------|--------|

## Open slots
- <date — kept free for something timely>
```

## Done when

- [ ] Every slot has a real date (YYYY-MM-DD) inside the period
- [ ] Every slot names a pillar from content-pillars and a specific topic
- [ ] Pillar shares roughly match the plan
- [ ] Fixed moments the user named are scheduled
