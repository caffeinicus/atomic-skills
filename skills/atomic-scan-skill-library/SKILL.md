---
name: atomic-scan-skill-library
description: "When the user wants a health check of a whole skills folder or plugin: 'audit my skills', 'which skills need cleaning up', 'are any of my skills overlapping'. Flags oversized, multi-job, overlapping and broken skills and ranks what to split first. Read-only. For one skill's grade see atomic-score-skill-atomicity; to plan a split see atomic-plan-skill-split."
metadata:
  version: 0.1.0
  domain: atomic
  inputs: ""
  outputs: "skill-library-report"
  live: "repo files"
---

# Scan skill library

**Job:** Report the health of every skill in a library and rank which to fix first. Read-only.

## Inputs

- **Skills root:** a folder the user names. Otherwise find every folder holding `SKILL.md` files
  (`skills/`, `.claude/skills/`, plugin folders) and scan them all, listing each root in the report.
  If none exist, say so and stop without writing a report.
- **House conventions (optional):** the repo's `AGENTS.md` and `catalog.json`. Without them, use the checks
  in [references/checks.md](references/checks.md) as they stand.

## Procedure

1. **Inventory.** For each skill record: name, folder, body lines, lines in `references/`, description
   length, declared or apparent outputs, declared inputs.
2. **Check each skill** against [references/checks.md](references/checks.md): size, multi-job signals,
   output count, structure, name and folder match, description shape.
3. **Check across skills:**
   - two skills that produce the same artifact or deliverable;
   - required inputs that no skill produces;
   - trigger overlap: pairs whose descriptions would both match the same request. Quote the shared phrase.
4. **Set a status per skill:** `ok`, `warn` (fixable in place) or `split` (more than one job).
5. **Rank the work.** List up to five skills to fix first: `split` before `warn`, then by lines loaded
   per run. For each, name the next step: `atomic-plan-skill-split` for `split`,
   `atomic-review-skill-description` for overlap or trigger issues, `atomic-score-skill-atomicity` when
   unsure.
6. **Write the report.** Change no files.

## Output

`.atomic/artifacts/skill-library-report.md`

```markdown
# Skill library report
- **Roots:** <paths>
- **Skills scanned:** <N> (<total lines> lines incl. references)
- **Health:** <N> ok · <N> warn · <N> split

## Skills
| Skill | Lines | Outputs | Status | Issues |
|-------|-------|---------|--------|--------|

## Overlaps
| Skill A | Skill B | Shared trigger or output | Suggestion |
|---------|---------|--------------------------|------------|

## Broken links
| Skill | Input | Problem |
|-------|-------|---------|

## Fix first
1. `<skill>`: <why> → next: `<skill to run>`
```

Write "None" under a section with nothing to report rather than leaving it out.

## Done when

- [ ] Every skill found appears in the Skills table with a status
- [ ] Every overlap names both skills and quotes the shared phrase or artifact
- [ ] Fix first lists at most five skills, each with a next step
- [ ] No files were changed; only the report was written
