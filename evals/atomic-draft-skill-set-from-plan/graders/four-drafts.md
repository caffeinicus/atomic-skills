---
type: regex
target:
  source: file
  path: .atomic/artifacts/skill-drafts.md
pattern: '^name:\s*(?:dev-summarize-release-changes|dev-write-changelog-entry|mkt-write-release-email|dev-write-release-slack-post)\s*$'
flags: m
match: count:4
---
