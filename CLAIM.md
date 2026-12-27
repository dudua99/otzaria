time: 2026-12-27T06:38:59Z
worker: 00-D
task: independent QA of prbody/load-search-fix (perf/startup-index-check-load-search @ f02430c68) per QA.md + notes/round24.md + notes/load27.md
wip: wip/qa-load-search (none yet)
instructions: QA.md + notes/round24.md + notes/load27.md
done so far: claimed
next: read BODY/VERDICT, check out branch, review diff, own tests + measurement
progress 2026-12-27T06:48:42Z: author test fails on base (2000 vs 0), passes on branch; own equivalence test (3000 books, 26 selections, text/version/pdf/attached) passes; no PR >=7600 touches the file. Env: flutter 3.50.1 in /tmp/fl, needs apt libgtk-3-dev for native assets.
next: related tests branch vs base, analyze/format, own timing, prbody
done: prbody/load-search-qa d27e3df 2026-12-27T06:56:46Z (READY, no commits pushed to the branch)
