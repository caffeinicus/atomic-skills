---
name: mkt-review-outbound-results
description: "When the user wants to know how their cold outreach is performing: 'how is my outbound campaign doing', 'review my cold email stats', 'why am I getting no replies', 'which variant is winning'. Reviews bounce, reply, positive reply and meeting rates by variant and segment, with pause rules and sample-size caveats. Not for ads (see mkt-review-ad-performance) or social (see mkt-review-social-performance)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "cold-email (optional), sending-setup (optional)"
  outputs: "outbound-review"
---

# Review outbound results

**Job:** Judge an outbound campaign by deliverability, replies and meetings, and decide what to change.

## Inputs

- **Results:** an export or pasted numbers from the sending tool, by variant, segment or step if available.
  If none, ask once and stop if there are still none. Never invent results.
- `cold-email` (optional): to tie variants to their copy.
- `sending-setup` (optional): its caps and pause rules.

## Procedure

1. **Load every row** and compute where possible: bounce rate (bounced ÷ sent), reply rate
   (replies ÷ delivered), positive reply rate (positive ÷ delivered), meeting rate (meetings ÷ delivered).
   Anything the data can't support is `MISSING`.
2. **Ignore open rates.** Privacy features and bot clicks make them unreliable; never base a decision on them.
3. **Check deliverability first.** Bounces over about 3% or any spam complaints: pause that list or
   mailbox, and fix verification or setup before judging the copy. Many sends with almost no replies of
   any kind can also mean the inbox isn't being reached.
4. **Then judge the message:** compare positive reply rate by variant and segment. Fewer than about 100
   delivered per variant is too few to call a winner; say so.
5. **Then the sequence:** which step gets the replies; steps that never get replies are candidates to cut.
6. **Decide:** pause (deliverability), keep, cut, or test next (at most three tests, each changing one thing).
7. **Route:** deliverability → `mkt-plan-sending-setup`; weak copy → `mkt-write-cold-email` or
   `mkt-write-follow-up-sequence`; wrong people replying → `mkt-define-prospect-signals`.

## Output

`.atomic/artifacts/outbound-review.md`

```markdown
# Outbound review: <campaign> · <date range>
- **Sent:** <N> · **Delivered:** <N> · **Replies:** <N> · **Meetings:** <N>

## By variant / segment
| Name | Delivered | Bounce % | Reply % | Positive % | Meetings | Decision |
|------|-----------|----------|---------|------------|----------|----------|

## Deliverability
- <status, and any pause>

## What's working
- …
## Tests next
1. <one change> · decided by: <metric>

## Caveats
- <sample size, MISSING data>

## Next
- <skill to run and why>
```

## Done when

- [ ] Every row has a decision: pause, keep, cut or test
- [ ] Rows with bounces over ~3% are paused
- [ ] No decision rests on open rate
- [ ] Variants with fewer than ~100 delivered are labelled too small to call
