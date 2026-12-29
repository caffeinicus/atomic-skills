---
name: mkt-write-follow-up-sequence
description: "When the user wants the follow-ups after a first cold email: 'write the follow-ups', 'what do I send if they don't reply', 'build an outbound sequence', 'cadence for this campaign'. Writes 3-5 timed follow-ups that each add something new, a closing email and stop rules. Needs the first email; to write it see mkt-write-cold-email."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "cold-email (required), icp (optional), product (optional)"
  outputs: "follow-up-sequence"
---

# Write follow-up sequence

**Job:** Write the follow-ups that come after a cold email, each worth reading on its own.

## Inputs

- `cold-email`: `.atomic/artifacts/cold-email.md`. If missing, tell the caller to run `mkt-write-cold-email`.
- `icp` (optional): for other pains and objections to use as new angles.
- `product` (optional): for proof and resources to offer.
- **Channels:** from the request. Default email only; add a LinkedIn step only if the user wants it.

## Procedure

1. **Plan 3-5 follow-ups** over two to four weeks, with gaps that grow (e.g. day 3, 7, 12, 20).
2. **Give each one new reason to reply:** a different pain, a short proof point, a useful resource, a
   relevant question, or a sharper ask. Never "just following up", "bumping this" or "checking in".
3. **Keep them shorter than the first:** under 80 words. Reply in the same thread for the first one or
   two, then a fresh subject if the angle changes.
4. **Close politely in the last step:** say it's the last email and leave the door open. No guilt trips.
5. **Optional LinkedIn step:** a connection request with no pitch, only if the user asked for it.
6. **Stop rules:** stop every channel the moment the prospect replies, books, bounces or opts out; never
   follow up an unsubscribe.
7. **Evidence rule:** proof and resources come from the inputs; otherwise `[NEEDS]`.

## Output

`.atomic/artifacts/follow-up-sequence.md`

```markdown
# Follow-up sequence: <prospect or segment>
_After: cold-email (<variant>) · Steps: <N> over <days> days_

### Step 1 — Day <N> · email · <same thread | new subject>
- **New reason to reply:** <angle>
<body>
_Words: <N>_

### Step <last> — Day <N> · closing email
…

## Stop rules
- Stop all steps when the prospect replies, books, bounces or opts out.

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] 3-5 follow-ups, each with a day and a different reason to reply
- [ ] Each follow-up is under 80 words with the count shown
- [ ] No "just following up", "bumping" or "checking in"
- [ ] Ends with a closing email; stop rules present
