---
id: 02-06
title: Replace the commit error with a current-stage block
type: code
status: approved    # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-01"]
decisions: []       # phase-local, e.g. [D-03]
scope: ["src/components/tiles/CurrentWorkTile.astro", "src/i18n/pl.json", "src/i18n/en.json"]
---
## Goal
Show the hand-written current task as a small "current stage" block, and drop the commit section instead of showing "Brak danych" when GitHub has no answer.

## Read first
- src/components/tiles/CurrentWorkTile.astro:44-72 (markup)
- src/components/tiles/CurrentWorkTile.astro:73-92 (live callback)
- src/components/tiles/CurrentWorkTile.astro:105-137 (commit styles)
- src/lib/dev-log.ts:22-29 (currentWork)
- src/scripts/live.ts:60-65 (error state)

## Files
- src/components/tiles/CurrentWorkTile.astro (modify)
- src/i18n/pl.json (modify)
- src/i18n/en.json (modify)

## Constraints
- The stage comes from the existing hand-written devLog.currentWork.task; it does not read .telos or any new source.
- Telos stays the dominant card with its current title, summary, tags and code button.
- Owner answer: the commit section may collapse only on error (02-01); loading, ok and stale keep a fixed size.
- Tokens only, PL/EN only, AA contrast. Do not add a test framework; use temporary browser checks outside the work tree.

## Tests (write first)
- The stage block with its label is visible in PL and EN in every state.
- With /api/github failing, no "Brak danych" appears and the commit section is gone from the accessibility tree.
- With data, the latest commit and its time render as before.
- An ok response with lastCommit null hides the commit section.
- Loading, ok and stale keep the same card height at each checked width.

## Steps
- src/i18n/pl.json, src/i18n/en.json: add devLog.currentWork.stage and remove the "W toku:" / "In progress:" prefix from the task text.
- src/components/tiles/CurrentWorkTile.astro: render the task in an inset block with a mono label in place of the plain paragraph.
- src/components/tiles/CurrentWorkTile.astro: hide .commit with :has(.live-body[data-live="error"]).
- src/components/tiles/CurrentWorkTile.astro: in the live callback, set .commit hidden when lastCommit is null.

## Acceptance
- [ ] all listed tests pass
- [ ] `npm run build` → exit 0
- [ ] Neither language shows "Brak danych" or "No data" on this card.

## Result
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
