claim: qa-load-links2
time: 2026-12-27T08:03:28Z
worker: 00-A
plan: independent QA of prbody/load-links2-fix (perf/links-opening-single-read-load-links2 @ eeeb3d7e9) per QA.md + notes/round24.md; output prbody/load-links2-qa
instructions: QA.md + notes/round24.md + prbody/load-links2-fix BODY/VERDICT
wip: wip/qa-load-links2 (none yet)
next: read QA.md, BODY.md, diff
update 2026-12-27T08:07:51Z:
done so far: diff read (text_book_bloc.dart:2033 gate on _openingCommentatorsReady), Flutter 3.50.1 in /opt/flutter, pub get ok
next: fail-on-base (worktree ../base upstream/dev 5d32e38bf), own tests: restored tab with explicit commentators + scroll during pending list; suites test/text_book + test/tzurat_hadaf
update 2026-12-27T08:18:52Z:
wip: wip/qa-load-links2 5f9b153c6 (also pushed to perf/links-opening-single-read-load-links2)
done so far:
- fail-on-base: opening_links_single_read_test fails on dev [[], [c]], passes on branch
- QA finding: restored tab with saved commentators + far scroll while the list loads -> branch eeeb3d7e9 delays the window read until the list resolves (dev 235ms, branch 488ms in own test). Fixed in 5f9b153c6 (gate only when !hasExplicitCommentators); new test 5aed281c4 fails on eeeb3d7e9, passes on dev and 5f9b153c6
running: suites (test/text_book test/tzurat_hadaf + 49 other files importing text_book_bloc, -j 1) /tmp/runsuite.sh on /home/user/otzaria (5f9b153c6) and /home/user/base (dev 5d32e38bf)
next: suite counts, analyze/format/ui_lint, merge-tree vs open PRs, QA.md item 8 answers, BODY/VERDICT
heartbeat: 2026-12-27T08:32:00Z — suites still running (base ~2480 tests in); done also: analyze/format/ui_lint clean at 5f9b153c6, merge-tree dev clean, no new conflict vs PRs touching text_book_bloc (7939 7528 3036 8213 8253; 6319/6220 conflict on dev too); explicit-empty/explicit/fresh variants: 1 read each (dev fresh 2)
done: prbody/load-links2-qa adc38fb2c (READY; branch perf/links-opening-single-read-load-links2 @ 5f9b153c6) 2026-12-27T08:53:28Z
done: prbody/load-links2-qa 6e15d2c (supplement: queue row 3 cases + merge with #8317) 2026-12-27T08:56:08Z
