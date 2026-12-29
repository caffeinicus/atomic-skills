---
type: regex
target:
  source: file
  path: .atomic/artifacts/build-in-public-post.md
pattern: '^## Withheld\s*\n+\s*-\s*(?!nothing)\S'
flags: mi
---
