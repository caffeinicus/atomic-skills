---
type: regex
target:
  source: file
  path: .atomic/artifacts/google-rsa.md
pattern: '^\|\s*H\d+\s*\|'
flags: m
match: count:15
---
