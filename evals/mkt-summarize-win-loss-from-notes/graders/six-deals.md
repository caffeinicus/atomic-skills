---
type: regex
target:
  source: file
  path: .atomic/artifacts/win-loss.md
pattern: '^\|\s*\d*\.?\s*(?:Lumen|Gridly|Tallybook|Northpage|Pipewell|Quillstack)\b'
flags: mi
match: count:6
---
