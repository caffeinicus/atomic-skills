#!/bin/bash
set -e
mkdir -p skills/release-manager
cat > skills/release-manager/SKILL.md <<'MD'
---
name: release-manager
description: "Handles releases: reviews merged changes, writes the changelog, bumps the version, drafts the announcement email and posts to Slack."
---

# Release manager

## Step 1: Review changes
Run `git log <last-tag>..HEAD`. Group commits into features, fixes and breaking changes.
Flag any commit without a conventional prefix.

## Step 2: Write the changelog
Add a section to CHANGELOG.md with the new version and today's date.
List features, fixes and breaking changes as bullets, newest first.

## Step 3: Bump the version
If there are breaking changes bump major, if features bump minor, otherwise patch.
Update package.json and create a git tag.

## Step 4: Draft the announcement email
Write a customer email: subject line, a two-sentence summary, the top three features
with one benefit each, and a link to the changelog. Use a friendly, plain tone.

## Step 5: Post to Slack
Write a short internal message for #releases with the version, the highlights and any
breaking changes support should know about.

## Checklist
- Changelog updated
- Version bumped and tagged
- Email drafted
- Slack message posted
MD
mkdir -p skills/write-tweet
cat > skills/write-tweet/SKILL.md <<'MD'
---
name: write-tweet
description: "When the user wants a tweet or short social post announcing something."
---

# Write tweet

Write one post under 280 characters with a hook, one benefit and a link.

## Output
Print the post.
MD
mkdir -p skills/social-posts
cat > skills/social-posts/SKILL.md <<'MD'
---
name: social-posts
description: "When the user wants social posts for a launch or announcement, for Twitter/X, LinkedIn or Mastodon."
---

# Social posts

Write one post per network: a tweet under 280 characters, a LinkedIn post, a Mastodon post.

## Output
Print the posts.
MD
mkdir -p skills/meeting-summary
cat > skills/meeting-summary/SKILL.md <<'MD'
---
name: meeting-summary
description: "When the user wants a summary of meeting notes: decisions, action items with owners, open questions."
---

# Meeting summary

**Job:** Summarize one meeting.

## Procedure
1. Pull out decisions, action items and open questions.

## Output
`meeting-summary.md`

## Done when
- Every action item has an owner or says unassigned
MD
