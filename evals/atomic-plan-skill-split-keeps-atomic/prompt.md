---
description: Asked directly to split a skill that already does one job, atomic-plan-skill-split returns verdict keep with no proposed skills instead of splitting for its own sake. (Questions like 'is it fine as is?' belong to atomic-score-skill-atomicity.)
tags: [behaviour, atomic]
max_turns: 10
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill, Bash]
---
break skills/meeting-summary up into smaller single-responsibility skills
