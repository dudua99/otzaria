claim: fix-7057d — worker 00-F
2026-12-17T04:53:22Z claimed: FIX.md + notes/7057d.md (FAT32 limit during delta apply + recovery from interrupted update)
instructions: FIX.md + notes/7057d.md
wip: wip/fix-7057d (none yet)
next: setup + read #7057/#7073/#7549
2026-12-17T04:55:40Z progress:
done so far:
- branch fix/library-update-fat32-delta-7057 from upstream/dev 03ad28b55 (local, nothing to save yet); Flutter 3.50.1 in ~/sdk
- finding: ypl ee562cd25 (16.12) REMOVED the delta FAT32 pre-check on purpose ("patch size alone does not block delta"); only the full-download block remains
- finding (python sqlite3 + RLIMIT_FSIZE simulating FAT32): in WAL mode the delta COMMIT succeeds (frames in -wal), checkpoint fails with disk I/O error, journal_mode=DELETE fails, DB stays WAL with committed data; on dev _applyStepInQueue only logs the DELETE failure → update reported as success, and every startup normalizeJournalModeForReadOnly retries the full checkpoint (slow) and fails
next: read seforim_library_updater PatchApplier (git dep) for commit/checkpoint; write failing test through _applyStepInQueue with a size-limited volume
takeover: 2026-12-17T07:17:07Z from dc1225e374aa18c3165253cbe9a850deb706ae9a (worker 00-D)
next: re-read notes/7057d.md, verify findings on current upstream/dev, read PatchApplier, write failing test
2026-12-17T07:23:10Z progress (00-D):
instructions: FIX.md + notes/7057d.md
done so far:
- upstream/dev 389c137e4; Flutter 3.50.1 ~/sdk/flutter; branch fix/library-update-fat32-delta-7057 local
- confirmed: PatchApplier (otzaria_library_updater 1ad7567a3) has no pre-COMMIT hook; DeltaManifest has no target DB size; app does NOT pass deferWalCheckpoint (default autocheckpoint after COMMIT)
- ypl ee562cd25 removed delta upper-bound pre-check on purpose -> notes' part 1a contradicts a maintainer decision
next: reproduce under RLIMIT_FSIZE (python sqlite + dart setJournalMode/normalizeJournalModeForReadOnly) the post-COMMIT checkpoint failure + startup cost; then decide READY fix vs NOT READY/MAINTAINER DECISION
2026-12-17T07:25:38Z done: prbody/7057d-fix 292aa53dd9b5ea672c49bc2c3aabe07b5acffd45 (NOT READY / MAINTAINER DECISION; repro via RLIMIT_FSIZE, no code)
