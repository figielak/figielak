---
id: 02-01
title: Update the Dev Log contract for the refreshed cards
type: doc
status: done        # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: []
decisions: []       # phase-local, e.g. [D-03]
scope: ["docs/koncept.md", "docs/design.md", "docs/decisions.md", "CLAUDE.md", ".telos/PROJECT.md"]
---
## Goal
Record the owner's decisions for the refreshed Dev Log cards before any code changes, so the docs stay the source of truth. This lifts the current bans on GitHub stats and WakaTime daily bars and adds the error-only exception to the fixed tile size.

## Read first
- docs/koncept.md §3.4 (public cards table and layout)
- docs/design.md §4 (Dev Log grid and fixed live sizes)
- docs/design.md §6 (live tile states)
- docs/decisions.md §Podjęte (dated table, newest row 2026-11-04)
- CLAUDE.md §Zasady (live tile rule)

## Files
- docs/koncept.md (modify)
- docs/design.md (modify)
- docs/decisions.md (modify)
- CLAUDE.md (modify)
- .telos/PROJECT.md (modify)

## Constraints
- Owner answers: GitHub is a low full-width ×6 strip; stats are contributions, public repositories and streak; only the error state may shrink, while loading, ok and stale keep a fixed size.
- Desktop areas stay as they are (build×4 + waka×2, github×6, experiment×6); still exactly four cards.
- The error exception covers only the Dev Log GitHub and WakaTime cards and the commit block in current work; other tiles keep the fixed-size rule.
- Daily WakaTime totals are allowed; hourly data stays out because of the existing presence rule in docs/decisions.md.
- Homelab indicators are static documented facts, never server status, dots or telemetry.
- Docs in Polish; no personal data, hosts or IPs in a public repo.

## Steps
- docs/koncept.md §3.4: rewrite the build, waka, github and experiment rows and the sentence about the GitHub strip to match the Constraints.
- docs/design.md §4: replace the GitHub-strip and fixed-size bullets, including the compact error variant and the WakaTime daily-bar palette (neutral bars, today in the accent).
- docs/design.md §6: add the Dev Log error exception next to the "no size change" sentence.
- CLAUDE.md and .telos/PROJECT.md: add the short exception to the live tile rule.
- docs/decisions.md: add a 2026-11-04 row with the decision and the reason (a smaller, more informative page).

## Acceptance
- [x] `npm run build` → exit 0
- [x] koncept.md and design.md no longer ban the GitHub stats and WakaTime daily bars, and they describe the error-only exception.
- [x] decisions.md has a dated row for this change.

## Result
Rewrote the build, waka, github and experiment rows in koncept.md §3.4 and the grid, palette, fixed-size and state rules in design.md §4 and §6. The error-only shrink exception is in CLAUDE.md (via AGENTS.md) and PROJECT.md; decisions.md has a 2026-11-04 row.
GitHub stats (contributions, repositories, streak) and WakaTime daily bars are now allowed; hourly data stays out.
accept: build PASS, two doc items checked by hand.
Deviations: AGENTS.md — CLAUDE.md is a symlink to it, so the CLAUDE.md edit lands there
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
