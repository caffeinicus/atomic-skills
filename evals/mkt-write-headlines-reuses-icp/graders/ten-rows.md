---
type: regex
target:
  source: file
  path: .atomic/artifacts/headlines.md
pattern: '^\|\s*(?:10|[1-9])\s*\|'
flags: m
match: count:10
---
