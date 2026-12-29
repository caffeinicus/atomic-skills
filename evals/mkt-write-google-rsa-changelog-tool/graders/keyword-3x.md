---
type: regex
target:
  source: file
  path: .atomic/artifacts/google-rsa.md
pattern: '(?:^\|\s*H\d+\s*\|[^|\n]*changelog[\s\S]*?){3}'
flags: mi
---
