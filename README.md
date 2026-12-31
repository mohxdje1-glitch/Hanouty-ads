# HANOUTY Ads Studio

A standalone, code-first advertising production workspace for the HANOUTY brand.

## Brand

- Official name: **HANOUTY - حانوتي**
- Arabic slogan: **محلك. بين يديك**
- English slogan: **Your shop. Under your hand**
- Visual identity: premium green and white; dark scenes may use black with restrained neon-green accents.
- Product: an offline-first cashier/POS app for grocery and retail shops.

## What this repository is

This repository contains advertising-production assets, film projects, documentation, and helper scripts. It is separate from the HANOUTY Android application repository. Do not place Android application source code here or modify the original app as part of advertising work.

The intended film workflow uses Bloodshot as a code-first film studio. Bloodshot is not treated as an automatic prompt-to-video generator: projects must be authored using the actual language, APIs, and capabilities supported by the installed Bloodshot version.

## Repository layout

- `assets/` — approved brand assets, product captures, audio, and other media.
- `docs/` — brand and production guidance.
- `films/` — individual film projects.
- `scripts/` — environment and workflow helpers.
- `exports/` — local rendered deliverables (not committed by default).

## Production principles

1. Confirm the brief, audience, platform, duration, and aspect ratio.
2. Build a clear hook, story, shot plan, and call to action.
3. Verify that all supplied logos, screenshots, and product details are authentic and approved.
4. Use cinematic motion design, 3D, sound design, and music only where they support the story.
5. Keep Arabic copy accurate and right-to-left; add final Arabic typography in a tool that reliably supports RTL when necessary.
6. Do not invent app screens, product capabilities, prices, testimonials, or performance claims.
7. Do not publish content, contact customers, or spend money without the owner's explicit approval.

## Getting started

Install and verify Bloodshot using its official instructions:
https://github.com/anomalyco/bloodshot

Check the repository documentation and examples for the exact Bloodshot version installed before writing a film project. Do not assume APIs from another version.

Clone this repository:

```bash
git clone https://github.com/mohxdje1-glitch/Hanouty-ads.git
cd Hanouty-ads
```

Review `docs/brand-guide.md` and `docs/production-workflow.md` before starting a production.

## Example project workflow

Create a dedicated folder under `films/` for a campaign, record its brief and shot plan, add only approved source assets under `assets/`, then author and render the film using the installed Bloodshot toolchain. Keep final exports local unless the owner explicitly approves committing or publishing them.

## Configuration

No secrets or credentials belong in this repository. Keep local toolchain settings and generated media out of Git unless there is a clear, approved reason to version them.

## License

No license has been specified for this repository yet. All rights remain with their respective owners.
