claim fix-7339c
claimed: 2026-12-19T16:53:14Z by worker 00-F
plan: research per QUEUE.md line 7339c (FIX.md + notes)
instructions: FIX.md + QUEUE 7339c + prbody/7339r2-fix/-qa
next: read issue, #7521 reviews, 7339r2
progress 2026-12-19T17:20Z:
done so far:
- read QUEUE 7339c, notes 7339r2/7338r/7338d, prbody 7338r-fix BODY, 7339r2 fix/qa VERDICT
- facts: #7522 (7339r2) merged 16.12, #7626 (7338d) merged 16.12; #7521 closed. GitHub comments API blocked (cannot read 19.12 15:57Z comment).
- code read on upstream/dev 13c2e9f95: plugin_system_database.dart (connections, lockForStorageMove quiesce), installer _finalizeInstall (.release- createTemp, DB row = only commit proof), runner mutex (installed copy: fixed name, portable: per data root), Linux lock per exe.
conclusion so far: no small safe fix -> design write-up (research), no code.
next: dart file-lock experiment (shared/exclusive across processes and isolates), then BODY.md/VERDICT.md -> prbody/7339c-fix
done: prbody/7339c-fix 708e7256d (2026-12-19T16:58:24Z) — research READY, no code
