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
cat > deals.md <<'MD'
# Closed deals, Q4
1. Lumen (solo SaaS) — WON. "Setup took two minutes and the first changelog wrote itself."
2. Gridly (3-person team) — LOST to Beamer. "Beamer had in-app widgets, we needed that."
3. Tallybook (solo) — WON. "I was going to write notes by hand and never did."
4. Northpage (agency, 40 people) — LOST. "Too expensive per seat for our clients." Rep note: they never set it up in the trial.
5. Pipewell (2-person team) — LOST to Beamer. "Needed the widget inside our app."
6. Quillstack (solo) — WON. "Commit messages were messy but the draft was still usable."
MD
