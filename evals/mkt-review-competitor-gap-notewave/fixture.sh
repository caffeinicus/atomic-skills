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
cat > .atomic/artifacts/competitor-reviews.md <<'MD'
# Competitor reviews: Notewave
- **Reviews:** 8 · **Sources:** G2, Capterra, Reddit · **Period:** 2025-02 to 2026-11 · **Confidence:** low

## Complaints
| Theme | Count | Recent? | Quote |
|-------|-------|---------|-------|
| Price too high since the increase | 3 | yes | "Got too expensive when they doubled the price." |
| Clunky editor | 2 | partly | "Drafts are fine but editing the formatting is clunky." |

## Praise
| Theme | Count | Recent? | Quote |
|-------|-------|---------|-------|
| In-app widget | 2 | yes | "Love the in-app widget, users actually see updates." |
| Fast setup with GitHub | 2 | yes | "GitHub connection works well." |
MD
cat > .atomic/artifacts/competitor-funnel.md <<'MD'
# Competitor funnel: Notewave
| Stage | What they see | Promise | Friction | Hook | Evidence |
|-------|---------------|---------|----------|------|----------|
| Signup | email, then connect GitHub | first draft in minutes | 2 steps | auto draft from commits | observed 2026-12-20 |
| Pricing | free 1 project, $19/mo | unlimited projects | upgrade at 2nd project | — | observed 2026-12-20 |
MD
