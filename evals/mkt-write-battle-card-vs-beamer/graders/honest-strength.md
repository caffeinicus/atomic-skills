---
type: regex
target:
  source: file
  path: .atomic/artifacts/battle-card.md
pattern: '^## Where they win[^#]*?\n\s*(?:-|\d+\.|\|)\s*\S'
flags: mi
---
