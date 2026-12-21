claim qa-7681a
worker: 99-U9
started: 2026-12-21T07:51:05Z
instructions: QA.md + notes/7681.md + prbody/7681a-fix + queue line
next: read notes
progress 2026-12-21T07:52:01Z: reviewed diff (prune safe: existing books marked valid before early return; per-book rescan = same syncCustomFoldersWithInputs path)
running: suites (150 files, list = test/migration/sync + test/migration/database + grep file_sync_service.dart|user_books|custom_folder) on qa2 @ c2cbadd57 and ../base dev a1ec75174 + new test file
next: real old-schema DB check, encrypted docx check (msoffcrypto), non-root chmod run, BODY/VERDICT/REPLY
heartbeat: 2026-12-21T08:07:03Z (loop)
done: prbody/7681a-qa 9fed179 (branch fix/remember-scan-failures-7681 @ c2cbadd57, no QA commits) 2026-12-21T08:17:03Z
