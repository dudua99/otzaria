claim qa-regress31
worker: 00-D
started: 2026-12-31T14:38:37Z
what: independent QA per QA.md of prbody/regress31-fix: branch fix/toc-comma-literal-words-8327 @ 4d59ecfef
instructions: QA.md + notes/dec31.md regress31 + prbody/regress31-fix
wip: none yet
done so far:
next: setup flutter, read fix
heartbeat: 2026-12-31T14:46:42Z
done so far:
- flutter 3.50.1 + libgtk-3-dev installed; probe test (toc_comma_qa_probe_test.dart): on branch 'א, ב' returns also unrelated 'סימן א בדין המים' / 'הלכות שבת א ב' literal matches; dev returns only פרק א > הלכה ב. dev's comma-only literal is by ypl 15dce70e9 (deliberate).
next: test + fix on fix/toc-comma-literal-words-8327: loose word literal only as a fallback when the filter found nothing.
done: prbody/regress31-qa fb18dae13 (branch fix/toc-comma-literal-words-8327 @ 68f6c6009) 2026-12-31T14:52:54Z
