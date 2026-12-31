# audit31a — part a of the old-issues audit (57 issues)

Base: upstream/dev aa70ad07f (31.12 00:14Z). Data: search API (title, body, labels, milestone, comment count, who commented since 27.12), prbody/* results, QUEUE.md, code on dev.

## Closing list (FIXED, all verified on dev)
- #8420, #8393 — already closed COMPLETED 31.12 07:03Z.
- #8412 — PR #8461 merged (7dbddcb0f). Refs, so still open.
- #8401 — PR #8438 merged (13677248f).
- #8403 — PR #8439 merged (4ac591320).
- #8418, #8375 — PR #8480 merged (dialog no longer rebuilds background books); close if no new hang report from a build ≥ aa70ad07f.
- #8399 — SeforimLibrary PR #338 merged 29.12; closes with library v45.
- #8404 — part 1 fixed by cfbf567d6 (#6583); part 2 is a new setting.
- Partial / diagnostics only: #8429 (PR #8444, sync part left), #8458 (PR #8464 diag), #8537 (PR #8548 diag).
- #8521 — fixed in the engine (SeforimSearchEngine 8b85a3c2, PR #107), but the app pin is still a4748615 (v0.3.5): needs a pin bump.

## The one new find
- #8526 is a regression of our #7033 fix: e11ed7601 showed the wide name pill only when there is more than one workspace; ypl's 5acf9a271 (28.12) removed that check. A ~3-line fix once a maintainer says it was not deliberate (question in the table).

## Rows the coordinator must read (maintainer comments since our WAIT, text not readable here)
#8526 (Nathaniel-260), #8489 (Nathaniel-260), #8467 (Y-PLONI, Nathaniel-260), #8532 (Y-PLONI), #8542 (2 comments), #8565 (shishkoM).

## No FIX NOW
No issue in part a is a real bug that needs no decision and has no ready branch: every bug with a known cause is either merged, data, or needs a maintainer choice (#8554 0.9.99: what a narrow twin-tab shows; #8559: highlight scope under 'any order').

TABLE.tsv: number, title, class, proof, next step. WAIT-MAINT rows have one Hebrew a/b question and our recommendation.
