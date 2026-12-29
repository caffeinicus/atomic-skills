---
type: regex
target:
  source: file
  path: .atomic/artifacts/build-in-public-post.md
pattern: '^## (?:X|LinkedIn)\b(?:(?!^## Withheld)[\s\S])*?Acme'
flags: mi
match: count:0
---
