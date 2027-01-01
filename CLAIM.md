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
