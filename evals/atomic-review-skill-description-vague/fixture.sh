#!/bin/bash
set -e
mkdir -p skills/headline-helper
cat > skills/headline-helper/SKILL.md <<'MD'
---
name: headline-helper
description: "Helps with marketing stuff."
---

# Headline helper

**Job:** Write 10 headline options for a page, ad or email subject, ranked best first.

## Output
`headlines.md`: a numbered list.

## Done when
- 10 options, ranked
MD
mkdir -p skills/landing-page-copy
cat > skills/landing-page-copy/SKILL.md <<'MD'
---
name: landing-page-copy
description: "When the user wants full landing page copy: hero headline, sections, social proof and call to action."
---

# Landing page copy

Write a complete landing page.

## Output
`landing-page.md`
MD
