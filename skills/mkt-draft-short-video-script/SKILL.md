---
name: mkt-draft-short-video-script
description: "When the user wants a short-form vertical video: 'TikTok script', 'Reel idea', 'YouTube Short', 'a 30-second video about…'. Drafts a 15-60 second script with a 3-second hook, timed beats, on-screen text, shots and caption. Not for live demos (see mkt-draft-demo-script) or text posts (see mkt-write-social-posts)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "product (required), icp (optional), content-pillars (optional)"
  outputs: "short-video-script"
---

# Draft short video script

**Job:** Script one short vertical video that holds attention to the end.

## Inputs

- `product`: `.atomic/context/product.md`. If missing, tell the caller to run `ctx-capture-product`.
- `icp` (optional): for the buyer's words and the problem to open on.
- `content-pillars` (optional): to keep the video on a pillar.
- **Topic, length and platform:** from the request. Default: 30 seconds, TikTok, a topic from the
  strongest ICP pain. Who is on camera (founder, voice-over only, screen recording) if the user says.

## Procedure

1. **One idea.** State the single takeaway in one sentence before writing anything else.
2. **Hook in the first 3 seconds:** a line and a visual that work with the sound off. Write three options
   and pick one. Open on the problem or the result, never on a greeting or logo.
3. **Beats.** Split the rest into timed beats of 3-8 seconds. Each beat: what's said, what's on screen
   (text overlay of a few words), and the shot (face to camera, screen recording, b-roll).
4. **Pay off before the end,** then one call to action at most (follow, comment, link in bio).
5. **Times must add up** to the target length, within ±5 seconds.
6. **Write the caption and on-screen text** in the product's voice; three hashtags at most, only relevant ones.
7. **Shot list:** what to record, so the user can film in one session.
8. **Evidence rule:** no invented numbers or customer stories; mark gaps `[NEEDS: …]`.

## Output

`.atomic/artifacts/short-video-script.md`

```markdown
# Short video: <takeaway>
- **Platform:** <platform> · **Length:** <N>s · **On camera:** <who or screen only>
- **Hook options:** 1) … 2) … 3) … → using <n>

| Time | Say | On screen | Shot |
|------|-----|-----------|------|
| 0-3s | <hook line> | <overlay text> | <shot> |

**Caption:** <caption> <hashtags>

## Shot list
- [ ] <shot>

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] The first row covers 0-3s and is the hook
- [ ] Beat times add up to the target length (±5s)
- [ ] Every beat has on-screen text and a shot
- [ ] At most one call to action and three hashtags
