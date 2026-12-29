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
cat > .atomic/artifacts/competitor-gap.md <<'MD'
# Competitor gap: ShipLog vs Notewave
_Research used: competitor-reviews, competitor-funnel_

## Their weakness, our strength
| Finding | Buyer cares | Evidence |
|---------|-------------|----------|
| Notewave raised price to $19; ShipLog Pro is $12 | high | competitor-reviews (3 complaints, observed) |
| Notewave editor called clunky | medium | competitor-reviews (2, partly recent) |

## Their strength, our gap
| Finding | Buyer cares | Evidence | Close or avoid? |
|---------|-------------|----------|-----------------|
| In-app widget users love | high | competitor-reviews (2) | close |
| Comparison pages vs every rival | medium | competitor-content | close |

## Both strong
- Fast GitHub setup

## Both weak
- Nobody serves mobile app release notes well

## Unknowns
- [NEEDS: ShipLog churn reasons]
MD
