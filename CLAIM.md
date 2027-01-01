claim: fix-speed87 2027-01-01T19:36:24Z worker 00-D
instructions: WORKER.md + FIX.md + notes/jan01.md section speed87 (+ prbody/speed81-qa VERDICT)
next: read speed81-qa, find _isPdfVisible/_isShown listener in pdf_book_screen.dart
2027-01-01T19:48:12Z progress:
- wip: wip/fix-speed87b e1d7bf56e (branch perf/pdfshown-0101 same head); base upstream/dev 0f5df3b1c (#8678 merged)
- test test/pdf_book/pdf_tab_switch_shown_rebuild_test.dart: dev screen=4 widgets=2972, branch screen=0 widgets=249 (closed nav pane; open pane also needs TickerMode fix of PR #8737)
- root: 30571f7a9 (PR #3013) setState in _isShown listener
next: related tests branch vs base (test/pdf_book test/tabs), analyze/format/ui_lint, merge-tree with open PRs (#8737!), write prbody/speed87-fix
heartbeat: 2027-01-01T20:03:34Z (loop, running test/pdf_book test/tabs branch+base)
heartbeat: 2027-01-01T20:18:37Z (loop, running test/pdf_book test/tabs branch+base)
done: prbody/speed87-fix ff194a85b (2027-01-01T20:21:35Z)
