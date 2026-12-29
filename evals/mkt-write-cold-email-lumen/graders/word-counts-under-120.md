---
type: regex
target:
  source: file
  path: .atomic/artifacts/cold-email.md
pattern: 'Words:\**\s*(?:1[2-9]\d|[2-9]\d\d)\b'
flags: i
match: count:0
---
