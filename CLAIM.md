claim: fix-smoke0101c 2027-01-01T20:21:50Z worker 00-D
instructions: WORKER.md + notes/jan01.md section smoke0101c (+ prbody/smoke0101b-fix, notes/linuxshots/SHOTS.md)
next: read smoke0101b result, build real Linux app on dev 0f5df3b1c4
2027-01-01T20:25:21Z progress:
- wip: wip/fix-smoke0101c 790c83de1 (harness integration_test/smoke0101c_test.dart on dev 0f5df3b1c4)
- env: Flutter 3.50.4, WPE 2.48.7 (sha aba3c899) + lunar icu72/avif15/dav1d6 + libjpeg62, apt per SHOTS.md, library v45-20261229144852 schema8 in ~/.local/share/otzaria/books
- checks: #8678 library tree / find-ref typing / bookmarks / history / 40 tabs; #8621 back to reading wide+narrow book+search; second window; #8673 reset; errors.txt
running: flutter test integration_test/smoke0101c_test.dart -d linux --dart-define=OUT=/tmp/w/out_c (Xvfb :99, he_IL)
next: read /tmp/w/out_c/log.txt, write prbody/smoke0101c-fix (TABLE.tsv, BODY.md, VERDICT.md, log.txt, harness)
heartbeat: 2027-01-01T20:40:23Z (loop, real app smoke run)
done: prbody/smoke0101c-fix 972a847a7 (2027-01-01T20:44:58Z)
