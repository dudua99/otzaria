claim qa-speed91
start: 2027-01-01T22:23:25Z
worker: 00-B
instructions: QA.md + notes/jan01.md section speed91 + notes/round29.md perf rules
wip: -
done so far: -
next: setup flutter, checkout perf/lifecycle-0101 @ d8729fed7
heartbeat: 2027-01-01T22:34:19Z
done so far: flutter 3.50.4 + rustup 1.99.0 + libgtk-3-dev; new test fails on dev d568bacbf (2 failed, Expected 0 Actual 10), passes on branch; gestures 27/27.
running: flutter test -j 1 test/pdf_book test/tabs test/navigation on branch (log /tmp/suite-br.log) and base
next: compare counts; review AppLifecycleListener assert risk in other tests; merge-tree vs open PRs; write prbody/speed91-qa
heartbeat: 2027-01-01T22:49:35Z (loop)
heartbeat: 2027-01-01T23:04:37Z (loop)
done: prbody/speed91-qa c0da05328 (2027-01-01T23:07:47Z)
