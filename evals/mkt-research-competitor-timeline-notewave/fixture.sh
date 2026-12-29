#!/bin/bash
set -e
mkdir -p .atomic/context
cat > .atomic/context/product.md <<'MD'
# Product context
- **Name:** ShipLog
- **One-line description:** Automatic changelogs from your git history.
- **Category:** Changelog / release-notes tool
- **Primary audience:** Indie SaaS founders and small dev teams
- **Core problem solved:** Release notes are tedious, so they get skipped and users never see progress.
- **Key features (top 3):** auto-drafts from commits; hosted changelog page; subscriber emails
- **Pricing model:** Free tier, Pro $12/mo
- **Main alternatives:** Beamer, Headway, writing by hand
- **Voice & tone:** Plain, dry, developer-friendly
- **Tech stack (if software):** TBD
_Updated: 2026-12-28_
MD
mkdir -p .atomic/artifacts
cat > .atomic/artifacts/icp.md <<'MD'
# ICP
## Segment
- Who: solo founders of indie SaaS products who ship weekly
## Pains (customer's words)
1. "I shipped a ton and nobody noticed."
2. "Writing release notes is the last thing I want to do."
3. "I already wrote commit messages, why write it twice?"
## Triggers (why now)
1. A user asks "is this still maintained?"
2. A big release lands to silence
## Desired outcome
Every ship becomes a visible update with near-zero writing.
## Objections
1. "My commit messages are messy."
2. "I can keep a CHANGELOG.md by hand."
## Not now (other segments)
- Agencies
## Evidence vs. assumption
- Evidence: best customers and churn from user. Rest assumed.
MD
cat > notewave-notes.md <<'MD'
# Notewave research notes
- 2024-03: launched (Product Hunt listing dated 2024-03-12)
- 2024-08: homepage headline changed from "Changelogs for teams" to "Ship notes your users read" (web archive snapshots 2024-07-30 and 2024-08-20)
- 2025-01: pricing moved from $9/mo to $19/mo with a free tier added (archived pricing pages 2024-12-15 and 2025-01-20)
- 2025-05: announced an in-app widget (their blog post dated 2025-05-06)
- 2025-09: TechNews reported a $3M seed round (article dated 2025-09-18)
MD
cat > notewave-traffic.csv <<'MD'
month,visits
2024-10,8000
2024-12,9000
2025-02,9500
2025-04,10000
2025-06,24000
2025-08,26000
MD
