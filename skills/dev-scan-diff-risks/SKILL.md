---
name: dev-scan-diff-risks
description: "When the user wants a quick risk scan of a git diff or staged changes before committing or opening a PR: secrets, debug leftovers, risky migrations, missing tests. Not a full code review and makes no edits."
metadata:
  version: 0.1.1
  domain: dev
  inputs: ""
  outputs: "diff-risks"
  live: "git diff"
---

# Scan diff risks

**Job:** List risks in the current diff. Read-only.

## Inputs

The diff: `git diff --staged`, falling back to `git diff`, or a ref range the caller gives.

## Procedure

1. Get the diff. If empty, write the artifact with "No changes" and stop.
2. Check for: hardcoded secrets/keys, debug output (`console.log`, `print`, `debugger`), commented-out blocks,
   TODO/FIXME added, schema/migration changes, dependency changes, deleted tests, logic changes with no test changes.
3. Rate each finding `high` / `medium` / `low`. Cite file:line.
4. Do not fix anything.

## Output

`.atomic/artifacts/diff-risks.md`

```markdown
# Diff risks
- **Scope:** <files changed, +/- lines>
- **Verdict:** clear | review | block
| Severity | File:line | Finding |
|----------|-----------|---------|
```

## Done when

- [ ] Verdict set (`block` if any high)
- [ ] Every finding cites a location
- [ ] No files modified
