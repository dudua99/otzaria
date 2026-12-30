claim fix-split29join
started: 2026-12-29T22:44:47Z
worker: 99-U1
instructions: FIX.md/QA.md + notes/new29d.md section split29join
next: read spec
heartbeat: 2026-12-29T22:45:24Z
wip: refactor/split-join-2912 18507b5e1
done so far: cherry-picked a,b,c,d,e,f (55 commits, no conflicts, all dudua99) onto upstream/dev bcaafd11b.
next: split_check, merge-tree open PRs, analyze/format/ui_lint, full suite shards branch vs dev, TABLE.tsv, BODY.
heartbeat: 2026-12-29T22:48:39Z
done so far: split_check whole range MISSING 440 = sum of the 6 branches (2+79+37+57+256+9), each part same patch-id as its source branch; names gone = only private renames already listed by the parts. merge-tree vs 71 open PRs + our fix branches: no new conflict. flutter analyze clean, format clean (69 files), ui_lint exit 0.
running: full flutter test, branch (/home/user/otzaria) and dev (/tmp/w/base worktree), 'flutter test -j 2 --reporter expanded' (re-run the same to reproduce).
next: compare counts/failures, TABLE.tsv (join of the 6 tables), BODY/VERDICT.
heartbeat: 2026-12-29T23:03:41Z (loop, full suite running)
heartbeat: 2026-12-29T23:18:44Z (loop, full suite running)
heartbeat: 2026-12-29T23:27:51Z
done so far: smoke run (Xvfb, worktree /tmp/w/join @ 18507b5e1): 0 FLUTTER ERROR across calendar, shamor zachor, 2 dictionaries, ברכות fixed+regular, שמות, settings, search. No new package imported in lib. TABLE.tsv built (60 rows, new SHAs).
running: full suites (branch + dev) ~1/3 done.
next: compare failures, push prbody/split29join-fix.
heartbeat: 2026-12-29T23:33:47Z (loop, full suite running)
heartbeat: 2026-12-29T23:48:49Z (loop, full suite running)
heartbeat: 2026-12-30T00:03:51Z (loop, full suite running)
heartbeat: 2026-12-30T00:18:53Z (loop, full suite running)
heartbeat: 2026-12-30T00:33:55Z (loop, full suite running)
heartbeat: 2026-12-30T00:48:58Z (loop, full suite running)
done: prbody/split29join-fix 6fe305e (branch refactor/split-join-2912 @ 18507b5e1) 2026-12-30T01:02:10Z
