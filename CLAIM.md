claim: qa-load-newsearch
time: 2026-12-27T14:59:37Z
worker: 00-G
task: independent QA of prbody/load-newsearch-fix (perf/facet-rerun-load-newsearch @ c0be91f58, alt perf/facet-rerun-on-8342 @ 714fc7e87)
instructions: WORKER.md + QA.md + notes/round24.md + notes/load27.md
wip: wip/qa-load-newsearch (not yet)
next: setup flutter, read branch diff
done so far:
- flutter 3.50.1 at /root/sdk/flutter (apt: libgtk-3-dev for super_native_extensions build); pub get ok
- branch test test/search/search_facet_counts_rerun_test.dart: +3 pass
- review finding candidate: skip ignores a library replacement (DataRepository.library new future) between the two searches; dev re-aggregates with the new catalog
next: fail-on-base check; test for library change; related suites branch vs base
heartbeat: 2026-12-27T15:07:40Z
- base (upstream/dev 2eb9b4caa) test: +1 -2 (fails as expected); branch +3
- REGRESSION found + fixed: catalog replaced (library refresh) with same counts kept the old tree. QA commit on wip/qa-load-newsearch 3b33c8b66: ReplaceFacetCounts.catalog + identical(libraryCacheIdentity) guard; new test 'קטלוג שהוחלף בינתיים' fails on branch head, passes on dev and with the fix
next: test/search full on branch+fix vs base (/home/user/base worktree), merge-tree vs open PRs, then push to perf/facet-rerun-load-newsearch + prbody
heartbeat: 2026-12-27T15:11:12Z
heartbeat: 2026-12-27T15:36:30Z (loop)
- base suite (184 files) +2589 ~5 -2; branch+fix (185) +2593 ~5 -2; same 2 root-only failures (library_index_life_test)
- QA fix PUSHED: perf/facet-rerun-load-newsearch 3b33c8b66, perf/facet-rerun-on-8342 8259fbde1 (alt branch: author's 3 test files +45)
- result QA = READY, BODY.md + VERDICT.md written, but the push of prbody/load-newsearch-qa was refused by the session permission check (auto mode). Files exist only in that session; waits for the owner.
STOP-TAKEOVER: QA finished; only the prbody push is missing (blocked by permission check). Do not redo; owner decides.
2026-12-27T15:46:03Z
