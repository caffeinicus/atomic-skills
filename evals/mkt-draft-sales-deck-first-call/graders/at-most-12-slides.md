---
type: regex
target:
  source: file
  path: .atomic/artifacts/sales-deck.md
pattern: '^### Slide 1[3-9]\b'
flags: m
match: count:0
---
