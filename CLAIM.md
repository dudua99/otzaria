claim qa-lib8166c
time: 2026-12-27T06:43:47Z
worker: 00-B
instructions: QA.md + QUEUE row 'lib8166c qa' + notes/ms27.md lib8166 + prbody/lib8166c-fix
wip: wip/qa-lib8166c (not yet)
next: read harness in wip/fix-lib8166c, set up data
heartbeat: 2026-12-27T06:45:27Z
done so far:
- data downloading to /tmp/w/data (urls: see claim/qa-lib8166 log); SeforimLibrary otzaria@eefb4960 (= current default branch), 3 patches apply cleanly (git am)
- running: jvmTest branch then base via wip/fix-lib8166c h/gt.sh (noandroid.py local)
next: harness from wip/qa-lib8166 + wip/fix-lib8166c, run REAL Kotlin tanakhTextHome on all gate candidates (temp jvmTest reading TSV), compare with author's python final set; own sample >=200 excluding sample200/RANGE-HEADERS, >=15 books; check our open library PRs for conflicts
heartbeat: 2026-12-27T07:00:30Z (loop)
done: prbody/lib8166c-qa 40b8648 (NOT READY: 15/200 real homes still demoted; range header mid-comment fix = +84 links; in-comment exposition class needs a decision) 2026-12-27T07:01:05Z
