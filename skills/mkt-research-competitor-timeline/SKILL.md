---
name: mkt-research-competitor-timeline
description: "When the user wants to know how a competitor grew and when: 'how did X grow', 'what has X done over the years', 'timeline of X's moves', 'what changed when their traffic jumped'. Builds a dated, sourced log of launches, pricing, funding, hires and channels, set against traffic if supplied. One competitor per run. Not for a one-page sales card (see mkt-write-battle-card)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: ""
  outputs: "competitor-timeline"
  live: "competitor website"
---

# Research competitor timeline

**Job:** Log a competitor's moves over time, each dated and sourced, and mark where growth changed.

## Inputs

- **Competitor:** named by the user. If none, ask once. One competitor per run.
- **Sources:** notes and files the user gives, plus public sources if you can browse: web archive
  snapshots of their home and pricing pages, changelog, blog, press, funding announcements, app or
  directory listings. If you can't browse, work only from what the user gave.
- **Traffic data (optional):** a monthly export from an SEO or traffic tool. Never estimate traffic.

## Procedure

1. **Collect moves:** product launches, pricing or packaging changes, positioning or homepage headline
   changes, funding, key hires, new channels (a podcast, a partner program, a community), acquisitions.
2. **Label every entry** with its date (as precise as the source allows), its source, and its evidence
   type: `observed` (seen directly, e.g. an archived page), `reported` (third party, e.g. press), or
   `inferred` (your reasoning; say from what). No source, no entry.
3. **Sort by date,** oldest first.
4. **If traffic data is given,** mark the months where the trend clearly changed and list the moves in
   the one to three months before each. Call these "moves before the change", never causes: timing is
   not proof.
5. **Summarize the arc** in three to five lines: phases of their growth and what defined each.
6. **List gaps:** periods with no sources, and what would fill them, as `[NEEDS: …]`.

## Output

`.atomic/artifacts/competitor-timeline.md`

```markdown
# Competitor timeline: <competitor>
- **Period:** <first date> to <last date> · **Entries:** <N> · **Traffic data:** <source or none>

## Arc
- <phase: dates — what defined it>

## Timeline
| Date | Move | Type | Evidence | Source |
|------|------|------|----------|--------|
| | | launch / pricing / positioning / funding / hire / channel | observed / reported / inferred | |

## Moves before traffic changes
- **<month>: <up or down by how much>** — preceded by: <moves>. Timing only, not proof of cause.

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Every entry has a date, a source and an evidence type
- [ ] Entries are sorted oldest first
- [ ] Traffic changes, if any, are described as timing, not cause
- [ ] No traffic or revenue figure appears that the user didn't supply
