claim: qa-load-library3 by worker 00-D at 2026-12-27T08:40:36Z
what: independent QA of prbody/load-library3-fix (perf/writable-dir-cache-load-library3 @ c2f59b6d3) per QA.md + notes/round24.md
instructions: QA.md + notes/round24.md + notes/load27.md + prbody/load-library3-fix BODY/VERDICT
wip: wip/qa-load-library3 (none yet)
next: diff review, fail-on-base, own tests (blocked dir fallback, library move), related suites base vs branch
update 2026-12-27T08:55:50Z 00-D:
wip: wip/qa-load-library3 176328854 (test/qa_tmp/qa_probe_cache_test.dart = own tests, not for the PR)
done so far:
- env: Flutter 3.50.1 /opt/flutter; apt libgtk-3-dev needed for super_native_extensions native build
- fail-on-base: 3 new tests fail on dev 5d32e38bf (5/2/2 probes), pass on c2f59b6d3; the 2 chmod tests fail on both (root)
- own tests: A->B->A move OK, concurrent first calls agree; folder deleted externally after first use -> dev recreates it, branch SqliteException (no in-app flow deletes the current folder; Windows locks it via open user_state.db) = non-blocking note
next: related suites base vs branch (-j 1), analyze/format/ui_lint, merge-tree vs open PRs, prbody/load-library3-qa
heartbeat: 2026-12-27T09:11:07Z (loop 00-D, suites running: /tmp/runsuite.sh)
done: prbody/load-library3-qa 80a4650 (READY, branch head c2f59b6d3 unchanged) 2026-12-27T09:25:27Z
