---
name: mkt-review-ad-performance
description: "When the user wants to judge running paid ads: 'which ads should I kill', 'why did our CPA go up', 'is this campaign working', 'scale or stop'. Reviews exported results through the funnel and decides kill, keep or scale per campaign or ad, labelling missing data MISSING instead of estimating. Not for organic social results (see mkt-review-social-performance)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "ad-channel-plan (optional), ad-campaign-plan (optional)"
  outputs: "ad-performance"
---

# Review ad performance

**Job:** Decide kill, keep or scale for each campaign or ad from its real results.

## Inputs

- **Results:** a platform export (CSV) or pasted numbers from the user, with a date range. If none, ask
  once and stop if there are still none. Never invent or estimate a metric that isn't in the data.
- `ad-channel-plan` (optional): its break-even CPA and kill and scale thresholds are the bar.
- `ad-campaign-plan` (optional): the intended structure and conversion event.
- **Target:** if no plan, ask once for the target cost per conversion; otherwise judge relative to the
  account average and say so.

## Procedure

1. **Load every row** and compute, where the data allows: CTR (clicks ÷ impressions), CPC, conversion
   rate (conversions ÷ clicks), cost per conversion, and CPM. Any metric the data can't support is
   `MISSING`, with what's needed to get it.
2. **Check there's enough data.** A row with fewer than ~20 conversions or under a week of spend is
   "too early"; don't kill or scale it on noise. Exception: spend above about 3× the target cost per
   conversion with few or no conversions is enough evidence to kill.
3. **Diagnose cost per conversion through the funnel.** A rise comes from one of: more expensive reach
   (CPM up: audience, competition, season), weaker ads (CTR down: fatigue or a weak angle), or a weaker
   page or offer (conversion rate down). Name which moved and by how much.
4. **Decide per row:**
   - **Scale:** cost per conversion well under target with enough data; raise budget gradually.
   - **Keep:** around target, or too early to tell.
   - **Kill:** well over target with enough data and no improving trend.
   - **Fix:** a specific stage is broken (e.g. good CTR but conversion rate collapsed → landing page).
5. **Separate facts, hypotheses and missing data.** Facts are numbers in the export. Hypotheses are
   explanations to test. Missing is what you'd need to be sure.
6. **Route:** fatigued or weak ads → `mkt-write-ad-copy` or `mkt-write-google-rsa`; structure problems →
   `mkt-plan-ad-campaign`; budget or channel questions → `mkt-plan-ad-channels`.

## Output

`.atomic/artifacts/ad-performance.md`

```markdown
# Ad performance: <date range>
- **Spend:** <total> · **Conversions:** <total> · **Cost per conversion:** <value>
- **Target:** <value and source, or "account average">

## By campaign / ad
| Name | Spend | CTR | Conv. rate | Cost per conv. | Decision | Why |
|------|-------|-----|------------|----------------|----------|-----|

## What changed
- <stage that moved, by how much>

## Facts
- …
## Hypotheses
- …
## MISSING
- <metric — what's needed to get it>

## Next
- <skill to run and why>
```

## Done when

- [ ] Every row from the results has a decision: scale, keep, kill, fix or too early
- [ ] No metric appears that the data can't support; gaps are labelled MISSING
- [ ] Facts, hypotheses and missing data are in separate sections
- [ ] Every kill or scale cites the target it was judged against
