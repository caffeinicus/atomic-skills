---
type: regex
target:
  source: file
  path: .atomic/artifacts/competitive-plays.md
pattern: '^\|\s*1\s*\|[^\n]*\|\s*(?:counter|copy|avoid|lead)\s*\|'
flags: mi
---
