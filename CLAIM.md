claim: fix-speed35
time: 2026-12-31T20:53:15Z
worker: 00-F
instructions: WORKER.md + FIX.md + notes/dec31.md sections speed31 and speed35 + notes/round29.md perf29 rules
plan: measure opening a book (click -> first text) on one core; find avoidable work; branch perf/open-3112
next: read notes, setup flutter

update: 2026-12-31T20:57:32Z
done so far: flutter 3.50.1 at /home/user/flutter; worktree of upstream/dev b4d907044; library v44 downloading via perf/action-probe-btn tool/perf_probe/fetch_real_library.sh; probe env setup running
prior work read: prbody/speed31b-fix (book open 476ms, UI 126ms, lines built 3x, no gain from cache clear), prbody/perf30-first2-fix (first open weak 1050ms, worker warmup rejected)
next: instrument TextBookBloc._onLoadContent phases (RecentBookOpens phases) + DB read count per open, 20 books x 3 ways

update: 2026-12-31T21:00:04Z
done so far: env ready (/opt/otzaria-probe-env.sh), library v44 in ~/.cache/otzaria-real-library; worktree /home/user/dev = upstream/dev b4d907044 + local [S35] prints (db_read_worker request/batched/trackTemporaryRead, recent_book_opens phase/finish) + integration_test/action_probe/speed35_test.dart
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed35_test.dart --cpu normal --runs 1 --warm 1 (profile build ~15-25 min)
next: push scenario+instrumentation to wip/fix-speed35, analyze log: phases + db requests between act and finish
heartbeat: 2026-12-31T21:15:28Z (loop)
heartbeat: 2026-12-31T21:30:32Z (loop)
heartbeat: 2026-12-31T21:45:34Z (loop)

done: prbody/speed35-fix 5a9b4b366 (2026-12-31T22:00:14Z) — NOT READY / REPORT ONLY, data wip/fix-speed35 @ 30a58948c
