---
id: 02-03
title: Build the compact GitHub strip with an error variant
type: code
status: done        # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-01", "02-02"]
decisions: []       # phase-local, e.g. [D-03]
scope: ["src/components/tiles/GithubTile.astro", "src/components/ui/LiveBody.astro", "src/i18n/pl.json", "src/i18n/en.json", "src/pages/dev/[gallery].astro"]
---
## Goal
Turn the GitHub card into a low strip with stats, the year map and three recent repositories, and collapse it to a small status when the API never answered.

## Read first
- src/components/tiles/GithubTile.astro:35-83 (markup)
- src/components/tiles/GithubTile.astro:84-102 (live callback)
- src/components/tiles/GithubTile.astro:103-190 (layout styles)
- src/components/ui/LiveBody.astro:14-59 (states and error layout)
- src/components/ui/Tile.astro:46-60 (a tile with href renders as a link)
- src/scripts/live.ts:60-65 (error only when no data ever loaded)
- src/pages/dev/[gallery].astro:80-95 (GitHub examples)

## Files
- src/components/ui/LiveBody.astro (modify)
- src/components/tiles/GithubTile.astro (modify)
- src/i18n/pl.json (modify)
- src/i18n/en.json (modify)
- src/pages/dev/[gallery].astro (modify)

## Constraints
- Owner answers: low ×6 strip; contributions as the single .tile-value, public repositories and streak as small mono stats; compact variant only in the error state.
- Remove href from the Tile: repository links cannot nest inside a link. The footer becomes a real link to the profile with ↗.
- LiveBody compact is opt-in; without the prop every other tile and the private panel render exactly as before.
- Loading, ok and stale share one size for a given width; repository rows reserve space for three.
- Tokens only, PL/EN only, two grid tracks on mobile, no horizontal page overflow; reduced motion respected.
- Keep the heatmap palette (--contrib-level-*) and the staleOnly footer. Do not add a test framework; use temporary browser checks kept outside the work tree.

## Tests (write first)
- Gallery ok, stale and loading have equal height at each checked width.
- Gallery error is lower than ok, shows the unavailable status and keeps the profile link.
- Live callback fills the stats, map and rows the same way as SSR.
- A quiet year shows zeros and the no-repositories text, not an error.
- A long repository name is cut with an ellipsis and causes no overflow.
- Fewer than three repositories hide the unused rows and keep the reserved height.
- A payload without recentRepos renders as an empty list.

## Steps
- src/components/ui/LiveBody.astro: add a compact prop that sets data-compact; with data-live=error the content is display: none and the status flows in normal layout.
- src/components/tiles/GithubTile.astro: rebuild the markup into three zones (stats, map with legend, repository list) with container queries; below the wide breakpoint the zones stack.
- src/components/tiles/GithubTile.astro: mirror the stats and repository rows in the live callback, with data.recentRepos ?? [].
- src/components/tiles/GithubTile.astro: style the error state as a slim row with :has(.live-body[data-live="error"]).
- src/i18n/pl.json, src/i18n/en.json: add github.recentRepos and github.noRepos; reuse github.repos and github.streak.
- src/pages/dev/[gallery].astro: add few-repositories and long-name examples.

## Acceptance
- [x] all listed tests pass
- [x] `npm run build` → exit 0
- [x] At 1280×720 the strip is visibly lower than the previous card and shows stats, map and three repositories in PL and EN.
- [x] The private panel does not change.

## Result
GithubTile is now a low strip in three zones (stats with repository count and streak, 53-week map with legend, three recent repositories), laid out by container queries: stacked, then two-up, then one row from 880 px. The tile no longer links as a whole; repository rows and a footer profile link are real links.
LiveBody got an opt-in compact prop: in the error state the content is dropped and only the status line remains (118 px vs 200/318/357 px at 1168/753/343 px wide).
Checks (temporary browser runs on dev, nothing committed): gallery ok, stale, loading, quiet and empty-repo cases share height, long names ellipsise, no horizontal overflow at 1280, 800 and 390 px, PL and EN text; build exit 0.
Deviations: none
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
