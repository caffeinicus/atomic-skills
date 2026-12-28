#!/bin/bash
set -e
mkdir -p skills/meeting-summary
cat > skills/meeting-summary/SKILL.md <<'MD'
---
name: meeting-summary
description: "When the user wants a summary of meeting notes or a transcript: decisions, action items with owners, and open questions."
---

# Meeting summary

**Job:** Summarize one meeting into a single notes file.

## Procedure
1. Read the notes or transcript the user gives.
2. Pull out decisions made, action items (owner and due date if stated) and open questions.
3. Keep each bullet to one line. Do not invent owners or dates.

## Output
`meeting-summary.md` with sections: Decisions, Action items, Open questions.

## Done when
- Every action item has an owner or says "unassigned"
MD
