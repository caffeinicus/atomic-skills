# Library checks

## Per skill

| Check | warn when | split when |
|-------|-----------|------------|
| Size | body over ~150 lines | body over ~250 lines **and** a multi-job signal |
| Outputs | output not declared | two or more deliverables written |
| Multi-job | — | description needs "and" between deliverables; steps that could run alone with different inputs |
| Structure | missing Job, Inputs, Output or Done when | — |
| Name | name differs from folder; not lowercase-hyphen | — |
| Description | does not start "When the user…"; over 500 chars; no trigger phrases; no pointer to the nearest sibling | — |
| Inputs | required input not described, or no rule for when it is missing | — |
| Side effects | writes or publishes beyond its one output without saying so | mixes read-only analysis with side effects |

Length alone is `warn`, not `split`: a long skill with one job should move detail to `references/`.

## Across skills

- **Duplicate output:** two skills write the same artifact id or the same deliverable under different names.
- **Dangling input:** a required input that no skill in the library produces and the user is not asked for.
- **Trigger overlap:** both descriptions would match the same everyday request (for example "write a tweet"
  and "write social posts"). One skill should own it; the other should name it as the sibling.
- **Gaps:** an input marked optional everywhere but produced nowhere is worth noting, not an error.

## Default conventions

Names are `<domain>-<verb>-<object>`; each skill writes one artifact to `.atomic/artifacts/<id>.md`;
descriptions are at most 500 characters. A repo's own `AGENTS.md` overrides these.
