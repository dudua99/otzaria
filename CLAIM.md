claim: 2026-12-31T09:30Z
worker: 00-C
what: flaky31
wip: wip/fix-flaky31 15f5714f5
instructions: WORKER.md + FIX.md + notes/dec31.md section flaky31
done so far:
- holder found: <dataRoot>/logs/errors.txt, written by LibraryBloc catch (ErrorLogFile.appendInBackground, isolate) after the injected catalog error in test 2; the drain continuation lives in the testWidgets fake zone and never completes (tearDownAll flushPending waits full timeout on dev, deterministic)
- commit 1 tearDownAll check fails on dev (10s), commit 2 flushErrorLog helper; passes 3/3 on Linux
- twin scan: 89 files with temp data root + testWidgets, instrumented drain: only this test leaves a stuck drain
- Windows probe run 52941537502 (30 copies -j 4): before 120/120 pass (no repro in 30), after 120/120 pass
next: running test/navigation -j 1 branch vs base (cd ../base and repo; flutter test -j 1 test/navigation/), then prbody
done: prbody/flaky31-fix 3d918f9d6 (branch test/flaky-3112 @ 15f5714f5) 2026-12-31T10:02:13Z
