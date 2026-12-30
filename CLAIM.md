claim: qa-min30
started: 2026-12-30T12:35:15Z
worker: 99-U7
instructions: QA.md + notes/pal30.md section min30 + prbody/min30-fix
next: review runner diff perf/minimised-3012 @ 574229d45, then Windows job (tmp/* branch, time limit)
heartbeat: 2026-12-30T12:37:36Z
- code review of flutter_window.cpp: correct for min/restore/max/hide; risk: framesEnabled=false while hidden -> endOfFrame waits (startup minimised defers LoadLibrary until restore; text warm loop pauses); indexing_yield checks framesEnabled (safe)
- Windows job running: branch tmp/qa-min30-1798634218 (workflow tmp_qamin30.yml: QA scenarios fix + author test + QA on dev runner). Delete the branch at the end.
next: read job log (gh api repos/dudua99/otzaria/actions/runs?branch=...), then VERDICT/BODY prbody/min30-qa
