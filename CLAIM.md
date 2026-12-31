claim: fix-speed40
started: 2026-12-31T22:24:02Z (worker 00-F)
what: speed40 perf: in-book search (typing, moving between results, closing) in a 40,000-line book, one core
instructions: FIX.md + notes/round29.md perf29 rules + notes/dec31.md sections speed31, "speed39 / speed40"
wip: wip/fix-speed40 (none yet)
done so far: -
next: read older TABLE.tsv on in-book search, set up flutter 3.50.1 + dev worktree, count builds/DB reads per keystroke
heartbeat: 2026-12-31T22:29:02Z
wip: none yet
done so far: flutter 3.50.1 at /home/user/flutter; worktree /home/user/dev = upstream/dev 0cb9cc1b4, branch perf/inbook-3112 (local). Older work: btn-nav + btn-search2 (merged: reader lines, scan narrowing). Probe test test/probe/speed40_probe_test.dart (40,000 lines, echo bloc, count rebuilt elements/events per letter, next, close). Candidate: SelectSearchResult+HighlightLine = 2 emits per next-result step.
next: run probe on dev, decide
heartbeat: 2026-12-31T22:54:04Z
wip: wip/fix-speed40 236722638 (test fcbeec0ad fails on dev: 4 rows rebuilt in the "searching" frame; fix = row cache keyed per TextSearchResult (Expando) with settings/theme/textScaler/marks/revision/position)
done so far: probe test/probe/speed40_probe_test.dart (local, not committed): per letter dev 38 row builds (2 frames x 19), next-result already lean (2 rows), close 15 elements.
next: probe before/after x3, related tests branch vs dev -j 1, analyze/format/ui_lint, merge-tree open PRs, TABLE/BODY/VERDICT -> prbody/speed40-fix
