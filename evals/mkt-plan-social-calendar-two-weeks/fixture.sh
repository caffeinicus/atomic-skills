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
cat > .atomic/artifacts/content-pillars.md <<'MD'
# Content pillars: ShipLog
- **Platforms:** X — indie founders share progress there · LinkedIn — small-team leads · **Skip:** TikTok — audience not there
- **Accounts:** founder account — all pillars
- **Cadence:** X 3/week, LinkedIn 2/week

## Pillars
### Pillar 1: Shipping in public — 40%
- **Serves:** "I shipped a ton and nobody noticed."
- **Formats:** post, thread, build in public
### Pillar 2: Writing less, communicating more — 35%
- **Serves:** "Writing release notes is the last thing I want to do."
- **Formats:** post, carousel
### Pillar 3: ShipLog in practice — 25%
- **Serves:** "I already wrote commit messages, why write it twice?"
- **Formats:** post, short video
MD
