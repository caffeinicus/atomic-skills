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
cat > .atomic/artifacts/account-research.md <<'MD'
# Account research: Lumen
- **Website:** lumen.dev · **Contact:** Priya Raman, founder (About page)
- **Fit:** qualified — solo-led SaaS shipping weekly · **Tier:** 1

## Signals
| Signal | Date | Source |
|--------|------|--------|
| Public changelog last updated | 2026-07-14 | lumen.dev/changelog |
| 40+ commits this month | 2026-12 | GitHub org |
| "we ship every week and nobody reads our release notes" | 2026-12-18 | Priya's tweet |

## Why now
They ship weekly but their changelog stopped in July, and Priya just said nobody reads their release notes.

## Hooks
1. Your changelog's last entry is from July, but GitHub says you shipped 40+ commits this month.
2. Saw your tweet about nobody reading your release notes.
MD
