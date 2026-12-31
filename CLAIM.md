claim: qa-speed40 2026-12-31T23:41:48Z worker 00-B
instructions: QA.md + notes/dec31.md speed39/speed40 + notes/round29.md perf29 + prbody/speed40-fix
wip: wip/qa-speed40 (not yet)
next: read prbody/speed40-fix, fetch perf/inbook-3112
heartbeat: 2026-12-31T23:46:06Z
wip: wip/qa-speed40 (QA test commit on top of 236722638)
done so far:
- read diff; traced every _settings change: always followed by a search that replaces result objects (fresh TextSearchResult), so options outside the key cannot go stale
- QA test text_book_search_rows_cache_invalidation_test.dart: font/settings, hidden nikud, textScaler, highlight revision each rebuild; mutation: removing each key part makes it fail
- author test fails on dev (4 builds vs 0), passes on branch
next: related tests (30 files, /tmp list) branch vs base, analyze/format/ui_lint, merge-tree, push QA commit to perf/inbook-3112, prbody/speed40-qa
done: prbody/speed40-qa 8e9009e86 (perf/inbook-3112 @ 56715d778) 2026-12-31T23:54:53Z
