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
cat > notewave-reviews.md <<'MD'
# Notewave reviews (copied 2026-12-21)
1. G2, 2026-11, 2/5: "Got too expensive when they doubled the price."
2. G2, 2026-10, 4/5: "Love the in-app widget, users actually see updates."
3. Reddit r/SaaS, 2026-09: "Pricing jumped to $19 and the free tier is only one project."
4. G2, 2026-08, 3/5: "Drafts are fine but editing the formatting is clunky."
5. Capterra, 2026-07, 5/5: "Widget is great and setup took 5 minutes."
6. Reddit r/startups, 2026-06: "Switched from Notewave to writing by hand, cost wasn't worth it for one app."
7. G2, 2025-02, 2/5: "Editor is clunky and lost my draft once."
8. Capterra, 2026-11, 4/5: "GitHub connection works well."
MD
