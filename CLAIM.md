claim qa-7783c by worker 99-U8 at 2026-12-22T13:38:28Z
instructions: QA.md + notes/7783q.md + prbody/7783c-fix
wip: wip/qa-7783c (none yet)
next: read prbody/7783c-fix, measure optimize cost
heartbeat: 2026-12-22T13:49:37Z
done so far: v41 DB+index in ~/.local/share/otzaria/books + /opt/dl/idx/index (8 segs); flutter 3.50.1 /opt/flutter; libgtk-3-dev needed for flutter test; engine 7.6.2 optimize/select_level_to_compact read
running: harness test/perf/qa7783_test.dart (MODE=daily|build|opt|optkill) -> /opt/dl/qa-*.log
next: daily 30x1 book, then 9/12/20/42-seg optimize cost (4 and 2 cores), search during optimize, kill during optimize
heartbeat: 2026-12-22T14:01:01Z
done so far: cost measured (logs /opt/dl/qa-*.log, harness test/perf/qa7783_test.dart -> will push to wip/qa-7783c): daily 1 book x30: optimize max 382ms <=4.7MB big seg never rewritten; 9/12/20/42 segs: 0.3/1.4/4.3/19.5s, 0/35/104/575MB written, +2/40/108/294MB RSS; 2 cores same; search during optimize WAITS the whole optimize; kill -9 mid-optimize -> index intact, rerun OK
next: fail-on-base, suites test/indexing + test/search branch vs base, analyze/format/ui_lint, merge-tree, BODY
heartbeat: 2026-12-22T14:09:50Z running suites /opt/dl/suites.sh (branch then base); wip/qa-7783c f3eb3cc has harness+logs; BODY draft ready
done: prbody/7783c-qa 15736c05832700a71118b7676ea49b4b904ea4c0 (READY, Refs) 2026-12-22T14:25:55Z
