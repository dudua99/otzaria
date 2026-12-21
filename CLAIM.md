claim qa-7924
start: 2026-12-21T16:42:26Z
worker: 99-U7
instructions: QA.md + notes/7924.md + prbody/7924-fix
next: review branch fix/headings-import-db-stored-book-7924 @ 1aba93a24
heartbeat: 2026-12-21T16:43:11Z
reviewed diff: DB lines via selectContentByBookId ORDER BY lineIndex join/split == reader _readBookTextFromUserBooksDb; storedBookOfFile size+mtime == generator stat. versions sidecar still path-only (out of scope).
next: suites running (test/user_content_import test/migration + 9 importers) branch then base; then analyze/format/ui_lint, merge-tree, prbody/7924-qa
done: prbody/7924-qa 6ae23e73e (READY, no commits on branch; conflict with 7923 branch documented) 2026-12-21T16:54:59Z
