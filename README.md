# Atomic Skills

**Optimize your skills to make them more reusable and cheaper.**

Single-responsibility skills for marketing, sales, social, paid ads, outbound, competitor research and development workflows. Each skill does one job, declares
its inputs and its one output artifact, and hands off through files in `.atomic/`. The `orchestrate` skill
reads `catalog.json` and chains them toward a goal.

```
ctx-capture-product ─► product ─► mkt-define-icp ─► icp ─► mkt-write-headlines ─► headlines
                                              icp ─► mkt-write-objection-responses ─► objection-responses ─► mkt-draft-sales-deck ─► sales-deck
deal notes ─► mkt-summarize-win-loss ─► win-loss ─► mkt-write-objection-responses
product + icp ─► mkt-plan-content-pillars ─► content-pillars ─► mkt-plan-social-calendar ─► social-calendar ─► mkt-write-social-posts ─► social-posts
product + icp ─► mkt-plan-ad-channels ─► ad-channel-plan ─► mkt-plan-ad-campaign ─► ad-campaign-plan ─► mkt-write-ad-copy ─► ad-copy ─► mkt-draft-ad-visual-brief ─► ad-visual-brief
icp ─► mkt-define-prospect-signals ─► prospect-signals ─► mkt-research-prospect-account ─► account-research ─► mkt-write-cold-email ─► cold-email ─► mkt-write-follow-up-sequence ─► follow-up-sequence
competitor sources ─► mkt-research-competitor-timeline / -funnel / -signals, mkt-summarize-competitor-reviews / -content ─► mkt-review-competitor-gap ─► competitor-gap ─► mkt-plan-competitive-plays ─► competitive-plays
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

## Cold outbound

Find who to contact and why now, write emails people answer, keep them out of spam, and learn from the
results. Every personalization line traces to a sourced, dated signal; nothing is guessed.

| Ask | Skill | You get |
|-----|-------|---------|
| "who should we reach out to first?" | `mkt-define-prospect-signals` | observable buying signals with sources and strength, disqualifiers, three tiers |
| "research Acme before I email them" | `mkt-research-prospect-account` | a brief where every signal has a date and source, plus why now and hooks |
| "write a cold email to…" | `mkt-write-cold-email` | 2-3 variants under 120 words opening on a real signal, one small ask |
| "write the follow-ups" | `mkt-write-follow-up-sequence` | 3-5 timed steps that each add something new, a closing email, stop rules |
| "set up domains so we don't land in spam" | `mkt-plan-sending-setup` | secondary domains, SPF/DKIM/DMARC, warmup, daily caps, list checks, opt-out |
| "how do I answer this reply?" | `mkt-write-reply-response` | the reply classified, a short answer, and the sequence paused or stopped |
| "how is my outbound doing?" | `mkt-review-outbound-results` | bounce, reply and meeting rates by variant, pause rules, never judged on opens |

## Competitor research

Work out how a competitor grew, how they convert, what they're planning and what their customers think,
then decide what to do about it. Every claim is labelled observed, reported or inferred, with its
source; timing is never presented as cause. One competitor per run.

| Ask | Skill | You get |
|-----|-------|---------|
| "how did X grow?" | `mkt-research-competitor-timeline` | a dated, sourced log of their moves, set against traffic if you have it |
| "walk me through X's funnel" | `mkt-research-competitor-funnel` | each stage from first touch to paid, with friction, hooks, strongest and leakiest stage |
| "what is X investing in?" | `mkt-research-competitor-signals` | themes from job posts and team posts, labelled inferred with confidence |
| "what do people complain about with X?" | `mkt-summarize-competitor-reviews` | counted complaint and praise themes with verbatim quotes, why people switch |
| "what content does X publish?" | `mkt-summarize-competitor-content` | topics, formats, cadence, engines like comparison pages, and what they don't cover |
| "where can we beat X?" | `mkt-review-competitor-gap` | every finding in one of four boxes, weighed by what the buyer cares about |
| "what should we do about X?" | `mkt-plan-competitive-plays` | up to seven ranked plays to counter, copy, avoid or lead, each routed to a skill |

The battle card (`mkt-write-battle-card`) reuses the reviews and gap research when they exist.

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
