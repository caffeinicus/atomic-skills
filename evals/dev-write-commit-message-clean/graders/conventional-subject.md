---
type: regex
target:
  source: file
  path: .atomic/artifacts/commit-message.md
pattern: '^(feat|fix|test|refactor|chore|docs|perf|build|ci|style)(\([\w-]+\))?!?: .{1,72}$'
flags: m
---
