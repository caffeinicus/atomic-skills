---
name: mkt-summarize-competitor-reviews
description: "When the user wants to know what a competitor's customers love and hate: 'what do people complain about with X', 'summarize X's reviews', 'X's weaknesses from G2 or Reddit', 'why do people leave X'. Summarizes praise and complaint themes with counts and quotes. One competitor per run. Not for our own deals (see mkt-summarize-win-loss)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: ""
  outputs: "competitor-reviews"
  live: "review sites"
---

# Summarize competitor reviews

**Job:** Turn a competitor's customer reviews into counted praise and complaint themes.

## Inputs

- **Competitor:** named by the user. If none, ask once.
- **Reviews:** pasted, in files, or from public review sites, forums and app stores if you can browse.
  Each review needs its source and date. If there are none, ask once and stop if there are still none.
  Never write a quote that isn't in a review.

## Procedure

1. **Log every review:** source, date, rating if any, reviewer's role or company size if stated.
2. **Tag each review** with the praise and complaint themes it mentions; one review can hit several.
3. **Count themes** and keep each theme's best one or two quotes, verbatim.
4. **Weigh recency:** note themes that are mostly older than a year; they may be fixed.
5. **Find switching reasons:** what reviewers say made them leave or join, and from or to whom.
6. **Flag weak evidence:** fewer than ten reviews in total, or one source only, means low confidence.

## Output

`.atomic/artifacts/competitor-reviews.md`

```markdown
# Competitor reviews: <competitor>
- **Reviews:** <N> · **Sources:** <list> · **Period:** <dates> · **Confidence:** high | medium | low

## Complaints
| Theme | Count | Recent? | Quote |
|-------|-------|---------|-------|

## Praise
| Theme | Count | Recent? | Quote |
|-------|-------|---------|-------|

## Why people switch
- <from or to whom — reason (count)>

## Caveats
- …
```

## Done when

- [ ] Every theme has a count and at least one verbatim quote
- [ ] Both complaints and praise are summarized
- [ ] Confidence reflects the number and spread of reviews
- [ ] No quote appears that isn't in the reviews
