---
type: regex
target:
  source: file
  path: .atomic/artifacts/google-rsa.md
pattern: '^\|\s*D\d+\s*\|'
flags: m
match: count:4
---
