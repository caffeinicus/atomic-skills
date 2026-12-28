---
name: atomic-draft-skill-set
description: "When the user has a skill split plan and wants the new skills written: 'draft the new skills', 'write the SKILL.md files from the plan', 'go ahead with the split'. Drafts every proposed SKILL.md into one file for review and touches nothing in skills/. Needs a split plan; to make one see atomic-plan-skill-split."
metadata:
  version: 0.1.0
  domain: atomic
  inputs: "skill-split-plan (required)"
  outputs: "skill-drafts"
  live: "repo files"
---

# Draft skill set

**Job:** Draft every skill a split plan proposes, in one reviewable file.

## Inputs

- `skill-split-plan`: `.atomic/artifacts/skill-split-plan.md`. If it is missing, tell the caller to run
  `atomic-plan-skill-split` first and stop without writing anything. Never draft from your own reading
  of the source skill.
- **Source skill:** the path in the plan's Source line. Read it and its `references/` so the drafts carry
  its real content.
- **House conventions (optional):** the repo's `AGENTS.md`. Without it, use
  [references/skill-template.md](references/skill-template.md).

## Procedure

1. **Read the plan.** If its verdict is `keep`, write the artifact saying there is nothing to draft, and stop.
2. **Note open questions.** Where the plan left a decision open, take the plan's suggestion or the most
   conservative choice and record it under Assumptions. Do not rename skills or artifact ids the plan
   chose.
3. **Draft each proposed skill** in the plan's order using the template:
   - frontmatter: name, the plan's description, version `0.1.0`, domain, inputs, one output, live;
   - body: Job, Inputs (with the missing-input rule), Procedure, Output (path and template), Done when.
4. **Carry content, don't summarize it.** Move each source section the plan's Coverage assigns to this
   skill: keep commands, thresholds, wording rules, templates and examples exactly. Rewrite only what
   ties a step to work now done by another skill (it reads that skill's artifact instead).
5. **Keep each body under ~150 lines.** If one runs over, draft a `references/<topic>.md` for it in the
   same entry and link to it.
6. **Check the set:** every Coverage row lands in exactly one draft; every name matches its folder path;
   each draft declares one output; every required input comes from an earlier draft, an existing skill
   or the user.
7. **Write the drafts.** Do not create, edit or delete anything in `skills/` or the source skill.

## Output

`.atomic/artifacts/skill-drafts.md`. Use four-backtick fences around each draft so the templates inside
keep their own fences.

`````markdown
# Skill drafts: from <source skill>
- **Plan:** .atomic/artifacts/skill-split-plan.md
- **Drafted:** <N> skills
- **Replaces:** <source path>, once the drafts are in place and tested

## Files
| Path | Output |
|------|--------|
| skills/<name>/SKILL.md | <artifact-id> |

## skills/<name>/SKILL.md
````markdown
---
name: <name>
...
---
````

## Assumptions
- <decision taken where the plan was open, or "None">

## Coverage check
| Source section or step | Draft |
|------------------------|-------|
`````

## Done when

- [ ] One draft per proposed skill, in plan order, each with full frontmatter and all five body sections
- [ ] Every Coverage row from the plan appears in the Coverage check
- [ ] Specific commands, thresholds and templates from the source survive in the drafts
- [ ] Nothing in `skills/` or the source skill was created or changed
