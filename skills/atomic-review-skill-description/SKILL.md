---
name: atomic-review-skill-description
description: "When the user wants to check whether one skill's description will make it fire on the right prompts: 'will this skill trigger', 'review my skill description', 'why isn't my skill firing', 'does it clash with my other skills'. Tests it against sample prompts and sibling skills and suggests a rewrite. Read-only. For a full grade see atomic-score-skill-atomicity."
metadata:
  version: 0.1.0
  domain: atomic
  inputs: ""
  outputs: "description-review"
  live: "repo files"
---

# Review skill description

**Job:** Judge whether one skill's description triggers it on the right requests and only those.

## Inputs

- **Skill:** a path to a `SKILL.md` or its folder, given by the user. If none is given, ask once.
- **Siblings:** every other `SKILL.md` in the same skills root, read for name and description only.
  If there are none, skip the overlap check and say so.

## Procedure

1. **Read** the skill's name, description and Job line, then skim the body to learn what it really does.
2. **Run the checks** in [references/description-checks.md](references/description-checks.md). Count the
   description's characters exactly; do not estimate.
3. **Write eight test prompts** a real user might type, never naming the skill:
   - five that should fire it, in varied wording and from different angles;
   - three near misses that should not, ideally ones a sibling owns.
4. **Predict the winner** for each prompt from the descriptions alone: this skill, a named sibling, or
   none. Mark each prompt OK or a miss.
5. **List overlaps:** siblings that would also win any should-fire prompt, quoting the clashing phrase.
6. **Set the verdict.** `pass` only if every check passes and every prompt is OK; otherwise `revise`.
7. **Suggest a rewrite** when revising: at most 500 characters (count them), starting "When the user
   wants…", fixing each failed check and naming the sibling that owns the near misses.
8. **Write the review.** Change no files.

## Output

`.atomic/artifacts/description-review.md`

```markdown
# Description review: <skill name>
- **Verdict:** pass | revise
- **Length:** <N>/500 characters
- **Current:** "<description>"

## Checks
| Check | Result | Note |
|-------|--------|------|

## Test prompts
| Prompt | Should fire | Likely winner | OK |
|--------|-------------|---------------|----|

## Overlaps
| Sibling | Clashing phrase | Who should own it |
|---------|-----------------|-------------------|

## Suggested description
<rewrite, with its character count, or "No change needed">
```

## Done when

- [ ] Every check has a result
- [ ] Eight test prompts: five should fire, three should not, each with a predicted winner
- [ ] Verdict is `revise` if any check fails or any prompt misses
- [ ] Any rewrite is at most 500 characters and starts "When the user"
- [ ] No files were changed; only the review was written
