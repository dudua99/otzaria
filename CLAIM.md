claim: fix-4394k
worker: 99-U8
time: 2026-12-20T12:23:30Z
instructions: FIX.md + notes/4394k.md
plan: round 6 of PR #7669 — print/PDF letter-only Tur seif tags + mid-paragraph justified gap
wip: wip/fix-4394k (not yet)
next: read notes, fetch branch feat/commentary-marker-spacing-4394f @ ff26065e3
---
2026-12-20T12:33:41Z progress
wip: wip/fix-4394k 0719e4c6e (branch base ff26065e3)
done so far:
- v42 count: tur seif tags 11,128 all in Tur (book 380): 9,948 mid-paragraph, 1,180 paragraph start -> mid fix needed
- root cause of wide gap: hidden "סעיף " keeps a breakable space; Skia justify stretches every breakable space -> gap before letter = word gap + extra stretch
- fix in wip: CSS white-space:nowrap on b.tur-seif (NBSP in render), continuous_reading NBSP inside tur-seif, buildSelectedTextCopy restores space (withTurSeifSpaces), print/PDF letter-only via turSeifLettersOnly at the 4 stripHtml sites in printing_screen
next: write failing tests (gap measurement both paths, copy, print blocks), commit test then fix on feat/commentary-marker-spacing-4394f
---
2026-12-20T12:46:12Z progress
commits on feat/commentary-marker-spacing-4394f: 77d2b0287 (test) c90bbeb30 (fix) pushed (ff)
next: related suites branch vs base (../base4394 = ff26065e3), analyze/format/ui_lint, merge-tree, real shots, BODY/VERDICT/REPLY
