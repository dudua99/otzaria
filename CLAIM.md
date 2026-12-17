claim: qa-7670
worker: 00-G
started: 2026-12-17T12:59:35Z
wip: wip/qa-7670 (none yet)
instructions: QA.md + notes/7670.md (+ queue line 7670 qa)
target: fix/pdf-load-watchdog-7670 head 4d9e716cc
done so far:
- flutter 3.50.1 ready; diff reviewed (watchdog 3s slow → 60s stuck before open; unchanged after open; manual retry keeps same in-flight open — listener does not recreate ref while not failed); 4f2e99668 cause plausible (loads all pages before publish)
next: run test on base (copy test file) + suites test/pdf_book test/app_report branch vs base
heartbeat: 2026-12-17T13:06:36Z
