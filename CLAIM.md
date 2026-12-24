claim: fix-p24-reader
worker: 99-U8
started: 2026-12-24T04:49:30Z
instructions: WORKER.md + notes/round24.md + notes/p24-reader.md
next: read notes, scout
heartbeat: 2026-12-24T04:54:49Z
done so far: flutter 3.50.1 in ~/flutter; real DB v44 (seforim-schema7, sha ok) in /tmp/db/seforim.db (download: release v44-20261218123905 seforim-schema7.db.zst.part-000/001)
next: probe test counting bloc emits + DB statements on open/scroll/keyboard/tab switch with real DB
heartbeat: 2026-12-24T05:07:07Z
finding: TextBookBloc.isContentWindowSufficient ignores book edges: range starting at 0 lacks start margin when window start in 1..59; no totalLines → last ~320 lines of every book and every step in books <380 lines (5208/8372 books) re-read DB on each visible change. Probe (real v44 DB, uncommitted test/perf/p24_reader_probe_test.dart, LD_LIBRARY_PATH with libzstd symlinked as libzstandard_linux_plugin.so): Ruth 200 scroll steps = 598 range reads with all 90 lines loaded; Esther 590; Genesis from line 1180: 339; Genesis 0..: 108.
next: fix isContentWindowSufficient with totalLines + count test
heartbeat: 2026-12-24T05:14:47Z
wip: wip/fix-p24-reader ce11624c3 (2 commits on upstream/dev ce68e5272: test bad31376b, fix ce11624c3); branch perf/content-window-edges-p24-reader
done so far: count test fails on dev (21/21 reads) passes on branch (0/0); no new conflicts vs PRs 7939 7528 6319 6220 3036
running: /tmp/runprobe.sh (real DB probe 5 runs x 4 configs, dev vs branch)
next: related tests branch vs base (test/text_book), BODY/VERDICT, prbody/p24-reader-fix
done: prbody/p24-reader-fix 31b052be3 (branch perf/content-window-edges-p24-reader @ ce11624c3) 2026-12-24T05:38:50Z
