---
name: mkt-summarize-win-loss
description: "When the user wants to learn from closed deals: 'why are we losing deals', 'win-loss analysis', 'what do our wins have in common', from call notes, CRM exports or surveys. Summarizes themes with counts and buyer quotes, and routes each finding to the skill that should act on it. Not for writing the answers (see mkt-write-objection-responses)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (optional)"
  outputs: "win-loss"
---

# Summarize win-loss

**Job:** Turn closed-deal records into win and loss themes, each with evidence and a next action.

## Inputs

- **Deal records:** notes, call transcripts, CRM exports or survey answers, pasted or as file paths the
  user gives. If none are given, ask once and stop if there are still none. Never invent deals or quotes.
- `product` (optional): `.atomic/context/product.md`, to tell product gaps from sales-process gaps.

## Procedure

1. **Log every deal** in one row: outcome (won, lost, no decision), segment, size, competitor, stage it
   ended, and the main reason in the buyer's words where you have them.
2. **Separate stated from likely reasons.** "Price" often stands in for "didn't see the value"; note the
   likely reason only when the records support it, and say what supports it.
3. **Group reasons into themes.** For each theme: count, outcome (win or loss), and one or two quotes.
4. **Find patterns:** where we win (segment, size, use case), where we lose, win rate by competitor
   when there are enough deals, and where deals stall.
5. **Route each finding** to the skill that should act:
   - a new or common objection → `mkt-write-objection-responses`
   - losses to one competitor → `mkt-write-battle-card`
   - wins or losses clustered in a segment → `mkt-define-icp`
   - missing features or bugs → the product team (name the gap, don't design the fix)
6. **State confidence:** number of deals, whose words they are (buyer or rep), and what's missing. Under
   five deals, label every pattern as a hunch.

## Output

`.atomic/artifacts/win-loss.md`

```markdown
# Win-loss summary
- **Deals:** <N> (<won> won · <lost> lost · <no decision> no decision) · <date range>
- **Confidence:** high | medium | low — <why>

## Deals
| Deal | Outcome | Segment | Size | Competitor | Ended at | Main reason |
|------|---------|---------|------|------------|----------|-------------|

## Themes
### <theme> — <count> deals, <win|loss>
- Stated vs likely: <note>
- "<quote>" — <deal>

## Patterns
- **We win when:** …
- **We lose when:** …
- **Deals stall at:** …

## Actions
| Finding | Next skill or owner |
|---------|---------------------|
```

## Done when

- [ ] Every deal record appears in the Deals table
- [ ] Every theme has a count and at least one supporting quote or note
- [ ] Every action names the next skill or owner
- [ ] Confidence is stated; under five deals, patterns are labelled hunches
