---
name: mkt-write-build-in-public-post
description: "When the user wants to share what they shipped: 'build in public post', 'post about what I shipped this week', 'turn my commits into an update'. Reads recent git history, picks the story users care about, and writes posts without leaking secrets, customer names or internal details. Never commits or pushes. Not for release notes or posts on other topics (see mkt-write-social-posts)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (optional)"
  outputs: "build-in-public-post"
  live: "git log"
---

# Write build-in-public post

**Job:** Turn recent commits into a post about what shipped and why it matters.

## Inputs

- **Commits:** `git log --since="<period>" --no-merges --format="%h %ad %s" --date=short`. Default period:
  the last 7 days, or what the user says. If there are no commits in the period, say so and stop.
- `product` (optional): `.atomic/context/product.md`, for voice and who the users are.
- **Platforms:** from the request. Default: one X post and one LinkedIn post.

## Procedure

1. **Read the commits** and, when a subject is unclear, that commit's changed file names
   (`git show --stat <hash>`). Read nothing else.
2. **Sort what changed** into: user-visible features or fixes, behind-the-scenes work, and noise
   (typos, dependency bumps, formatting). Drop the noise.
3. **Pick the story.** Lead with one user-visible change and what it lets users do. Add a lesson or
   behind-the-scenes detail only if it is interesting to the reader, not just to the builder.
4. **Scrub before writing.** Leave out anything that names a customer, person, email, internal system,
   security fix detail, key, token, or unreleased plan. List each item you left out under Withheld.
5. **Write the posts** in the builder's first person and the product's voice: what shipped, why it
   matters to users, and optionally what's next. One idea per post; X posts within 280 characters.
6. **No invented metrics.** Mention numbers only if they appear in the commits or the user gives them.
7. Read-only on the repo: do not commit, tag, push or edit files.

## Output

`.atomic/artifacts/build-in-public-post.md`

```markdown
# Build in public: <period>
- **Commits read:** <N> (<first date> to <last date>)
- **Story:** <the change, in one line>

## Shipped
- <user-visible change> (<hashes>)

## X
<post> 
_<N> characters_

## LinkedIn
<post>

## Withheld
- <what was left out and why, or "nothing">
```

## Done when

- [ ] Every post leads with one user-visible change from the commits
- [ ] No customer, person, secret or security detail appears in any post
- [ ] Withheld lists what was scrubbed
- [ ] X posts are within 280 characters; no files changed, nothing committed
