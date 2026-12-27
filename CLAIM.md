claim qa-8327 2026-12-27T13:00:04Z by worker 00-G: independent QA of prbody/8327-fix (fix/toc-filter-heading-chain-8327 @ c390dc332) per QA.md
instructions: QA.md
next: read QA.md, fetch branch, review + tests
heartbeat: 2026-12-27T13:14:01Z
done so far: test fails on dev (Actual: []), passes on branch 8/8; analyze/format clean; ui_lint no new; merge-tree vs 62 open PRs no new conflict; own edge cases OK
running: related tests (11 files) branch + base, logs /tmp/rel_*.log (container-only), re-run: flutter test -j 1 $(grep -rlE "toc_filter.dart|toc_navigator_screen.dart" test)
next: counts -> BODY with "Refs #8327" (reporter example שו"ע כא, ב still not reachable: SA TOC has one level) -> prbody/8327-qa
done: prbody/8327-qa 16b81bbd1 (2026-12-27T13:14:56Z) READY, Refs #8327
