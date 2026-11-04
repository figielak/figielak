---
id: 02-05
title: Show static indicators on the Homelab card
type: code
status: approved    # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-01"]
decisions: []       # phase-local, e.g. [D-03]
scope: ["src/components/tiles/ExperimentTile.astro", "src/lib/dev-log.ts", "src/i18n/pl.json", "src/i18n/en.json"]
---
## Goal
Give the Homelab card three small indicators for Docker, Tailscale and Backup, using documented facts and no server status, and keep the link to the project details.

## Read first
- src/components/tiles/ExperimentTile.astro:19-39 (markup)
- src/lib/dev-log.ts:4-8 (EditorialEntry)
- src/lib/dev-log.ts:31-35 (experiment)
- src/content/projects/homelab.mdx:15-25 (documented facts)
- src/components/ui/Icon.astro:58-82 (shield, box, database icons)

## Files
- src/lib/dev-log.ts (modify)
- src/components/tiles/ExperimentTile.astro (modify)
- src/i18n/pl.json (modify)
- src/i18n/en.json (modify)

## Constraints
- Static copy only: no live data, status dots, green, percentages or uptime. No fetch and no use of /api/homelab/*.
- Facts come from homelab.mdx: Docker = services in containers; Tailscale = no open ports; Backup = restic backups.
- Indicators are not links: the whole Tile already links to /projects/homelab, and nesting links is invalid.
- Interface icons stay in the text colour; only the card label icon uses the accent.
- No hosts, IPs or service addresses in a public repo. Tokens only, PL/EN only.
- Do not add a test framework; use temporary browser checks kept outside the work tree.

## Tests (write first)
- PL and EN pages render exactly three indicators in a list, with translated text.
- The card contains one link, to the localized project details page.
- The page makes no new network request for this card.
- At 390 px the indicators fit with no horizontal overflow.

## Steps
- src/lib/dev-log.ts: add an optional indicators list (icon, name, TranslationKey) to EditorialEntry and fill it for experiment.
- src/i18n/pl.json, src/i18n/en.json: add one short key per indicator; shorten devLog.experiment.body if it repeats them.
- src/components/tiles/ExperimentTile.astro: render the indicators as a ul of inset cells, in three columns on a wide card and stacked in a narrow one.
- Check the card at the four Dev Log widths in both languages.

## Acceptance
- [ ] all listed tests pass
- [ ] `npm run build` → exit 0
- [ ] The card says nothing about the current state of the server.

## Result
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
