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
---
2026-12-20T12:52:12Z progress
head feat/commentary-marker-spacing-4394f 312d97d05 (3rd commit avoids conflict with open PR #3036)
running: suites branch vs base (/tmp/claude-0/scr/branch.log, base.log); real shots BEFORE build in worktree /home/user/shots4394 (script /tmp/claude-0/scr/env/shoot.sh, integration_test/shots_4394k_test.dart local only)
next: AFTER shots (checkout 312d97d05 in shots worktree), push qa-shots/4394k-real, BODY/VERDICT/REPLY
heartbeat: 2026-12-20T13:07:15Z (loop)
heartbeat: 2026-12-20T13:22:18Z (loop)
---
done: prbody/4394k-fix da97b0aeca7b7f880e030e1e065cd81c1ca92ea3 (READY; feat/commentary-marker-spacing-4394f @ 312d97d05; shots qa-shots/4394k-real @ 06167ab73) 2026-12-20T13:23:36Z
