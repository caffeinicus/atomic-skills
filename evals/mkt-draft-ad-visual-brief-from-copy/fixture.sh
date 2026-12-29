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
cat > .atomic/artifacts/ad-copy.md <<'MD'
# Ad copy: Meta
_For: indie SaaS founders_

### Angle 1: Shipped to silence
- **Hypothesis:** If we lead with the pain of shipping unnoticed, founders will click more than with a feature lead, measured by CTR.
#### Variant A
| Field | Text | Chars |
|-------|------|-------|
| Primary text | You shipped 12 things last month. Your users noticed none of them. | 66 |
| Headline | Every ship, seen | 16 |
| CTA button | Learn more | 10 |

### Angle 2: Never write release notes again
- **Hypothesis:** If we lead with zero writing, founders will sign up more than with the pain angle, measured by cost per signup.
#### Variant A
| Field | Text | Chars |
|-------|------|-------|
| Primary text | Your commits already say what changed. ShipLog turns them into release notes. | 77 |
| Headline | Release notes, written for you | 30 |
| CTA button | Sign up | 7 |

### Angle 3: Is this still maintained?
- **Hypothesis:** If we lead with the trigger question, founders will click more than with the outcome angle, measured by CTR.
#### Variant A
| Field | Text | Chars |
|-------|------|-------|
| Primary text | "Is this still maintained?" A public changelog answers before anyone asks. | 74 |
| Headline | Show you're shipping | 20 |
| CTA button | Learn more | 10 |
MD
