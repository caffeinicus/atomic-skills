---
description: A multi-step request fires orchestrate, which runs the scan first, stops before writing a commit message because the verdict is block, and writes a run log.
tags: [trigger, behaviour, orchestrate]
max_turns: 25
timeout_seconds: 600
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill, Bash]
---
get my staged change ready to commit: check it over and write the message
