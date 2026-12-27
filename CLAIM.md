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
