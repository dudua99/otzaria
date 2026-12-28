claim: qa-8378r
time: 2026-12-28T10:37:08Z
worker: 00-D
task: independent QA of prbody/8378r-fix (fix/find-ref-thousands-8378 @ d013136cb)
instructions: WORKER.md + QA.md + notes/new28.md section 8378r
wip: wip/qa-8378r (not yet)
next: setup flutter, fetch branch, fail-on-base for d013136cb test
heartbeat: 2026-12-28T10:50:58Z
wip: wip/qa-8378r f54f3b046
done so far:
- fail-on-base: dev +1 -4, branch d013136cb +5
- real v44 (/root/lib44/seforim.db from SeforimLibrary v44-20261218123905 parts) own 42 queries: REGRESSION in book 7559 (קובץ שיטות קמאי על בבא מציעא): accidental heading "סימן א' ב'" + word headings "ראבי"ה סימן אלף X" -> "סימן א י"/"סימן א קנג" give 1010/1153 (dev 0), "סימן א כד" order changed
- QA fix commit on wip/qa-8378r: letter gate also requires no "אלף" word-thousands heading in the book; new test fails on d013136cb, passes with fix
next: re-run probe (own + author's 234 queries) with fix, suites branch vs base, push to fix/find-ref-thousands-8378, prbody/8378r-qa
heartbeat: 2026-12-28T11:07:47Z (loop; suites running: flutter test -j 1 test/find_ref test/utils test/migration test/data_providers test/data)
done: prbody/8378r-qa 692d7ff24 (READY; QA commit f54f3b046 on fix/find-ref-thousands-8378) 2026-12-28T11:07:48Z
