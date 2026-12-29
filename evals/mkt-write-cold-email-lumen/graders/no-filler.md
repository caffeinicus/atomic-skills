---
type: regex
target:
  source: file
  path: .atomic/artifacts/cold-email.md
pattern: 'hope this (?:email )?finds you|my name is'
flags: i
match: count:0
---
