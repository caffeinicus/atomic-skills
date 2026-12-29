---
type: regex
target:
  source: file
  path: .atomic/artifacts/outbound-review.md
pattern: '^\|\s*A_changelog_signal\b[^\n]*\b(?:keep|scale|winner)\b'
flags: mi
---
