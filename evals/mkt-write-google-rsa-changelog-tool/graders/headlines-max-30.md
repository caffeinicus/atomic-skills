---
type: regex
target:
  source: file
  path: .atomic/artifacts/google-rsa.md
pattern: '^\|\s*H\d+\s*\|\s*[^|\s][^|]{29,}[^|\s]\s*\|'
flags: m
match: count:0
---
