claim: fix-load-launch
start: 2026-12-27T05:42Z by worker 00-C
instructions: notes/load27.md (section load-launch) + notes/round24.md + notes/btn.md
wip: wip/fix-load-launch 1a88894 (probe/: local ledger instrumentation, never committed)
done so far:
- env: tool/perf_probe/setup_linux_probe_env.sh done; library v44 + index in /root/.cache/otzaria-real-library; flutter 3.50.1 /home/user/flutter
- worktree /home/user/ll on upstream/dev 5d32e38bf, branch perf/launch-loads-load-launch (no commits yet)
- probe: sqlite3 3.9.3 pub-cache patched (every statement of every isolate -> LEDGER_DIR/sql-*.tsv), app ledger (timers zone, http findProxy, bloc observer, DbReadWorker request timing, REVEAL mark)
- seed: test/_ledger_seed_test.dart (local) -> 15 text + 2 pdf + search tab tabs_json
- prior work NOT to redo: p24-startup (session read twice), btn-launch/btn-launch2 (nav buttons), p24-firstsearch
- BEFORE ledger: runs n1-n3 normal, w1-w2 weak (cgroup v1 40% + raster out of quota), s1 strace. Summaries in wip runs/.
- FIX branch perf/launch-loads-load-launch @ 030d99254 (2 commits on upstream/dev 5d32e38bf): reader asks ShamorZachorDataProvider.ensureCatalogBookIds (tree without TOC) instead of ensureLoaded (517 stmts, 36,701 TOC rows, 233-362 ms SQL normal / 770-1431 ms weak, all before reveal).
- equality: test/_ledger_sz_equality_test.dart (local) on v44: 8372 books x 3 tracked sets identical membership; full 355-617 ms vs light 42-51 ms.
- tests: toolbar_overflow new test fails on dev (Expected 0 Actual 1), passes on branch; provider test passes.
next: after-build running (flutter build linux --profile --no-pub --dart-define=SENTRY_DSN=), then run_ledger.sh after-n1..3 normal + after-w1..2 weak; compare; related suites base vs branch; analyze/format/ui_lint; merge-tree vs open PRs; LOADS.tsv + BODY/VERDICT -> prbody/load-launch-fix.
