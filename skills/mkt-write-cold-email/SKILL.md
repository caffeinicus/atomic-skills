---
name: mkt-write-cold-email
description: "When the user wants a first-touch cold email: 'write a cold email to…', 'outbound email for this prospect', 'cold email template for founders', 'why is nobody replying to my emails'. Writes 2-3 variants under 120 words with a signal-based opener and one low-friction ask. Not for follow-ups (see mkt-write-follow-up-sequence) or replies (see mkt-write-reply-response)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "icp (required), product (required), account-research (optional), prospect-signals (optional)"
  outputs: "cold-email"
---

# Write cold email

**Job:** Write a short first email a busy stranger would answer.

## Inputs

- `icp`: `.atomic/artifacts/icp.md`. If missing, tell the caller to run `mkt-define-icp`.
- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `account-research` (optional): write for that one prospect, using its why now and hooks.
- `prospect-signals` (optional): without account research, write a segment template with `{{variables}}`
  for each signal-based part.
- **Existing email:** if the user shares one that isn't working, diagnose it against the steps below first.

## Procedure

1. **Open on them, not you.** The first line is about their situation: a sourced signal from account
   research, or a `{{signal}}` variable in a template. No "I hope this finds you well", no "My name is".
2. **Name the problem** in one sentence in the buyer's words, connected to the signal.
3. **Offer one piece of proof:** a result, a customer like them, or how it works. From the inputs or
   `[NEEDS]`; never invented.
4. **Ask for something small:** interest, a yes/no question, or permission to send something. Not a
   30-minute call in the first email.
5. **Keep it short:** under 120 words, plain text, no images or attachments, at most one link (better none).
   Reads like one person writing to another.
6. **Subject line:** two to five words, lowercase is fine, about them or the problem, never clickbait or
   "Re:" tricks.
7. **Write 2-3 variants** that differ in opener or proof, so they can be tested.
8. **Count words** for each variant and show the count.

## Output

`.atomic/artifacts/cold-email.md`

```markdown
# Cold email: <prospect or segment>
_Signal used: <signal or {{signal}}> · Tier: <tier if known>_

## Variant A
**Subject:** <subject>

<email body>

_Words: <N> · Ask: <what the reply would be>_

## Variant B
…

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] 2-3 variants, each under 120 words with the count shown
- [ ] Each opens on the prospect's situation, not the sender
- [ ] Each has exactly one small ask and at most one link
- [ ] No invented proof or personalization
