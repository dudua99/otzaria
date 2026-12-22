claim: fix-7789z — worker 99-U7
2026-12-22T16:57:05Z claimed: #7789 per FIX.md + notes/DIG22.md
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/7789.md
wip: wip/fix-7789z (none yet)
next: read notes
2026-12-22T16:59:28Z heartbeat: setting up Flutter 3.50.1 (/root/sdk) + v44 seforim.db (/root/lib44/get.sh). Older result 7789-fix: data-path only, no swap -> no memory-pressure run. NEW here: swap file + cgroup v1 memory limit work in this container.
next: memory-pressure run of open_7789 harness (cgroup 4GB, hog -> ~350MB free, swap), long open/close session, code read of what book-open does that scales with library size / session time
