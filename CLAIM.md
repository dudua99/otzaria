claim: 2026-12-31T09:30Z
worker: 00-C
what: flaky31
wip: wip/fix-flaky31 15f5714f5
instructions: WORKER.md + FIX.md + notes/dec31.md section flaky31
done so far:
- holder found: <dataRoot>/logs/errors.txt, written by LibraryBloc catch (ErrorLogFile.appendInBackground, isolate) after the injected catalog error in test 2; the drain continuation lives in the testWidgets fake zone and never completes (tearDownAll flushPending waits full timeout on dev, deterministic)
- commit 1 tearDownAll check fails on dev (10s), commit 2 flushErrorLog helper; passes 3/3 on Linux
next: twins scan (tests that leave a stuck ErrorLogFile drain), Windows 30x verification in a tmp/ branch
