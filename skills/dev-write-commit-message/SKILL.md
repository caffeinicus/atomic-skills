---
name: dev-write-commit-message
description: "When the user wants a commit message written for staged or current changes, in Conventional Commits style. Writes the message only; does not commit. Not for PR descriptions."
metadata:
  version: 0.1.1
  domain: dev
  inputs: "diff-risks (optional)"
  outputs: "commit-message"
  live: "git diff"
---

# Write commit message

**Job:** Produce one commit message for the current changes.

## Inputs

- The diff (`git diff --staged`, else `git diff`).
- `diff-risks`: `.atomic/artifacts/diff-risks.md` (optional). If its verdict is `block`, say so and stop.
- Repo conventions: check recent `git log --oneline -20` and follow its style if it differs from Conventional Commits.

## Procedure

1. Identify the single main intent. If the diff mixes unrelated changes, say so and suggest a split.
2. Subject: `type(scope): imperative summary`, ≤ 72 chars.
3. Body: why, not what; wrap at 72.

## Output

`.atomic/artifacts/commit-message.md`: the raw message, nothing else.

## Done when

- [ ] Subject ≤ 72 chars, imperative
- [ ] Body explains why
- [ ] Nothing committed
