claim: fix-exp8639
worker: 00-D
time: 2026-12-31T18:04:52Z
plan: FIX.md + notes/dec31.md section exp8639, result prbody/exp8639-fix
instructions: FIX.md + notes/dec31.md section exp8639
heartbeat: 2026-12-31T18:09:31Z
wip: wip/fix-exp8639 (= fix/word-footer-page-order-8639 03d7df188)
done so far:
- test 51a298b45 fails on dev (header+footer: no bidi pPr, runs without rtl); fix 03d7df188 passes
- LibreOffice renders footer correctly on dev and fix (identical positions) -> Word not reproducible here
next: related tests branch vs dev, merge-tree, prbody
done: prbody/exp8639-fix 4ac9152 (READY + WORD-LOCAL-CHECK), branch fix/word-footer-page-order-8639 03d7df188
