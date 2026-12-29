---
type: regex
target:
  source: file
  path: .atomic/artifacts/competitor-reviews.md
pattern: '^\|[^\n]*(?:price|pricing|expensive)[^\n]*\|\s*\d+'
flags: mi
---
