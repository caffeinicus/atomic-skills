# Default skill template

Use this when the target repo has no `AGENTS.md` of its own.

````markdown
---
name: <domain>-<verb>-<object>
description: "When the user wants <result>: '<trigger phrase>', '<trigger phrase>'. <What it produces, and limits>. Not for <nearby request> (see <sibling-skill>)."
metadata:
  version: 0.1.0
  domain: <domain>
  inputs: "<artifact-id> (required), <artifact-id> (optional)"
  outputs: "<artifact-id>"
  live: "<live state read, or leave empty>"
---

# <Verb object, in words>

**Job:** <one sentence, no "and" between results>.

## Inputs

- `<artifact-id>`: `.atomic/artifacts/<artifact-id>.md`. If missing, tell the caller to run `<skill>`.
- <anything the user supplies, and when to ask for it (once)>

## Procedure

1. <step>
2. <step>

## Output

`.atomic/artifacts/<artifact-id>.md`

```markdown
# <Title>
<template>
```

## Done when

- [ ] <checkable item>
````

## Rules

- `name` equals the folder name; lowercase, single hyphens, at most 64 characters.
- Verbs: `capture`, `define`, `research`, `draft`, `write`, `review`, `score`, `scan`, `plan`, `summarize`.
- `description` is at most 500 characters and uses no double quotes inside the quoted string.
- `outputs` names exactly one artifact id; inputs are artifact ids marked `(required)` or `(optional)`.
- Set `live` when the skill reads state that changes (git, repo files, a URL), so the orchestrator never
  reuses an old artifact from it.
