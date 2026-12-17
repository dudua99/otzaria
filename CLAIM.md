claim fix-7057a by worker 00-A at 2026-12-17T08:05:29Z
instructions: FIX.md + notes/7057a.md
plan: PatchApplier maxDatabaseBytes (max_page_count) patch for otzaria_library_updater (prepare only) + app branch fix/library-update-fat32-delta-limit-7057; prbody/7057a-fix
wip: wip/fix-7057a (none yet)
2026-12-17T08:10:19Z progress: updater change done on main 94e1bf1 -> updater.patch (in this claim branch; also applies cleanly on app pin 1ad7567a3). PatchApplier.apply(maxDatabaseBytes) = PRAGMA max_page_count before BEGIN; SQLITE_FULL + >=1MiB free -> PatchApplyDatabaseSizeLimitException (statement rollback hides page_count, so free space is the discriminator). 3 new tests pass. Full updater suite branch vs main running.
next: app branch fix/library-update-fat32-delta-limit-7057 on upstream/dev 389c137e4: test first (fails on dev), pass maxDatabaseBytes=fat32MaxFileBytes when diskSpaceProvider(dbDir).supportsLargeFiles==false, map to LibraryUpdateFileSizeLimitException (same msg as #7549); dependency_overrides path for local testing only
2026-12-17T08:15:26Z progress: app commits on upstream/dev 389c137e4: test ffd98bc05 (fails on dev with patched updater) + fix 5e7a31926 -> wip/fix-7057a. Local-only pubspec_overrides.yaml -> /home/user/updater-pin (pin 1ad7567a3 + patch). Updater suite: branch 1071/~10/-2, main 1068/~10/-2 (same 2 root-only failures).
running: flutter test -j 1 test/library_update test/empty_library (branch w/ override vs base upstream/dev orig pin)
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, UPDATER_PR_BODY.md, BODY/VERDICT, push fix branch + prbody/7057a-fix
done: prbody/7057a-fix e4069ca31d4b4e48ab833d12ec830903a0acff26 (branch fix/library-update-fat32-delta-limit-7057 @ cddc4ab04; wip/fix-7057a-2 = same; wip/fix-7057a holds the pre-reorder commits) 2026-12-17T08:22:19Z — VERDICT READY
