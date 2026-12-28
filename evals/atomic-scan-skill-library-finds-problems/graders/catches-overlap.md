---
type: regex
target:
  source: file
  path: .atomic/artifacts/skill-library-report.md
pattern: '^## Overlaps[\s\S]*?(?:write-tweet[^\n]*social-posts|social-posts[^\n]*write-tweet)'
flags: mi
---
