---
name: mkt-draft-ad-visual-brief
description: "When the user wants the images for their ads planned: 'ad creative brief', 'what should the ad images look like', 'brief for my designer', 'image prompts for these ads'. Drafts one visual brief per ad angle with sizes, layout, overlay text and an image-generation prompt. Briefs only, no images. Needs ad copy; to write it see mkt-write-ad-copy."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "ad-copy (required), product (optional)"
  outputs: "ad-visual-brief"
---

# Draft ad visual brief

**Job:** Brief the visual for each ad angle so a designer or image tool can produce it.

## Inputs

- `ad-copy`: `.atomic/artifacts/ad-copy.md`. If missing, tell the caller to run `mkt-write-ad-copy` first.
  Never brief visuals for ads that don't exist yet.
- `product` (optional): `.atomic/context/product.md`, for voice and what the product looks like.
- **Brand assets:** colours, fonts, logo rules, screenshots the user shares. Otherwise `[NEEDS: brand colours]`.

## Procedure

1. **One brief per angle** in the ad copy, matched to its platform.
2. **Pick the concept:** what the viewer sees in the first second, tied to the angle (the pain moment,
   the result, a before-and-after, the product in use, a person's face, a bold statement).
3. **Sizes for the platform:** e.g. Meta and Instagram feed 1:1 (1080×1080) and 4:5 (1080×1350), stories
   and reels 9:16 (1080×1920), LinkedIn 1.91:1 (1200×627) or 1:1. List only what the platform uses.
4. **Layout:** focal point, where the overlay text sits, logo placement, and the safe zone: keep text out
   of the top and bottom ~14% on 9:16 where the interface covers it.
5. **Overlay text:** at most about seven words, never repeating the primary text word for word; readable
   on a phone.
6. **Write an image-generation prompt** per brief: subject, setting, style, lighting, composition,
   aspect ratio. Say not to render text in the image; text is added in design.
7. **Avoid:** stock-photo clichés, fake screenshots of features that don't exist, real people's likeness
   without permission, and before-and-after claims the ad policy forbids.

## Output

`.atomic/artifacts/ad-visual-brief.md`

```markdown
# Ad visual briefs: <platform>

## Angle 1: <angle> — <variant it pairs with>
- **Concept:** <what the viewer sees in the first second>
- **Sizes:** <ratio (pixels)>, …
- **Layout:** <focal point · text position · logo · safe zone>
- **Overlay text:** "<at most ~7 words>"
- **Style:** <colours, type, photo vs illustration vs screenshot>
- **Prompt:** <image-generation prompt, with aspect ratio, no text in image>

## Gaps
- [NEEDS: …]
```

## Done when

- [ ] One brief per angle in the ad copy
- [ ] Every brief lists sizes for its platform and a layout with text placement
- [ ] Overlay text is at most about seven words
- [ ] Every brief has an image prompt that excludes rendered text
