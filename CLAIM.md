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
