---
name: mkt-summarize-competitor-content
description: "When the user wants to understand a competitor's content marketing: 'what content does X publish', 'which of X's posts do well', 'X's blog and SEO strategy', 'what topics does X cover'. Summarizes topics, formats, cadence, lead magnets and what performs, from a list of their content. One competitor per run. Not for planning our own content (see mkt-plan-content-pillars)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: ""
  outputs: "competitor-content"
  live: "competitor website"
---

# Summarize competitor content

**Job:** Find the patterns in a competitor's published content and what performs for them.

## Inputs

- **Competitor:** named by the user. If none, ask once.
- **Content list:** titles, dates, formats and URLs from the user (a sitemap, an SEO tool export, a list of
  posts) or from their blog, newsletter, videos and social profiles if you can browse.
- **Performance data (optional):** shares, rankings, estimated traffic, views, from the user's tools.
  Never estimate performance yourself.

## Procedure

1. **Log every item:** date, title, format, topic, and performance if supplied.
2. **Group by topic** and by format; count each.
3. **Find the cadence:** items per month, and whether it's rising, steady or falling.
4. **Spot the engines:** recurring series, templates or programmatic pages, comparison and alternative
   pages, free tools, lead magnets.
5. **If performance data exists,** name the top topics and formats by that measure. Without it, say
   "no performance data" and don't rank by guesswork.
6. **Note what's missing:** topics their buyers care about that they don't cover.

## Output

`.atomic/artifacts/competitor-content.md`

```markdown
# Competitor content: <competitor>
- **Items:** <N> · **Period:** <dates> · **Cadence:** <per month, trend> · **Performance data:** <source or none>

## Topics
| Topic | Items | Top performer |
|-------|-------|---------------|

## Formats
| Format | Items | Notes |
|--------|-------|-------|

## Engines
- <series, templates, comparison pages, tools, lead magnets>

## What performs
- <only from supplied data, or "no performance data">

## Not covered
- <topic buyers care about that they skip>
```

## Done when

- [ ] Every item is counted in topics and formats
- [ ] Cadence and its trend are stated
- [ ] Performance claims come only from supplied data
- [ ] At least one uncovered topic is named, or it says none found
