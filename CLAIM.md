claim: fix-tests0101
time: 2027-01-01T02:20:24Z
worker: 00-E
instructions: WORKER.md + notes/jan01.md section tests0101 + FIX.md
wip: wip/fix-tests0101 (none yet)
next: collect recurring failures from recent prbody/*-qa VERDICTs (root, pwsh, release/installer, flaky), reproduce each on dev
progress 2027-01-01T02:26:19Z: 27 recurring full-suite failures (list = prbody/union33-qa union_failures.tsv) reproduced on dev cc6608c2c as root (16 files, -j 2: +777 ~5 -27).
findings: 18 = root ignores chmod (pass as non-root user); 8 = missing tools (zstd x7, pwsh x1; pass after apt zstd + pwsh 7.5.4 tarball); 1 = harness rm-guard first on root PATH (release_draft_upload macOS; passes with clean PATH).
next: run 16 files as non-root + tools + clean PATH (expect 0 fail), write TABLE.tsv + recipe tool script on wip, BODY/VERDICT
progress 2027-01-01T02:46:50Z: wip: wip/tests-0101 209b9bee4 (3 test-only commits on dev cc6608c2c).
found: library_release_network_message_test (the load flake of speed47-qa etc.) + import_schema_guard_test + import_folder_progress_test take the machine-wide /tmp/library-acquisition.lock (no EmptyLibraryBloc.tempRootOverride). Repro: python3 holds 'BEGIN EXCLUSIVE' on /tmp/library-acquisition.lock -> 3 files fail on dev, pass on branch; 5 parallel copies + CPU load pass.
running: flutter test -j 1 test/empty_library test/settings/dialogs on branch (/home/user/otzaria) and dev (/home/user/base), logs /tmp/t01-{br,base}-rel.log
next: counts, BODY.md + VERDICT.md + TABLE.tsv -> prbody/tests0101-fix
progress 2027-01-01T03:04:08Z: wip/tests-0101 63b272ff7 (5 test-only commits). Added: download_verify_progress_test (download file /tmp/otzaria_seforim-schema7.db.zst + lock shared; IOOverrides like library_release_network_failure_test), library_setup_dialog_test group "קובצי מסייע ההורדה" (no tempRootOverride). Each proven: dev fails with the lock held by python, branch passes.
running: flutter test -j 1 test/empty_library test/settings/dialogs, branch then dev, logs /tmp/t01-{br,base}-rel2.log
next: merge-tree vs open PRs, prbody/tests0101-fix (BODY, VERDICT, TABLE.tsv, RECIPE.md)
done: prbody/tests0101-fix 7b72b6ef9 (2027-01-01T03:11:06Z) READY, branch wip/tests-0101 @ 63b272ff7
