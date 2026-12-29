claim qa-8429
time: 2026-12-29T11:25:06Z
worker: 99-U7
what: independent QA of prbody/8429-fix per QA.md (author: another session)
instructions: QA.md + notes/new29b.md (Added 29.12 13:00, 8429)
progress 2026-12-29T11:30:00Z: new test fails on dev (ExternalLibraryBook), passes on branch. Found: branch picks 0105.pdf over 105.pdf by scan order (dev: exact name). Pushed test 8505d83fd + fix c1f801715 to fix/hebrewbooks-library-search-8429. Running 31 related test files -j1 branch then base (/root/work/suite.sh). next: analyze/format/ui_lint, merge-tree, prbody/8429-qa.
done: prbody/8429-qa ba07c02d1b6ae44edbac50dc15c685b46b88c7e5 (2026-12-29T11:35:50Z)
