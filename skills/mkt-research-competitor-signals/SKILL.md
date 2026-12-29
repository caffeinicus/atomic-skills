---
name: mkt-research-competitor-signals
description: "When the user wants to know what a competitor is planning or investing in: 'what is X hiring for', 'read their job posts', 'what are X's founders saying', 'where is X heading'. Reads job posts and the team's public posts for themes, labels each conclusion as an inference with its evidence. One competitor per run. Not for customer reviews (see mkt-summarize-competitor-reviews)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: ""
  outputs: "competitor-signals"
  live: "competitor website"
---

# Research competitor signals

**Job:** Infer where a competitor is investing from what it hires for and what its team says publicly.

## Inputs

- **Competitor:** named by the user. If none, ask once.
- **Sources:** job posts, careers pages, and public posts, talks or interviews by their team, given by the
  user or found if you can browse. Public, professional content only: no private profiles, no personal
  details beyond name and role.

## Procedure

1. **Log each source:** date, type (job post, post, talk, interview), who (role), and the key lines.
2. **Read job posts for direction:** new roles or teams (a first sales hire, a partnerships lead), skills
   and tools named, markets or languages mentioned, seniority. Several posts pointing the same way is a
   signal; one is a hint.
3. **Read team posts for priorities:** what they celebrate, complain about, or keep repeating.
4. **Write themes,** each with: the conclusion, labelled `inferred`; the evidence (which sources); and
   confidence (high with three or more pointing the same way, medium with two, low with one).
5. **Say what it could mean for us:** one line per theme, without overstating.

## Output

`.atomic/artifacts/competitor-signals.md`

```markdown
# Competitor signals: <competitor>
_Sources: <N> · Period: <dates>_

## Sources
| Date | Type | Who | Key lines | Link |
|------|------|-----|-----------|------|

## Themes
### <theme>
- **Inferred:** <conclusion>
- **Evidence:** <sources>
- **Confidence:** high | medium | low
- **For us:** <one line>
```

## Done when

- [ ] Every source is logged with a date and link or file
- [ ] Every theme is labelled inferred, cites its sources and has a confidence level
- [ ] No private or personal details beyond name and role
