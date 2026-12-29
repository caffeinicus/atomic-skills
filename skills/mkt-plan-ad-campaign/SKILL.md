---
name: mkt-plan-ad-campaign
description: "When the user wants to set up or restructure campaigns in one ad platform: 'set up our Google Ads campaign', 'Meta ad set structure', 'which keywords and audiences', 'how should I organise my campaigns'. Plans campaigns, ad groups, targeting, conversion event, budgets and naming. Not for choosing channels (see mkt-plan-ad-channels) or writing ads (see mkt-write-ad-copy)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (required), ad-channel-plan (optional)"
  outputs: "ad-campaign-plan"
---

# Plan ad campaign

**Job:** Plan the campaign structure for one ad platform, ready to build.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `ad-channel-plan` (optional): `.atomic/artifacts/ad-channel-plan.md`, for budget, goal and thresholds.
- **Platform:** from the request or the channel plan. If neither names one, ask once. One platform per run.
- **Landing pages:** URLs the user gives; otherwise `[NEEDS: landing page]`.

## Procedure

1. **Set the conversion event** the platform optimises for: the action closest to revenue that happens
   often enough to learn from (at least a few dozen a month). Say how it should be tracked.
2. **Keep the structure simple.** Few campaigns with enough budget each beats many starved ones.
   Split campaigns only by real differences: goal, budget, or audience temperature (cold vs retargeting).
3. **Targeting by platform:**
   - **Search:** ad groups by theme of intent, each with keywords in the buyer's words from the ICP,
     match types, and a shared negative keyword list (jobs, free, tutorials, unrelated meanings).
   - **Social:** broad or interest audiences for cold traffic, a separate retargeting audience (site
     visitors, video viewers), and exclusions (existing customers).
   - **LinkedIn:** job titles or functions, seniority, company size and industry; keep audiences large
     enough to deliver.
4. **One message per ad group or ad set,** matched to one landing page so the ad's promise is the page's headline.
5. **Budget and bidding:** daily budget per campaign from the channel plan or the user; start with the
   platform's automated bidding toward the conversion event unless the user says otherwise.
6. **Naming convention** so reports read cleanly: `<platform>_<goal>_<audience>_<theme>`.
7. **Launch checklist:** tracking verified with a test conversion, exclusions set, ad schedule, location
   and language, budget caps.

## Output

`.atomic/artifacts/ad-campaign-plan.md`

```markdown
# Ad campaign plan: <platform>
- **Goal:** <goal> · **Conversion event:** <event — how tracked> · **Daily budget:** <amount or [NEEDS]>

## Campaigns
### <campaign name>
- **Purpose:** cold | retargeting | brand · **Budget:** <daily> · **Bidding:** <strategy>
| Ad group / ad set | Targeting | Message | Landing page |
|-------------------|-----------|---------|--------------|

## Negative keywords / exclusions
- <item>

## Naming
`<platform>_<goal>_<audience>_<theme>`

## Launch checklist
- [ ] Test conversion recorded
```

## Done when

- [ ] One platform; one named conversion event with how it's tracked
- [ ] Every ad group or ad set has targeting, one message and a landing page or `[NEEDS]`
- [ ] Negative keywords (search) or exclusions (social) listed
- [ ] Naming convention and launch checklist present
