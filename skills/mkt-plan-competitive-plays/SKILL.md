---
name: mkt-plan-competitive-plays
description: "When the user wants to act on competitor research: 'what should we do about X', 'how do we take share from X', 'competitive plan', 'what can we copy from X'. Plans up to seven ranked plays to copy, counter or avoid, each with evidence, effort and the skill that carries it out. Needs a gap review; to make one see mkt-review-competitor-gap."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "competitor-gap (required), icp (optional)"
  outputs: "competitive-plays"
---

# Plan competitive plays

**Job:** Turn a competitor gap review into a short, ranked list of moves and who carries each out.

## Inputs

- `competitor-gap`: `.atomic/artifacts/competitor-gap.md`. If missing, tell the caller to run
  `mkt-review-competitor-gap` first.
- `icp` (optional): to judge which plays the buyer will notice.
- **Constraints:** from the user: team size, budget, time horizon. Default: a small team over one quarter.

## Procedure

1. **Draft plays from the gap boxes:**
   - their weakness, our strength → **counter:** make the difference obvious where buyers compare;
   - their strength, our gap, worth closing → **copy:** adapt what works, in our own way;
   - their strength, our gap, not worth closing → **avoid:** don't compete there; say what to do instead;
   - both weak → **lead:** move first.
2. **Give each play** its evidence (the gap finding), expected impact (high, medium, low, and why), effort
   (days or weeks), and the first concrete step.
3. **Route each play** to the skill that carries it out, for example `mkt-write-battle-card`,
   `mkt-write-objection-responses`, `mkt-plan-content-pillars`, `mkt-plan-ad-campaign`,
   `mkt-write-google-rsa`, `mkt-write-cold-email`; or to the product team for product gaps.
4. **Rank by impact over effort** and keep at most seven. A short list gets done.
5. **Keep it honest:** copy ideas, not words or designs; no misleading comparisons; claims about the
   competitor must trace to sourced evidence.

## Output

`.atomic/artifacts/competitive-plays.md`

```markdown
# Competitive plays: <product> vs <competitor>
_Horizon: <time> · Team: <size>_

| # | Play | Type | Impact | Effort | Run with | First step |
|---|------|------|--------|--------|----------|------------|
| 1 | | counter / copy / avoid / lead | | | <skill or owner> | |

## Evidence
- **Play 1:** <gap finding and its source>

## Not doing
- <play considered and dropped — why>
```

## Done when

- [ ] At most seven plays, ranked, each typed counter, copy, avoid or lead
- [ ] Every play cites a gap finding as evidence
- [ ] Every play names the skill or owner that carries it out and a first step
