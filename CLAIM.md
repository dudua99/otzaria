claim 8168
started: 2026-12-25T07:41:44Z
worker: 00-W6
instructions: FIX.md + notes for 8168
wip: wip/fix-8168 (not yet pushed)
done so far:
- read notes/in/8168.md, round24.md, btn.md; prior research prbody/7777-fix, 7777z-fix, btn-reader*
- setup started: Flutter 3.50.1, setup_linux_probe_env.sh, fetch_real_library.sh (v44 db)
next: find what recentBookOpens measures; measure open of "בבא בתרא" as text cold vs warm in the real app (probe) and a Dart harness on v44 read-only
heartbeat: 2026-12-25T07:43:01Z
heartbeat: 2026-12-25T08:03:04Z (loop)
progress 2026-12-25T08:08:56Z:
- wip/fix-8168 has scenario + local probe diff + warm numbers
- warm (normal, v44, bloc durationMs like recentBookOpens): בבא בתרא 85-170 ms, phases content 14-75, toc 14-36, anchorLines 20-102
- cold page cache (drop_caches, launch wait 0): בבא בתרא 147-273 ms
- running: slow-disk (blkio 150 iops / 30 MB/s on the app) cold runs with per-phase read_bytes: /home/user/ap/run3.log
next: per-phase IO under slow disk -> decide if a step reads far too much cold; else NOT READY (cannot reproduce 2.6 s; recentBookOpens records phases only on a stall)
heartbeat: 2026-12-25T08:18:06Z (loop)
done: prbody/8168-fix 1c76b11a6 (NOT READY, MAINTAINER DECISION + NEEDS REPORT) 0.000000Tdone: prbody/8168-fix 1c76b11a6 (NOT READY, MAINTAINER DECISION + NEEDS REPORT) 2026-12-25T08:31:53Z
wip: wip/fix-8168 bf72423
