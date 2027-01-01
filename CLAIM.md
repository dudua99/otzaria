claim: smoke0101d (worker 00-E) 2027-01-01T21:47:13Z
instructions: WORKER.md + notes/jan01.md section smoke0101d (like smoke0101c)
plan: real Linux app on dev (d568bacbfc or newer), shortcuts of #8679: record, clear, taken shortcut, reset, restart, shortcuts work, pre-#8679 saved shortcuts, English; errors.txt empty
wip: wip/fix-smoke0101d
next: read prbody/smoke0101c-fix + SHOTS.md, build linux app
2027-01-01T21:52:32Z progress:
- env: Flutter 3.50.4, WPE 2.48.7 (sha aba3c899) + lunar icu72/avif15/dav1d6 + libjpeg62 built, apt per SHOTS.md, library v45-20261229144852 schema8 (sha ok) in ~/.local/share/otzaria/books; app worktree /tmp/w/app at dev d568bacbf
- plan phases (separate app starts, same data root): A seed pre-#8679 storage (direct key + central 'shortcuts' map, '' clear); B legacy shown+works, record / taken (cancel + move here) / clear via UI; C restart: all persist+work, reset all via UI; D restart: defaults persist, English UI record+conflict
running: flutter build linux --debug (warm-up)
next: write integration_test/smoke0101d_test.dart, push to wip/fix-smoke0101d, run phases
heartbeat: 2027-01-01T22:07:52Z (loop)
done: prbody/smoke0101d-fix 42342e7 (2027-01-01T22:10:17Z) READY, no fault
heartbeat: 2027-01-01T22:22:55Z (loop)
heartbeat: 2027-01-01T22:37:57Z (loop)
