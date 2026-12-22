claim: fix-7789z — worker 99-U7
2026-12-22T16:57:05Z claimed: #7789 per FIX.md + notes/DIG22.md
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/7789.md
wip: wip/fix-7789z (none yet)
next: read notes
2026-12-22T16:59:28Z heartbeat: setting up Flutter 3.50.1 (/root/sdk) + v44 seforim.db (/root/lib44/get.sh). Older result 7789-fix: data-path only, no swap -> no memory-pressure run. NEW here: swap file + cgroup v1 memory limit work in this container.
next: memory-pressure run of open_7789 harness (cgroup 4GB, hog -> ~350MB free, swap), long open/close session, code read of what book-open does that scales with library size / session time
2026-12-22T17:06:45Z heartbeat: baseline harness on v44 (test/perf7789/open_7789z_test.dart in /home/user/otzaria, LD_LIBRARY_PATH=/root/zlib -> system libzstd) OK: open 0.59-0.83s, +commentators/links ~40ms. next: same under cgroup v1 memory 4GB + swap 8GB + hog + cpuset 0-1
2026-12-22T17:17:50Z heartbeat: results so far (v44, dor hamelaktim YD 118,905 lines, full open incl commentators+links): no limit 0.59-0.83s; cgroup 4GB+hog3.3/3.7GB (app RSS squeezed to 256-300MB like reporter) 0.7-1.5s; 200 IOPS disk cold 2.7s. running: /root/runcg.sh p37io 4096 3700 30 1 200 (4GB + hog 3.7GB + 200 IOPS HDD-like). logs /root/r_*.log
next: finish p37io, write prbody/7789z-fix
2026-12-22T17:33:07Z done: prbody/7789z-fix b50e6be (NOT READY / NEEDS REPORT; 3 new repro attempts: swap+cgroup, 200 IOPS, thrash)
