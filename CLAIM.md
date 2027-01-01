claim: 2027-01-01T18:22:55Z worker 00-F
will: smoke0101b per notes/jan01.md section smoke0101b (real app Linux Xvfb on dev 8bd2d6a126, Flutter 3.50.4)
instructions: notes/jan01.md smoke0101b + smoke0101 + notes/linuxshots/SHOTS.md
2027-01-01T18:26:16Z progress: env ready (Flutter 3.50.4 /opt/flutter, WPE 2.48.7 sha aba3c899 + lunar libs + libjpeg62, library v45 seforim-schema8 -> ~/.local/share/otzaria/books/seforim.db). worktree /tmp/smoke @ 8bd2d6a12, harness = smoke0101 v4 (69a0be270) adapted. next: adapt harness to smoke0101b checks, build + run
2027-01-01T18:29:18Z progress: wip: wip/fix-smoke0101b ba92fdf30 (harness integration_test/smoke0101b_test.dart). running: source env; flutter test integration_test/smoke0101b_test.dart -d linux --dart-define=OUT=/tmp/smokeout in /tmp/smoke (first build). next: read RESULT lines, write TABLE/BODY/VERDICT
2027-01-01T18:39:58Z heartbeat: run2 done (pdf note, tabs+font, pageShape PASS; errors.txt only env 403 of library update check). run3 with fixed probes
2027-01-01T18:57:42Z heartbeat: run6 all PASS except #8606 below (harness cannot select a verse yet); run7
done: prbody/smoke0101b-fix e74e3b2c2 (READY, no fault)
