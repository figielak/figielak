---
id: 02-02
title: Add recent repositories to the GitHub data
type: code
status: done        # draft | approved | in-progress | done | blocked | reverted
critical: false
effort: normal      # normal | hard
depends: ["02-01"]
decisions: []       # phase-local, e.g. [D-03]
scope: ["src/lib/server/github.ts", "src/lib/mocks/github.ts"]
---
## Goal
Extend the GitHub data with the three most recently pushed public repositories, mock first, without changing any existing field of /api/github.

## Read first
- src/lib/server/github.ts:12-25 (QUERY)
- src/lib/server/github.ts:34-47 (Response)
- src/lib/server/github.ts:83-109 (fetchGithub)
- src/lib/mocks/github.ts:10-33 (Github type, GITHUB_PLACEHOLDER)
- src/lib/mocks/github.ts:54-81 (mockGithub, mockQuietGithub)

## Files
- src/lib/mocks/github.ts (modify)
- src/lib/server/github.ts (modify)

## Constraints
- The change is additive: existing /api/github fields and the terminal clients keep working.
- Public, non-fork, owned repositories only (the existing connection arguments); no private data and no new token scope.
- Do not add a test framework; use temporary native Node assertions kept outside the work tree.
- No new dependency.

## Tests (write first)
- toRecentRepos keeps order and maps name, url, language and pushedAt.
- A repository with no primaryLanguage maps to language: null.
- An empty node list returns an empty array.
- More than three nodes are cut to three.
- mockGithub has three repositories; GITHUB_PLACEHOLDER and mockQuietGithub have none.

## Steps
- src/lib/mocks/github.ts: add recentRepos ({ name, url, language: string | null, pushedAt: string }[]) to the type, the placeholder and the mock.
- src/lib/server/github.ts: on the existing repositories connection request first: 3, orderBy PUSHED_AT DESC and nodes { name url pushedAt primaryLanguage { name } }.
- src/lib/server/github.ts: add an exported pure toRecentRepos helper and return its result from fetchGithub.
- Run the temporary assertions and the build.

## Acceptance
- [x] all listed tests pass
- [x] `npm run build` → exit 0
- [x] In dev without a token, /api/github serves the mock with recentRepos and every earlier field unchanged.

## Result
Added additive recentRepos (name, url, language, pushedAt; up to three, newest push first) to the Github type, placeholder, mock and the GraphQL query, through the exported pure toRecentRepos helper.
Tests: 5 temporary native assertions (esbuild-bundled, outside the work tree), RED on the missing helper, then green. Build exit 0.
Dev mock serves recentRepos via mockGithub().data; earlier fields untouched, terminal gh command still reads the same fields.
Deviations: none
<!-- filled by do: 3–5 lines (audit: ≤ 10, findings + proposed follow-ups)
     last line always: "Deviations: none" or "Deviations: path — why" -->
