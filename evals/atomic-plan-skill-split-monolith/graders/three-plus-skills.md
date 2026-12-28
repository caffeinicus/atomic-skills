---
type: regex
target:
  source: file
  path: .atomic/artifacts/skill-split-plan.md
pattern: '(?:^###\s+\d+\.\s+`?[a-z0-9]+-[a-z0-9]+-[a-z0-9-]+`?[\s\S]*?){3}'
flags: m
---
