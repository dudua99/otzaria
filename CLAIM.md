claim: fix-8296s
time: 2026-12-27T04:26:49Z
worker: 00-C
what: refactor/shared-reader-book-title-8296s on current upstream/dev from fix/shared-book-title-8296r @925b9b906 (Refs #8296), real shots, tests
instructions: WORKER.md + FIX.md + QUEUE row 8296s + notes/linuxshots/SHOTS.md
wip: wip/fix-8296s (none yet)
next: setup
- 04:32Z wip: wip/fix-8296s c04135564 (2 commits on upstream/dev 5d32e38bf: shared widget + text reader; PDF uses it + #8296 tests adapted). analyze/format clean on 6 files.
- related suite: /tmp/w/rel.txt (test/pdf_book + importers of text_book_screen/pdf_book_screen/reader_book_title), flutter test -j 1 branch then base worktree /tmp/w/base
next: suite counts; full flutter analyze; ui_lint; merge-tree vs open PRs; real shots per SHOTS.md (library v41 downloading in /tmp/w/lib); BODY/VERDICT
heartbeat: 2026-12-27T04:47:08Z (loop)
- 04:48Z real app builds OK (/tmp/w/shots worktree, harness /tmp/w/shots_8296s_test.dart, runner /tmp/w/runshot.sh <phase>). Run 1 (1280/760): PDF 1280 differs only in title box 275x17+524+61; PDF 760 and text 1280/760 pixel-identical (AE=0). Rerunning with 1800/1280/760.
- no new conflicts vs 40 open PRs; ui_lint exit 0
next: finish shots rerun, suite counts, flutter analyze, push qa-shots/8296s-real, BODY/VERDICT
heartbeat: 2026-12-27T05:02:10Z (loop)
- 05:03Z FINDING from real shots: in PDF the split title Row (mainAxisSize.max) pushed the page counter 28px away from the title (#4945). Test f7ede0a52 (reader_nav_center_test, fails 34px), fix 983c4dcb8 (Row mainAxisSize.min). wip/fix-8296s @983c4dcb8. Re-running AFTER shots on 983c4dcb8; BEFORE run (dev 5d32e38bf) done in /tmp/w/out2.
next: shots compare, suites (old ones ran on c04135564 -> rerun the touched test files on 983c4dcb8), analyze, push qa-shots, BODY/VERDICT
heartbeat: 2026-12-27T05:17:14Z (loop)
done: prbody/8296s-fix eb3d53e5d (READY; branch refactor/shared-reader-book-title-8296s @983c4dcb8; shots qa-shots/8296s-real 2fdf3e4d6, report prbody/8296s-shots f2bbf1469) 2026-12-27T05:29:39Z
