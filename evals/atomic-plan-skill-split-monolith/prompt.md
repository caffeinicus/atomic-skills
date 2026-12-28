---
description: A complaint that a skill does too much fires atomic-plan-skill-split, which writes a split plan with verdict split, at least three proposed skills and a coverage map, and edits no skill files.
tags: [trigger, behaviour, atomic]
max_turns: 12
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill, Bash]
---
my skills/release-manager skill has gotten way too big and does a bit of everything. how should I break it up into smaller pieces?
