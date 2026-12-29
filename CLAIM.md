claim: qa-selmark8484
time: 2026-12-29T21:56:33Z
worker: 99-U7
what: independent QA per QA.md of prbody/selmark8484-fix
heartbeat: 2026-12-29T22:06:21Z
instructions: QA.md + notes/new29d.md section selmark8484 + prbody/selmark8484-fix
done so far:
- new test fails on dev bcaafd11b (2/2), passes on branch with #6756/#2198 tests (26 pass)
next: related suite branch vs base, merge with #7669, real shots per notes/linuxshots/SHOTS.md
heartbeat: 2026-12-29T22:13:19Z
- merge with #7669 (d457e8b6a) clean, 3 selection tests pass on merged tree (26)
- running: related suite branch vs base (detached, /tmp logs); real-app shots BEFORE build (harness local only: personal DOCX with w:highlight, drag selection, light+dark)
next: AFTER shots, suite counts, verdict
heartbeat: 2026-12-29T23:00:43Z shots harness working (BEFORE phase), suites at ~5200/5700
