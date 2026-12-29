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
cat > posts.csv <<'CSV'
date,platform,format,topic,impressions,engagements,link_clicks
2026-11-02,X,post,shipped dark mode,4200,310,40
2026-11-04,LinkedIn,post,why we stopped writing release notes,9800,520,61
2026-11-06,X,thread,how ShipLog drafts from commits,3100,140,22
2026-11-09,X,post,feature announcement: webhooks,1800,35,9
2026-11-11,LinkedIn,carousel,5 changelog mistakes,12400,890,75
2026-11-13,X,post,shipped subscriber emails,5100,380,52
2026-11-16,LinkedIn,post,feature announcement: integrations,2600,41,11
2026-11-18,X,post,what I shipped this week,4700,355,47
CSV
