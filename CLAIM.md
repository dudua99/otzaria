claim: qa-speed36
worker: 00-C
time: 2026-12-31T22:30:46Z
instructions: QA.md + notes/dec31.md speed31/speed35 + notes/round29.md perf29 rules; prbody/speed36-fix
plan: independent QA of perf/side-3112 @ 51377b8ee
next: review diff, tests fail on base, break attempts
update: 2026-12-31T22:43:45Z
found: branch makes an existing dev hole more frequent (first lines of a book without links after a jump back; random walk 30 seeds: dev 8 seeds/~26 holes, branch 12/~58). Root: window start clamped to 0 vs 120-line threshold in _isLinksWindowSufficient.
pushed to perf/side-3112: test + 1-line fix (210be76c61); sweep after fix: 0 holes, reads 1583 (branch 1562, dev 1823)
running: related tests test/text_book + test/services/target_line_links_service_test.dart branch (/home/user/q36) vs dev (/home/user/base) -> /root/m/rel-*.txt
next: compare counts, merge-tree, analyze/ui_lint, prbody/speed36-qa
heartbeat: 2026-12-31T22:50:28Z (related tests running)
heartbeat: 2026-12-31T23:00:30Z (related tests running)
done: prbody/speed36-qa 8968c4ae95 (READY, perf/side-3112 @ 210be76c6)
