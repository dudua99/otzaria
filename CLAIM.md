claim fix-perf30-first2
time: 2026-12-30T03:57:19Z
worker: 99-U7
what: continue perf30-first (wip/fix-perf30-first @ c74dbeba6) per notes/round29.md perf29 rules + notes/new29d.md section perf30-first
wip: wip/fix-perf30-first2 (from wip/fix-perf30-first c74dbeba6)
instructions: notes/round29.md perf29 rules + notes/new29d.md perf30-first + NOTES.md on wip
done so far:
- find-ref first vs second (U10, JIT): ~110ms gap, no action unless AOT shows otherwise
next: env setup running (setup_linux_probe_env.sh, Flutter 3.47.9, fetch_real_library.sh --with-index v44); then profile build + first-use scenario (search, book open, commentary, settings, find-ref)
heartbeat: 2026-12-30T03:58:25Z
