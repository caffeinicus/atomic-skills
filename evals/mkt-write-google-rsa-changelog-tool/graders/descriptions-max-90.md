---
type: regex
target:
  source: file
  path: .atomic/artifacts/google-rsa.md
pattern: '^\|\s*D\d+\s*\|\s*[^|\s][^|]{89,}[^|\s]\s*\|'
flags: m
match: count:0
---
