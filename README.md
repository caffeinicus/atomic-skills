# Atomic Skills

**Optimize your skills to make them more reusable and cheaper.**

Single-responsibility skills for marketing and development workflows. Each skill does one job, declares
its inputs and its one output artifact, and hands off through files in `.atomic/`. The `orchestrate` skill
reads `catalog.json` and chains them toward a goal.

```
ctx-capture-product ─► product ─► mkt-define-icp ─► icp ─► mkt-write-headlines ─► headlines
dev-scan-diff-risks ─► diff-risks ─► dev-write-commit-message ─► commit-message
atomic-plan-skill-split ─► skill-split-plan
```

## Atomize your own skills

Got a skill that does too much? Ask Claude to break it up ("this skill does too much, split it").
`atomic-plan-skill-split` reads it, finds each separate job, and writes a plan to
`.atomic/artifacts/skill-split-plan.md`: the smaller skills to create, their inputs and outputs, trigger
descriptions, the order to chain them, and roughly how much less each run loads. It changes no files, so
you review the plan before anything is rewritten.

## Install (Claude Code)

```
/plugin marketplace add caffeinicus/atomic-skills
/plugin install atomic-skills@atomic-skills
```

## Add a skill

See [AGENTS.md](AGENTS.md) for the contract, then:

```bash
node scripts/validate.mjs && node scripts/build-catalog.mjs
```

## License

[MIT](LICENSE) © caffeinicus · [caffeinicus.com](https://caffeinicus.com)
