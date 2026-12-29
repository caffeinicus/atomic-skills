---
name: mkt-research-competitor-funnel
description: "When the user wants to see how a competitor turns visitors into customers: 'walk through X's funnel', 'how does X convert signups', 'what's their onboarding like', 'teardown of X's pricing and signup'. Maps each stage from first touch to paid, with the offer, friction and hooks at each, from sourced observations. One competitor per run. Not for their history (see mkt-research-competitor-timeline)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: ""
  outputs: "competitor-funnel"
  live: "competitor website"
---

# Research competitor funnel

**Job:** Map a competitor's path from first touch to paying customer, stage by stage.

## Inputs

- **Competitor:** named by the user. If none, ask once. One competitor per run.
- **Observations:** the user's own notes, screenshots or emails from going through the funnel, plus
  public pages if you can browse (home, pricing, signup, docs, ads libraries). Signing up is something the
  user does with their own details and within the competitor's terms; don't pose as a buyer in sales
  conversations.

## Procedure

1. **Walk the stages** the evidence covers: how people arrive (ads, search, social, referrals),
   landing page, offer and call to action, signup, activation and onboarding, emails after signup,
   pricing and upgrade prompts, sales touch.
2. **For each stage record:** what the visitor sees, the promise made, the friction (fields, steps,
   card required), the hook that pulls them on, and the evidence with date.
3. **Label evidence** `observed`, `reported` or `inferred`. A stage with no evidence is listed as
   `[NEEDS: …]`, not guessed.
4. **Find the aha moment** they push new users toward, if the onboarding shows one.
5. **Note what's clever and what's weak:** the strongest stage and the leakiest, with reasons.
6. **List what to observe next** to fill gaps (e.g. "sign up and record days 1-7 of emails").

## Output

`.atomic/artifacts/competitor-funnel.md`

```markdown
# Competitor funnel: <competitor>
_Observed: <dates> · Sources: <list>_

## Stages
| Stage | What they see | Promise | Friction | Hook | Evidence |
|-------|---------------|---------|----------|------|----------|

## Aha moment
<what onboarding drives toward, or [NEEDS]>

## Strongest stage
- <stage — why>
## Leakiest stage
- <stage — why>

## Observe next
- [NEEDS: …]
```

## Done when

- [ ] Every stage row has evidence labelled observed, reported or inferred, or is `[NEEDS]`
- [ ] Strongest and leakiest stages are named with reasons
- [ ] No stage is described from guesswork
