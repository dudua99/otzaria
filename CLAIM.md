claim: fix-p24-leaks
worker: 99-U9 (session 06:03Z)
started: 2026-12-24T06:29:19Z
instructions: WORKER.md + notes/round24.md + notes/p24-leaks.md
wip: wip/fix-p24-leaks (none yet)
next: read notes, scout
heartbeat 2026-12-24T06:30:24Z: step 1 running: full test/ with LeakTesting.enable() (notDisposed, creation stacks) via local uncommitted change in test/flutter_test_config.dart (reporter writes leaks yaml to /tmp/w/leaks). Re-run: add LeakTesting.enable(); settings.withTrackedAll().withCreationStackTrace().withIgnored(allNotGCed:true); collectedLeaksReporter dumps leaks.toYaml; flutter test -j 4 test.
next: parse yaml: group by class + first package:otzaria/ frame; classify a/b/c
heartbeat: 2026-12-24T06:45:27Z (loop)
heartbeat: 2026-12-24T07:00:29Z (loop)
heartbeat: 2026-12-24T07:15:31Z (loop)
heartbeat: 2026-12-24T07:30:34Z (loop)
done: prbody/p24-leaks-fix dbe4b6fc3 (READY, branch perf/tikkun-export-teardown-p24-leaks @ 3f70d015e)
