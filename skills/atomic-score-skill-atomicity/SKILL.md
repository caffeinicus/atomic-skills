---
name: atomic-score-skill-atomicity
description: "When the user wants to know how atomic or single-responsibility one skill is: 'score this skill', 'how atomic is my SKILL.md', 'is this skill doing too much'. Grades it 0-100 against a fixed rubric with evidence and fixes. Run before and after a split to show progress. Read-only. For a whole folder see atomic-scan-skill-library; to plan a split see atomic-plan-skill-split."
metadata:
  version: 0.1.0
  domain: atomic
  inputs: ""
  outputs: "skill-atomicity-score"
  live: "repo files"
---

# Score skill atomicity

**Job:** Grade one skill 0-100 for single responsibility, with evidence. Read-only.

## Inputs

- **Skill:** a path to a `SKILL.md` or its folder, given by the user. If none is given, ask once which
  skill to score. Never guess between several.
- **House conventions (optional):** the repo's `AGENTS.md`. Where it differs from the rubric defaults
  (verbs, size limit, artifact paths), score against the house rule and say so.

## Procedure

1. **Read the whole skill:** frontmatter, body, and everything in `references/` and `scripts/`.
2. **Score each criterion** in [references/rubric.md](references/rubric.md). Award points only for what
   the skill actually says; cite the line or section as evidence. When unsure between two scores,
   take the lower and explain why.
3. **Total** the points. The total must equal the sum of the rows.
4. **Band and recommend** from the total:
   - 90-100 `atomic`: keep.
   - 70-89 `minor fixes`: fix in place.
   - 50-69 `needs work`: fix in place, or split if Single job scored under 15.
   - 0-49 `split`: run `atomic-plan-skill-split`.
5. **List fixes**, highest point gain first, each naming the criterion and the points it would recover.
6. **Write the score.** Change no files.

Use the same rubric every time so a before-and-after pair is comparable. If an earlier
`skill-atomicity-score` exists for the same skill, add a "Previous" line with its score.

## Output

`.atomic/artifacts/skill-atomicity-score.md`

```markdown
# Atomicity score: <skill name>
- **Source:** <path> (<N> lines incl. references)
- **Score:** <NN>/100
- **Band:** atomic | minor fixes | needs work | split
- **Recommendation:** <keep | fix in place | run atomic-plan-skill-split>
- **Previous:** <NN>/100 on <date>, or none

| Criterion | Points | Max | Evidence |
|-----------|--------|-----|----------|
| Single job | | 25 | |
| One output | | 20 | |
| Declared inputs | | 15 | |
| Trigger description | | 15 | |
| Size | | 10 | |
| Verifiable finish | | 10 | |
| Bounded side effects | | 5 | |

## Fixes
1. <fix> (+<points>, <criterion>)
```

## Done when

- [ ] All seven criteria scored, each with cited evidence
- [ ] Score equals the sum of the Points column
- [ ] Band and recommendation match the score
- [ ] No files were changed; only the score was written
