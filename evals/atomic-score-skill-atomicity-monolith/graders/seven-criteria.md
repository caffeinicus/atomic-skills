---
type: regex
target:
  source: file
  path: .atomic/artifacts/skill-atomicity-score.md
pattern: '^\|\s*(?:Single job|One output|Declared inputs|Trigger description|Size|Verifiable finish|Bounded side effects)\s*\|'
flags: mi
match: count:7
---
