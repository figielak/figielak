---
id: 02-07
title: Verify the refreshed Dev Log end to end
type: audit
status: approved    # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-03", "02-04", "02-05", "02-06"]
decisions: []       # phase-local, e.g. [D-03]
scope: [".telos/"]
---
## Goal
Check the finished Dev Log on the production build in both languages, with working and failing APIs, and report anything that does not meet the phase goal.

## Read first
- docs/koncept.md §3.4 (updated card contract)
- docs/design.md §4 (grid and verification sizes)
- docs/security.md §Zasady (public data limits)
- .telos/ROADMAP.md (phase done-when)

## Files
- none

## Constraints
- Audit only: report defects as proposed follow-ups and do not change application code.
- Use the build (npm run preview or node dist/server/entry.mjs), not dev; widths 1280×720, 1440×900, 800 px and 390 px.
- Keep screenshots and intercept scripts outside the work tree; no personal data in anything committed.

## Steps
- Render /dashboard and /en/dashboard with mocked successful API answers at all four widths; check overflow, clipping, order and the two grid tracks on mobile.
- Repeat with /api/github and /api/waka failing, one at a time and together; check the compact variants and that no large empty area remains.
- Check reduced motion, keyboard order and AA contrast of the new elements.
- Confirm /dashboard/private still requires the gate and looks unchanged, and that the /dev gallery stays out of production.
- Review the phase diff for hosts, IPs, secrets and personal data (docs/security.md).

## Acceptance
- [ ] `npm run build` → exit 0
- [ ] All done-when points of the phase were checked and each has a verdict in Result.
- [ ] Any defect is listed as a proposed follow-up.

## Result
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
