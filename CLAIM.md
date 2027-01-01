claim: re7372
worker: 00-B
started: 2027-01-01T18:13:04Z
what: cherry-pick the two own commits of feat/report-missing-link-7372 @ 55393a38d on dev 8bd2d6a126 -> feat/report-missing-link-7372-v2, real shots, prbody/re7372-fix
instructions: WORKER.md + FIX.md + notes/jan01.md section re7372
2027-01-01T18:20:51Z progress: wip: wip/fix-re7372 2408d7abe = 2 cherry-picks on dev 8bd2d6a12 (only conflict: settings_catalogs.g.dart, regenerated from arb). analyze clean on touched dirs.
next: related tests branch vs dev, format/ui_lint, merge-tree vs open PRs, real shots (notes/linuxshots/SHOTS.md) to qa-shots/7372-real3, prbody/re7372-fix
2027-01-01T18:32:48Z progress: wip/fix-re7372 08e75b7f0. Found on dev: ed261f0a7 casts targetBook (null for missing link) -> dialog crashed; 7de35c5b3 renamed link buttons + generic Sefaria notice. Fixed in 08e75b7f0 (+ service test f6ee2bf5b for old server). Env: /work/setup.sh done (WPE, lunar libs, library v44 at ~/.local/share/otzaria/books).
running: related tests (110 files) branch /tmp/branch_tests2.log and base /home/user/base /tmp/base_tests.log
next: counts, fail-on-base, format/ui_lint/merge-tree, real shots with harness from prbody/7372w-fix:REPORT-shots.md, prbody/re7372-fix
2027-01-01T18:48:00Z progress: tests branch 1629 pass/32 skip/1 fail (test/support/issue6516_notes_marker_fixture.dart, no main) vs base 1615/32/1 same; new tests fail to compile on dev; format/analyze/ui_lint clean; merge-tree vs dev clean, no new conflict vs 62 open PRs.
running: real shots BEFORE on /home/user/base (bash /work/shots.sh /home/user/base before; Xvfb :99) then AFTER (bash /work/shots.sh /home/user/otzaria after). Harness = REPORT-shots.md of prbody/7372w-fix.
2027-01-01T19:04:09Z done: prbody/re7372-fix c4c008151 (branch feat/report-missing-link-7372-v2 08e75b7f0, shots qa-shots/re7372-real 9ce03505d)
