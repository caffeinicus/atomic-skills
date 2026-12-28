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
