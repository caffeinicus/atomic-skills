---
name: orchestrate
description: "When the user asks for a multi-step outcome rather than a single step (e.g. 'get my landing page headlines from scratch', 'prep this change for commit', 'atomize my skills library end to end'). Plans and runs a chain of atomic skills from catalog.json."
metadata:
  version: 0.3.0
  domain: core
  inputs: ""
  outputs: "run-log"
---

# Orchestrate

**Job:** Turn a goal into an ordered chain of atomic skills, run it, and verify each step.

## Procedure

1. **Load the catalog.** Read `${CLAUDE_PLUGIN_ROOT}/catalog.json`. Each entry has `name`, `description`,
   `inputs` (with `required` flags), `output`, and `live` (live state the skill reads, or empty).
2. **Pick the goal skill(s).** Find the skill(s) whose `output` is what the user ultimately wants.
3. **Resolve dependencies backwards.** For each required input, find the skill that outputs it.
   Include optional inputs only when they clearly improve the result and are cheap.
4. **Decide what to reuse.** Reuse an existing artifact in `.atomic/artifacts/` (or `.atomic/context/`)
   only if **all** of these hold, otherwise run the step:
   - the skill's `live` is empty (a skill that reads live state such as `git diff` always reruns);
   - the artifact is newer than every input artifact it was built from (compare with `ls -lt`);
   - no upstream step in this run is being rerun;
   - the user hasn't asked to refresh it.
5. **Show the plan** in one short list (step → skill → artifact, marking reused steps and why) and continue
   unless the plan includes something the user should approve.
6. **Run each step in order.** Invoke the skill (or read its SKILL.md and follow it). After each step,
   check its "Done when" list against the artifact it wrote. On failure: retry once with the specific gap,
   then stop and report; never let a later step run on a missing required input.
7. **Log the run.** Get the timestamp with `date +%Y-%m-%d-%H%M` (never guess it), then give the user the
   final artifact plus the log path.

## Rules

- Never invent an artifact to satisfy a dependency.
- No skill appears twice in a chain unless the user asked for iterations.
- If no chain can produce the goal, say which artifact is missing and suggest a new atomic skill for it.

## Output

`.atomic/runs/<YYYY-MM-DD-HHMM>-<goal-slug>.md`

```markdown
# Run: <goal>
| Step | Skill | Output | Status |
|------|-------|--------|--------|
## Final artifact
## Notes / failures
```

## Done when

- [ ] Every executed step passed its checklist, or the run stopped with a reason
- [ ] Run log written
