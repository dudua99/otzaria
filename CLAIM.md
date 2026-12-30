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
wip: wip/fix-perf30-first2 478e864 (first_test.dart = scenario)
done so far:
- env: setup_linux_probe_env.sh OK, stock Flutter 3.50.1 (3.47.9 too old), library v44 + index in ~/.cache/otzaria-real-library
next: profile build running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/first_test.dart --cpu normal --runs 1 --warm 2 (tool files from origin/perf/action-probe-btn, not committed); then --only per action, 5 runs each
heartbeat: 2026-12-30T04:04:43Z
done so far:
- profile build OK (stock Flutter 3.50.1). Smoke: find-ref cold content 612ms vs warm 537-640ms in the app = no first-use gap
- text search NOT measurable: v44 prebuilt index is the old tantivy layout at index/ root; dev (since #8213) reads index/library -> "אינדקס החיפוש לא קיים"
next: running /tmp/w/runall.sh = --only per action, 5 launches, warm 2 (book open, commentary, settings, find-ref) -> /tmp/w/ap/normal_*.tsv
heartbeat: 2026-12-30T04:15:25Z
