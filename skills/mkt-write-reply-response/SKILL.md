---
name: mkt-write-reply-response
description: "When the user got a reply to outreach and wants to answer it: 'how do I respond to this reply', 'they said not now', 'prospect asked about pricing', 'they want to unsubscribe'. Classifies the reply, drafts a short answer and the next step, and treats opt-outs as removals, not objections. Not for the follow-ups to people who haven't replied (see mkt-write-follow-up-sequence)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), objection-responses (optional), cold-email (optional)"
  outputs: "reply-response"
---

# Write reply response

**Job:** Answer one prospect reply in a way that moves the conversation or ends it cleanly.

## Inputs

- **The reply:** pasted or as a file the user gives, ideally with the email it answers. If none, ask once.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `objection-responses` (optional): reuse the agreed answer when the reply is an objection.
- `cold-email` (optional): what was sent, if the reply doesn't quote it.

## Procedure

1. **Classify the reply** as one of: interested, question, objection, not now, wrong person (referral),
   not interested, unsubscribe, or out of office.
2. **Respond by type:**
   - **Interested:** thank them and make the next step easy: two specific times or a booking link.
   - **Question:** answer it directly first, then one light next step.
   - **Objection:** acknowledge, answer the real worry (from objection-responses if present), one question.
   - **Not now:** agree, ask when to check back, and set a reminder date. No pitch.
   - **Wrong person:** thank them and ask who handles it; don't ask them to forward a pitch.
   - **Not interested:** thank them, no rebuttal, stop the sequence.
   - **Unsubscribe:** don't reply with a pitch. Remove them from all sequences and confirm only if the user
     wants a one-line confirmation.
   - **Out of office:** pause and resume after their return date.
3. **Keep it short:** under 80 words, in the sender's voice, matching the prospect's tone.
4. **Evidence rule:** prices, features and claims come from product context or the user; otherwise `[NEEDS]`.
5. **Name the next action** for the sender: book, remind on a date, remove, or hand off.

## Output

`.atomic/artifacts/reply-response.md`

```markdown
# Reply response: <prospect>
- **Type:** interested | question | objection | not now | wrong person | not interested | unsubscribe | out of office
- **Sequence:** stop | pause until <date> | continue

## Their reply
> <quote>

## Our reply
<response, or "No reply: remove from all sequences">
_Words: <N>_

## Next action
- <action, with a date if any>

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] Reply classified with one type, and the sequence status set
- [ ] Response is under 80 words, or deliberately none for an unsubscribe
- [ ] Unsubscribe and not interested stop the sequence with no rebuttal
- [ ] Next action is stated
