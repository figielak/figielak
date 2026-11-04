---
id: 02-04
title: Add daily bars and an error variant to WakaTime
type: code
status: approved    # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-01", "02-03"]
decisions: []       # phase-local, e.g. [D-03]
scope: ["src/components/tiles/WakaTile.astro", "src/lib/waka.ts", "src/i18n/pl.json", "src/i18n/en.json", "src/pages/dev/[gallery].astro"]
---
## Goal
Add a Monday–Sunday bar chart of coding time above the language share and replace the reserved empty space with a small status when the API never answered.

## Read first
- src/components/tiles/WakaTile.astro:43-90 (markup)
- src/components/tiles/WakaTile.astro:91-139 (live callback)
- src/components/tiles/WakaTile.astro:140-281 (styles and reveal animation)
- src/lib/waka.ts:7-23 (weekBars)
- src/lib/mocks/waka.ts:6-21 (Waka type, placeholder)
- src/lib/server/wakatime.ts:66-71 (days in the payload)
- src/pages/dev/[gallery].astro:96-126 (WakaTime examples)

## Files
- src/components/tiles/WakaTile.astro (modify)
- src/lib/waka.ts (modify)
- src/i18n/pl.json (modify)
- src/i18n/en.json (modify)
- src/pages/dev/[gallery].astro (modify)

## Constraints
- Use the existing days payload and weekBars; /api/waka does not change. Daily totals only, never hours.
- Palette: past bars --text-muted, today --accent, future days --surface-inset (02-01). Keep the existing language colours.
- Owner answer: compact only on error via LiveBody compact (02-03). On desktop the Current work card sets the row height, so the status stays in a same-height card; on tablet and phone the card shrinks.
- Quiet weeks are valid data with an empty chart and existing copy, not an error.
- The chart has a text alternative through waka.weekAria; animate only transform and respect reduced motion.
- Tokens only, PL/EN only. Do not add a test framework; use temporary native assertions and browser checks outside the work tree.

## Tests (write first)
- weekBars returns seven bars with correct states for 1, 5 and 7 days of data.
- weekBars with an empty array or all zeros returns no NaN.
- Gallery ok, stale and loading have equal height at each checked width.
- Gallery error at 390 and 800 px is lower than ok and shows only the status.
- Live callback updates bar heights, states and aria-label the same way as SSR.
- Filtered and empty-week examples keep the existing copy with a valid chart.

## Steps
- src/lib/waka.ts: fix weekBars edge cases if the assertions fail; keep its signature.
- src/components/tiles/WakaTile.astro: render seven bars with narrow weekday labels from Intl.DateTimeFormat in the page language, between the total and the languages.
- src/components/tiles/WakaTile.astro: mirror the bars and aria-label in the live callback, and pass compact to LiveBody.
- src/components/tiles/WakaTile.astro: add styles and a reveal animation for the bars, and adjust the reserved height.
- src/i18n/pl.json, src/i18n/en.json: adjust waka.weekAria only if its wording no longer fits.
- src/pages/dev/[gallery].astro: check that all examples show the new chart; add a seven-day example if none covers it.

## Acceptance
- [ ] all listed tests pass
- [ ] `npm run build` → exit 0
- [ ] The chart and languages fit the ×2 card at 1280×720 and 1440×900 with no clipping, in PL and EN.

## Result
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
