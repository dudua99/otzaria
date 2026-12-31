claim speed31b
start: 2026-12-31T13:52:56Z
worker: 00-F
instructions: WORKER.md + notes/dec31.md sections speed31 + speed31b + notes/round29.md perf29 rules
wip: wip/fix-speed31b (pushed with the scenario)
done so far:
- dev measured normal 3 runs + weak 1 run: wip/fix-speed31b speed31b/data (library open ~380 ms, back ~120, filter typing, find-ref, book open ~470, close tab ~110; rebuild breakdown in dev-normal-r1-builds.txt). Tab close rebuilds = width change (needed). Book open: lines built ~3x (content/links/book passes kept as full rebuild by 35b83aeb4 on purpose).
- read prior scouts of this scope: btn-library, btn-findref, btn-tabs, btn-tabs2, p24-findref, perf29-find, perf30-first2, speed31 (all: nothing / below bar except library single-click 300 ms double-tap = MAINTAINER DECISION, and find-ref _matchBook 5%)
- env: setup_linux_probe_env.sh done, flutter 3.50.1 at /home/user/flutter, library v44 fetch_real_library.sh --with-index running
- scenario speed31b_test.dart (library open/back/filter letter-by-letter, find-ref letter-by-letter short+long, book open from library row, close tab 15 / 3) in wip
next: find-ref lead: long query result arrives ~1.7 s after last letter (short ~0.55 s); running speed31b_findref_test.dart (paste 7 queries) with local timing prints [S31B] in find_ref_bloc + find_ref_db_isolate (/home/user/work/run3.sh). Then decide: fix at cause or report.
heartbeat: 2026-12-31T13:57:52Z
heartbeat: 2026-12-31T14:13:43Z (loop, build+probe running: /home/user/work/run1.sh)
heartbeat: 2026-12-31T14:36:45Z
done: prbody/speed31b-fix ec06d7f0fcbaf21618f59e0ce88c8993a8074854 (REPORT ONLY, no app branch; data wip/fix-speed31b @ fde96ba6a) 2026-12-31T15:03:15Z
