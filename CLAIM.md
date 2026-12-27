claim fix-8331
time: 2026-12-27T11:52:32Z
worker: 00-W4
will do: FIX.md / scout flow for #8331 per QUEUE line
instructions: FIX.md + QUEUE line 8331
wip: wip/fix-8331 (none yet)
wip: wip/fix-8331 784899f1b
done so far:
- failing test e6ca52a30 (test/text_book/view/reader_back_history_menu_test.dart, 2 tests fail on dev: duplicate labels in the menu)
- fix 784899f1b: ReaderBackButton._showHistory lists each label once (newest occurrence); stack untouched
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs (#8307), prbody/8331-fix
heartbeat: 2026-12-27T12:02:28Z
done: prbody/8331-fix 6bbeb3e (fix branch fix/back-history-duplicates-8331 @ 784899f1b) 2026-12-27T12:13:16Z
