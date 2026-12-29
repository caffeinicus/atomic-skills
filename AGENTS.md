# AGENTS.md

Guidelines for agents writing and maintaining skills in this repository.

## What an atomic skill is

One skill = one responsibility = one artifact. If a skill's description needs "and" to say what it
produces, split it. Skills never call each other; the **orchestrator** (`skills/orchestrate`) or an
outside agent decides the order.

Atomic skills are chained through **files**, not conversation memory:

- Inputs are read from `.atomic/artifacts/<artifact-id>.md` (or supplied by the user).
- Each skill writes exactly one output artifact to `.atomic/artifacts/<artifact-id>.md`.
- Shared, slow-changing context lives in `.atomic/context/` (e.g. `product.md`) and any skill may read it.

This makes every step inspectable, re-runnable on its own, and replaceable.

## Naming

`<domain>-<verb>-<object>`, lowercase, hyphens, ≤ 64 chars, must equal the folder name.

| Domain | Use for |
|--------|---------|
| `ctx`  | Capturing shared context other skills depend on |
| `mkt`  | Marketing |
| `dev`  | Software development |
| `atomic` | Skills that analyze, split or improve other skills |

Verbs come from a small fixed set so the orchestrator can reason about them:
`capture`, `define`, `research`, `draft`, `write`, `review`, `score`, `scan`, `plan`, `summarize`.

## Frontmatter contract

```yaml
---
name: mkt-write-headlines
description: "When the user wants headline or hero-copy options for a page... Not for full page copy (see mkt-draft-landing-page)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "icp (required), value-prop (optional)"
  outputs: "headlines"
  live: ""            # optional: live state the skill reads, e.g. "git diff"
---
```

- `description`: 1–500 chars. Start with "When the user wants…", include real trigger phrases, and name the
  nearest sibling skill for out-of-scope cases. The description is what makes the right skill fire.
- `metadata.inputs`: comma-separated artifact ids; mark each `(required)` or `(optional)`.
- `metadata.outputs`: exactly one artifact id.
- `metadata.live` (optional): name the live state the skill reads (`git diff`, `repo files`, a URL). The
  orchestrator never reuses an artifact from a live skill, because its source may have changed.
- Artifact ids are kebab-case nouns and are the **only** coupling between skills. Renaming one is a breaking change.

## Body structure (every SKILL.md)

1. **Job**: one sentence.
2. **Inputs**: where to find each input, and what to do if a required one is missing
   (ask the user once, or tell the caller which upstream skill produces it; never invent it).
3. **Procedure**: numbered steps.
4. **Output**: the exact artifact path and its template.
5. **Done when**: a checklist the orchestrator can verify.

Keep SKILL.md under ~150 lines. Put depth in `references/` and link it from the body.

## Layout

```
skills/<name>/
├── SKILL.md         # required
├── references/      # optional, loaded on demand
└── scripts/         # optional
```

## Evals

Evals use the `claude plugin eval` format and live at the repo root, one folder per case:

```
evals/<skill-name>-<scenario>/
├── prompt.md        # frontmatter (description, tags, max_turns, allowed_tools) + the user prompt
├── case.yaml        # only when the case needs starting files: points at fixture.sh
├── fixture.sh       # seeds .atomic/ files or a git repo with a staged diff
└── graders/*.md     # tool_used, regex, file_exists, llm
```

Every skill needs at least one case whose folder starts with its name (the validator enforces this), and
each case should check two things:

- **Trigger:** a natural prompt (no slash command) fires the skill: a `tool_used` grader on `Skill` with
  `arm: both`.
- **Contract:** the artifact exists and holds the key structure (`file_exists`, `regex` with
  `target: {source: file, path: ...}`), plus the skill's main rule (never invents inputs, never commits,
  stops on `block`, …). Prefer regex over `llm` graders; they are free and not noisy.

Add a negative case when a new skill could plausibly fire on unrelated prompts.

## Checks

```bash
node scripts/validate.mjs        # frontmatter, naming, contract, dangling inputs
node scripts/build-catalog.mjs   # regenerates catalog.json for the orchestrator
```

Run both before committing. Run evals when a skill or its description changes (costs model usage):

```bash
claude plugin eval . --scaffold --ablation none --runs 1 \
  --allow-tools Write Edit "Bash(git diff:*)" "Bash(git log:*)" "Bash(git show:*)" "Bash(git status:*)" "Bash(mkdir:*)" "Bash(date:*)" "Bash(ls:*)"
```

Use `--case '<glob>'` to run a subset, and the default `--runs 3` with two arms before a release. `catalog.json` is generated: don't edit it by hand.

## Versioning

- Repo version (`.claude-plugin/*.json`): major = contract/structure change, minor = new skill, patch = skill update.
- Per-skill `metadata.version`: bump on any change to that skill. Changing an artifact id or template is a major bump.
