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
mkdir -p .atomic/artifacts
cat > .atomic/artifacts/skill-split-plan.md <<'MD'
# Skill split plan: release-manager
- **Source:** skills/release-manager/SKILL.md (38 lines incl. references)
- **Verdict:** split
- **Why:** It reviews changes, writes a changelog, bumps versions and writes two announcements; each is wanted on its own.
- **Load per run:** 38 lines → about 15 lines for the largest new skill

## Proposed skills
### 1. `dev-summarize-release-changes`
- **Job:** Group commits since the last tag into features, fixes and breaking changes.
- **Description:** "When the user wants a summary of what changed since the last release: 'what's in this release', 'group the commits since the last tag'. Not for the changelog file (see dev-write-changelog-entry)."
- **Inputs:** none
- **Output:** `release-changes`
- **Live:** git log
- **Takes from source:** Step 1
### 2. `dev-write-changelog-entry`
- **Job:** Write the CHANGELOG.md section for the new version.
- **Description:** "When the user wants a changelog entry for a release: 'write the changelog', 'update CHANGELOG.md'. Not for customer announcements (see mkt-write-release-email)."
- **Inputs:** release-changes (required)
- **Output:** `changelog-entry`
- **Live:** none
- **Takes from source:** Step 2
### 3. `mkt-write-release-email`
- **Job:** Draft the customer release announcement email.
- **Description:** "When the user wants a customer email announcing a release: 'announce the release to customers', 'release email'. Not for internal team posts (see dev-write-release-slack-post)."
- **Inputs:** release-changes (required)
- **Output:** `release-email`
- **Live:** none
- **Takes from source:** Step 4
### 4. `dev-write-release-slack-post`
- **Job:** Write the internal #releases Slack message.
- **Description:** "When the user wants an internal release note for the team or Slack: 'post the release in #releases', 'tell support what shipped'. Not for customer email (see mkt-write-release-email)."
- **Inputs:** release-changes (required)
- **Output:** `release-slack-post`
- **Live:** none
- **Takes from source:** Step 5

## Chain
`dev-summarize-release-changes` ─► release-changes ─► `dev-write-changelog-entry` / `mkt-write-release-email` / `dev-write-release-slack-post`

## Coverage
| Source section or step | Goes to |
|------------------------|---------|
| Step 1: Review changes | dev-summarize-release-changes |
| Step 2: Write the changelog | dev-write-changelog-entry |
| Step 3: Bump the version | dropped: side effect (edits package.json, tags); see Open questions |
| Step 4: Draft the announcement email | mkt-write-release-email |
| Step 5: Post to Slack | dev-write-release-slack-post |
| Checklist | split across each skill's Done when |

## Open questions
- Version bumping edits files and creates a tag; keep it as a manual step or a future ops skill.
MD
