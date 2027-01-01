claim: smoke0101 by worker 00-B at 2027-01-01T13:13:11Z
instructions: WORKER.md + notes/jan01.md section smoke0101
plan: list our PRs merged into dev since 30.12, one real-app action each (Xvfb), errors.txt check, TABLE.tsv
wip: wip/fix-smoke0101 (not yet)
next: setup flutter + list merges
heartbeat: 2027-01-01T13:15:14Z
done so far:
- 68 merged PRs of dudua99 since 30.12 listed (git log --first-parent upstream/dev)
- env setup running (Flutter 3.50.1, apt, WPE 2.48.7, lunar libs, libjpeg62 per SHOTS.md + shots8590 REPORT); library v44 downloaded
next: integration_test/smoke0101_test.dart (find-ref queries via buildFindRefRepository, library search, open book, title bar, errors.txt), build linux, run
heartbeat: 2027-01-01T13:21:13Z
wip: wip/fix-smoke0101 d63240cab11f5c1edb2b99dbb5b54a10ba979718 (integration_test/smoke0101_test.dart)
env notes: libdav1d6 is under pool/universe/d/dav1d on old-releases (not main); zstd must be installed before decompressing the DB
next: flutter build linux --debug running; then Xvfb + flutter test integration_test/smoke0101_test.dart -d linux --dart-define=OUT=/tmp/smoke/out
done: prbody/smoke0101-fix 9b23f08fa (READY, 15/15 PASS, no fault; wip/fix-smoke0101 69a0be270) 2027-01-01T13:35:27Z
