# Atomic Skills

**Optimize your skills to make them more reusable and cheaper.**

Single-responsibility skills for marketing, sales, social, paid ads and development workflows. Each skill does one job, declares
its inputs and its one output artifact, and hands off through files in `.atomic/`. The `orchestrate` skill
reads `catalog.json` and chains them toward a goal.

```
ctx-capture-product ─► product ─► mkt-define-icp ─► icp ─► mkt-write-headlines ─► headlines
                                              icp ─► mkt-write-objection-responses ─► objection-responses ─► mkt-draft-sales-deck ─► sales-deck
deal notes ─► mkt-summarize-win-loss ─► win-loss ─► mkt-write-objection-responses
product + icp ─► mkt-plan-content-pillars ─► content-pillars ─► mkt-plan-social-calendar ─► social-calendar ─► mkt-write-social-posts ─► social-posts
product + icp ─► mkt-plan-ad-channels ─► ad-channel-plan ─► mkt-plan-ad-campaign ─► ad-campaign-plan ─► mkt-write-ad-copy ─► ad-copy ─► mkt-draft-ad-visual-brief ─► ad-visual-brief
dev-scan-diff-risks ─► diff-risks ─► dev-write-commit-message ─► commit-message
atomic-scan-skill-library ─► skill-library-report
atomic-score-skill-atomicity ─► skill-atomicity-score ─► atomic-plan-skill-split ─► skill-split-plan ─► atomic-draft-skill-set ─► skill-drafts
```

## Atomize your own skills

Big skills load everything on every run and are hard to reuse. These skills find them, break them into
single-responsibility pieces, and check the result. Ask in plain words; each writes one file to
`.atomic/artifacts/` and changes nothing else, so you review every step.

| Ask | Skill | You get |
|-----|-------|---------|
| "audit my skills folder" | `atomic-scan-skill-library` | every skill rated ok / warn / split, overlaps, broken links, what to fix first |
| "how atomic is this skill?" | `atomic-score-skill-atomicity` | a 0-100 score with evidence and fixes; rerun after a split to show the gain |
| "this skill does too much, split it" | `atomic-plan-skill-split` | the smaller skills to create, their inputs, outputs, triggers and chain |
| "draft the new skills" | `atomic-draft-skill-set` | every new SKILL.md, ready to review and copy into `skills/` |
| "why isn't my skill firing?" | `atomic-review-skill-description` | test prompts, sibling clashes and a rewritten description |

Or ask for the whole thing ("atomize my skills library") and `orchestrate` chains them.

## Sales enablement

Every sales asset as its own skill, all reading the same `product` and `icp` so reps hear one story.
None of them invents proof: missing numbers, quotes, prices and names come back as `[NEEDS: …]`.

| Ask | Skill | You get |
|-----|-------|---------|
| "what do we say when they object?" | `mkt-write-objection-responses` | a 20-second answer, proof and follow-up question per objection |
| "how do we beat X?" | `mkt-write-battle-card` | a fair one-page card: where they win, where we win, questions to ask |
| "something my champion can forward" | `mkt-write-one-pager` | a ~250-word leave-behind for the person who signs off |
| "slides for first calls" | `mkt-draft-sales-deck` | a slide-by-slide outline with claim headlines and speaker notes |
| "what should I show on the demo?" | `mkt-draft-demo-script` | up to three timed, pain-based scenes with clicks and lines |
| "write a proposal for Acme" | `mkt-draft-proposal` | scope, outcomes, timeline, investment and next steps for one deal |
| "why are we losing deals?" | `mkt-summarize-win-loss` | themes with counts and quotes, each routed to the skill that fixes it |

## Social

Plan what to post, write it for each platform, and learn from the results. Posts never invent stats or
stories, and build-in-public posts keep customer names and security details out.

| Ask | Skill | You get |
|-----|-------|---------|
| "what should we post about?" | `mkt-plan-content-pillars` | 3-5 pillars tied to buyer pains, platforms to use and skip, a cadence you can keep |
| "plan my posts for the next two weeks" | `mkt-plan-social-calendar` | dated slots by platform, pillar, format and topic |
| "write a LinkedIn post about…" | `mkt-write-social-posts` | platform-native posts, threads or carousels with hook options and character counts |
| "script a 30-second TikTok" | `mkt-draft-short-video-script` | a timed script with a 3-second hook, on-screen text, shots and caption |
| "post about what I shipped this week" | `mkt-write-build-in-public-post` | posts from your git log, scrubbed of secrets and customer names |
| "what's working on social?" | `mkt-review-social-performance` | what to keep, stop and test next, from your analytics export |

## Paid ads

Decide whether ads are worth it, build the campaign, write ads to each platform's limits, and judge the
results. Missing numbers are never estimated: unknown lifetime value is `[NEEDS]`, missing metrics are `MISSING`.

| Ask | Skill | You get |
|-----|-------|---------|
| "should we run ads, and where?" | `mkt-plan-ad-channels` | run now or not yet, break-even CPA, budget split, a first test with kill and scale thresholds |
| "set up our Google Ads campaign" | `mkt-plan-ad-campaign` | campaigns, ad groups, targeting, conversion event, negatives, naming, launch checklist |
| "write Meta ads with a few angles" | `mkt-write-ad-copy` | 3-5 angles with hypotheses, two variants each, every field within its limit |
| "Google search ad for 'changelog tool'" | `mkt-write-google-rsa` | 15 headlines ≤30 characters, 4 descriptions ≤90, display paths, pins with reasons |
| "brief the ad images for my designer" | `mkt-draft-ad-visual-brief` | one brief per angle: sizes, layout, safe zones, overlay text, image prompt |
| "which campaigns should I kill?" | `mkt-review-ad-performance` | scale, keep, kill, fix or too early per row, CPA diagnosed through the funnel |

## Install (Claude Code)

```
/plugin marketplace add caffeinicus/atomic-skills
/plugin install atomic-skills@atomic-skills
```

## Add a skill

See [AGENTS.md](AGENTS.md) for the contract, then:

```bash
node scripts/validate.mjs && node scripts/build-catalog.mjs
```

## License

[MIT](LICENSE) © caffeinicus · [caffeinicus.com](https://caffeinicus.com)
