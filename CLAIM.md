claim: fix-8051g
time: 2026-12-23T20:16:54Z
worker: 99-U9
instructions: WORKER.md + FIX.md + notes/8051g.md + prbody/8051r-qa
will: finish #8051 fix on fix/search-dialog-focus-8051 (deferred book focus request under open dialog)
next: read prbody/8051r-qa
progress 2026-12-23T20:24:04Z:
wip: wip/fix-8051g (pending first push)
done so far:
- history: early request since c5fa71e90 (2025-12-01 gaon-gadol "תיקון לקיצורי מקשים", restoreFocus on Screen.reading -> requestBookContentFocus); b1451ff6f (2026-04-19 y-ploni) kept node.requestFocus unconditional; f45b2f227 (2026-12-09 ypl) added requestFocus flag. Never guarded for an unattached node or an open dialog.
- FocusAttachment.detach() does NOT clear node.context -> use node.parent != null (Flutter's exact deferral condition) instead of node.context != null.
- tests added to test/text_book/view/text_book_screen_actions_test.dart group '#8051' (real TextBookScreen, loading->loaded, _FocusDialog with DialogFocusRestorerMixin)
next: apt gtk deps installing; run the group on branch (expect fail), then fix in focus_repository.dart requestBookContentFocus
