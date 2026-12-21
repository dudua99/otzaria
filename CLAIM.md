claim: fix-7924
worker: U10
started: 2026-12-21T12:45:03Z
instructions: FIX.md + notes/7924.md + notes/in/7924.md
wip: wip/fix-7924 (none yet)
next: read notes, reproduce
wip: wip/fix-7924 e26385c16
done so far:
- failing tests (group "issue #7924" in test/user_content_import/user_sidecar_sync_test.dart): folder כותרות.csv, per-book sidecar, menu import — all fail with "לא נמצא בספרייה האישית"
next: fix — read lines from DB (lineDao.selectContentByBookId, joined+split) when book.filePath is null; per-book sidecar: match DB-stored book by title+fileSize+lastModified
heartbeat: 2026-12-21T12:47:12Z
wip: wip/fix-7924 1aba93a24
done so far:
- fix committed (readUserBookLines + repo.storedBookLines/storedBookOfFile; importer + sidecar). test/user_content_import all pass
next: related suites branch vs base running (/tmp/T3.txt list: test/user_content_import/ test/migration/ + 9 files), merge-tree, ui_lint, BODY/VERDICT
heartbeat: 2026-12-21T12:49:04Z
done: prbody/7924-fix ef42482710ea2b07cec2230bfc03c6bc7b86cc53 (branch fix/headings-import-db-stored-book-7924 @ 1aba93a24) 2026-12-21T12:56:22Z
