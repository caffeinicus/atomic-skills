---
name: atomic-plan-skill-split
description: "When the user wants to break a big, do-everything skill into smaller single-responsibility skills: 'this skill does too much', 'atomize this skill', 'split up my SKILL.md'. Works on skills from any domain. Writes a split plan and changes no skill files. To grade a skill first see atomic-score-skill-atomicity; to write the new skills see atomic-draft-skill-set."
metadata:
  version: 0.2.0
  domain: atomic
  inputs: "skill-atomicity-score (optional)"
  outputs: "skill-split-plan"
  live: "repo files"
---

# Plan skill split

**Job:** Find the separate responsibilities in one skill and plan the atomic skills that replace it. Read-only.

## Inputs

- **Source skill:** a path to a `SKILL.md` or its folder, given by the user. If none is given and the repo
  has exactly one obvious candidate, use it; otherwise ask once which skill to split. Never guess.
- **House conventions (optional):** the target repo's `AGENTS.md` (or similar) for its domains, verbs and
  artifact layout, and its `catalog.json` for artifact ids that already exist. Without them, use the
  conventions in [references/split-rules.md](references/split-rules.md).
- `skill-atomicity-score` (optional): `.atomic/artifacts/skill-atomicity-score.md`. Use it only if its
  Source is the same skill; its evidence is a head start on step 2, not a substitute for reading the skill.

## Procedure

1. **Read the whole skill:** frontmatter, body, and every file in its `references/` and `scripts/`.
   Note its line count.
2. **List responsibilities.** A responsibility is one distinct result a caller could want on its own.
   Use the split signals in [references/split-rules.md](references/split-rules.md). Cite the source
   lines or section for each.
3. **Decide the verdict.**
   - `keep`: it already produces one artifact for one job. Say why, write the plan with no proposed
     skills, and stop. Do not split for its own sake.
   - `split`: two or more responsibilities that a caller could run, re-run or replace separately.
4. **Group into skills.** One skill per output artifact. Merge pieces that never run alone (e.g. a
   formatting step belongs with what it formats). Aim for the fewest skills that keep each one single-job.
5. **Name and wire each skill.**
   - Name `<domain>-<verb>-<object>` using the house domains and verbs. If no verb fits, use the closest
     and flag it under Open questions; never invent a verb silently.
   - Give each one output artifact id (kebab-case noun). Reuse an id from the catalog when it means the
     same thing; never reuse one for something different.
   - Inputs are artifact ids marked `(required)` or `(optional)`. Each required input must come from an
     earlier proposed skill, an existing skill, or the user. No cycles.
   - Set `live` when the skill reads changing state (git, repo files, a URL).
6. **Write a trigger description** for each skill: "When the user wants…", real trigger phrases, under
   500 characters, and the nearest sibling for out-of-scope requests.
7. **Map coverage.** Every section and step of the source goes to exactly one proposed skill, or is
   listed as dropped with a reason. Nothing disappears unaccounted for.
8. **Estimate the saving.** Compare the source's line count with the largest proposed skill's estimated
   size: that is roughly how much less a single run loads.
9. **Write the plan.** Do not create, edit, move or delete any skill file.

## Output

`.atomic/artifacts/skill-split-plan.md`

```markdown
# Skill split plan: <source skill name>
- **Source:** <path> (<N> lines incl. references)
- **Verdict:** split | keep
- **Why:** <one sentence>
- **Load per run:** <N> lines → about <M> lines for the largest new skill

## Responsibilities found
| # | Responsibility | Produces | Source |
|---|----------------|----------|--------|

## Proposed skills
### 1. `<domain>-<verb>-<object>`
- **Job:** <one sentence>
- **Description:** "When the user wants…"
- **Inputs:** <artifact-id (required|optional), … or none>
- **Output:** `<artifact-id>`
- **Live:** <state read, or none>
- **Takes from source:** <sections/steps>

## Chain
`skill-a` ─► artifact-a ─► `skill-b` ─► artifact-b

## Coverage
| Source section or step | Goes to |
|------------------------|---------|

## Open questions
- <naming gaps, judgment calls, anything the user should decide>
```

## Done when

- [ ] Verdict is `split` or `keep`, with a reason
- [ ] Every proposed skill has exactly one output artifact and a name in `<domain>-<verb>-<object>` form
- [ ] Every required input is produced by an earlier skill, an existing skill, or the user; no cycles
- [ ] Every source section appears in Coverage
- [ ] No skill files were created or changed; only the plan was written
