---
name: mkt-write-social-posts
description: "When the user wants social post copy: 'write a LinkedIn post', 'tweet about this', 'turn this blog post into a thread', 'carousel about…', 'write this week's posts'. Writes platform-native posts, threads or carousel slides from a topic, the calendar or a source. Not for video scripts (see mkt-draft-short-video-script) or posts from git commits (see mkt-write-build-in-public-post)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (optional), content-pillars (optional), social-calendar (optional)"
  outputs: "social-posts"
---

# Write social posts

**Job:** Write ready-to-post copy for each requested post, native to its platform.

## Inputs

- `product`: `.atomic/context/product.md`, for facts and voice. If missing, tell the caller to run
  `ctx-capture-product`.
- `icp` (optional): `.atomic/artifacts/icp.md`, for the buyer's words.
- `content-pillars` (optional): to keep posts on a pillar.
- `social-calendar` (optional): write the slots for the period the user names.
- **What to write:** from the request: topics, platforms, or a source (blog post, talk, notes) to
  repurpose. If none of these and no calendar, ask once.

## Procedure

1. **List the posts** to write: one per topic and platform, or one per calendar slot.
2. **Find the one idea** in each post. One post, one point. Repurposed sources yield several posts,
   each with its own point, not one summary.
3. **Write the first line to earn the second.** A specific claim, number, contrast or question from the
   buyer's world. Write three options and keep the best.
4. **Write for the platform** using [references/platforms.md](references/platforms.md): length, line
   breaks, links, thread and carousel shapes.
5. **Write like a person.** Concrete over clever; short sentences; the product's voice. Avoid engagement
   bait ("Agree?"), stacked hashtags, filler openers and stock phrases.
6. **Evidence rule:** numbers, customer stories and quotes come from the inputs or the user. Never
   invent a story or stat; use `[NEEDS: …]`.
7. **End with one call to action** when the post has a goal (reply, click, follow); otherwise none.
8. **Count characters** for X posts and each thread part; nothing over the platform limit.

## Output

`.atomic/artifacts/social-posts.md`

```markdown
# Social posts
_Source: <topic, calendar dates, or source title>_

## 1. <Platform> · <format> · <pillar or topic>
_Hook options: 1) … 2) … 3) … → using <n>_

<post text, exactly as it should be published>

_<N> characters · CTA: <action or none>_

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] One entry per requested post, labelled with platform and format
- [ ] Every X post and thread part is within the character limit, with its count shown
- [ ] Each post makes one point and has three hook options considered
- [ ] No invented stats, stories or quotes
