READY
WINDOWS-LOCAL-CHECK: on the Windows build of fix/search-dialog-focus-8051 @ c599b3203 — open "שולחן ערוך, אורח חיים" from the library and at once press Ctrl+O and type; same with Ctrl+Shift+F. The cursor must stay in the field after the book finishes loading. Plus the plugin paths of 8051f (open search/find-ref from a plugin tab by shortcut, toolbar button and menu: typing goes into the field, not into the plugin).

Fix 8051g (worker 99-U9). Branch fix/search-dialog-focus-8051 @ c599b3203 (fast-forward from 16f1d9b97, 2 commits added: e36ea5a11 test, c599b3203 fix). Base upstream/dev 4ba95a19d (the branch is 5 commits behind dev, no conflict in the touched files). No PR, no comments.

## Root cause (measured, not guessed)
- MainWindowScreenState._handleNavigationChange.restoreFocus → FocusRepository.requestBookContentFocus → node.requestFocus() on TextBookScreen._bookContentFocusNode while the book is loading (the Focus widget is built only in TextBookLoaded). The node has no parent, so Flutter keeps the request (FocusNode._requestFocusWhenReparented, focus_manager.dart) and runs it in _reparent when the book is built, under an open dialog. Traced in 8051r (logs/fix_trace_qafocus.txt).
- History: the early request came in c5fa71e90 (2025-12-01, gaon-gadol, "תיקון לקיצורי מקשים": restoreFocus on Screen.reading → requestBookContentFocus, so shortcuts work after switching to the reading screen). b1451ff6f (2026-04-19, y-ploni, focus restore after window events) and f45b2f227 (2026-12-09, ypl, keep the selection across a page switch: requestFocus flag) changed the function and kept the request unconditional. It was never guarded against an unattached node or an open dialog — nothing was "removed".

## Fix (c599b3203, lib/core/focus_repository.dart, 4 lines)
`if (requestFocus && node.parent != null && !_dialogOwnsFocus) node.requestFocus();`
- Simplified vs CANDIDATE.patch: `node.parent != null` instead of `node.context != null`. FocusAttachment.detach() does NOT clear FocusNode.context (focus_manager.dart:223–245), so a book whose Focus left the tree (reload) would still pass a context check; `parent == null` is exactly Flutter's deferral condition (focus_manager.dart:1184).
- After loading, the book focuses itself (text_book_screen.dart, post-frame of TextBookLoaded, ~1104–1160), which already skips when a dialog route is current or a text field has focus. setScreenRestorer unchanged.

## Tests (e36ea5a11, test/text_book/view/text_book_screen_actions_test.dart, group "בקשת פוקוס לספר שעוד נטען (#8051)", real TextBookScreen, TextBookLoading → TextBookLoaded)
- dialog opened while loading keeps the cursor + typing after load: FAILS on 16f1d9b97, passes with the fix.
- no dialog: reader focused after load: passes before and after (checked on the real screen, not assumed).
- loaded book: request focuses at once; under an open dialog it does not take the focus: the dialog part FAILS on 16f1d9b97, passes with the fix.
- No sleep, no artificial delay.

## Real app (Linux, Xvfb + openbox, he_IL, library v41 db+index, sha256 checked, Flutter 3.50.1, xdotool real X keys, 8051r harness, local delay patch not committed)
| route | dev 4ba95a19d | 16f1d9b97 (8051r) | fix c599b3203 |
|---|---|---|---|
| A library + Ctrl+O, delay 3 s | 0/3 (now) | 0/3 | 3/3 |
| B library + Ctrl+Shift+F, delay 3 s | 0/3 (now) | 0/3 | 3/3 |
| no delay, שו"ע או"ח, A×5 + B×5 | 0/10 (now) | 0/10 | 10/10 |
| C startup with saved tab + Ctrl+O, 30 s | 0/3 (8051r) | 3/3 | focus 4/4, exact text 3/4 |
| D Ctrl+Tab to unloaded tab + Ctrl+O | 0/2 (8051r) | 2/2 | 1/1 (+2 INVALID) |
| N no dialog: reader focused after load | – | – | 2/2 |
- C1 with the fix: focus stayed in the field the whole time and Esc closed the dialog, but 2 keys of "456" did not arrive (field "1234") while the 5 unit suites were running in parallel; C4, run after they finished: exact.
- D: 2 runs INVALID because Ctrl+Tab did not switch: after startup the focus was on an InkWell (not the reader); the same happened on dev and 16f1d9b97 in 8051r (dev_D3/D4, fix_D3/D4). Pre-existing, unrelated. Also the first 3 D runs (tab-bar event) were invalid because the C runs had left only one saved tab; not counted.
- With the fix, 21/21 attempts: Esc closes the dialog, focus goes to the reader (ProgressiveScroll / BlocConsumer<TextBookBloc>), Down stays there, Ctrl+F opens the in-book search. On dev 16/16: Esc did not close the dialog (the keys were in the reader). No FLUTTER ERROR lines.
- Logs: logs/ in this branch.

## Step 4 (not broken)
- Library → reading: A, B, N above. Ctrl+Tab: D above. restoreSelectionAfterPageShow: keepFocus passes requestFocus:false, unchanged; test/navigation (main_window_selection_keep_test) passes.
- ToolTab / plugin: ToolTab uses requestTabContentFocus, not this function. A plugin text reader: the post-load code keeps its own guard (no focus while the keyboard is in a WebView); the removed early request was exactly what that guard is meant to prevent. test/plugins/services, test/shortcuts, test/tabs: see below.
- PDF: a PDF pane does not register a book node; the function acts on the last text book's node, which is attached → unchanged unless a dialog is open.
- Two windows: per-window FocusRepository instance, unchanged. Android: the change only drops focus requests (never adds one), so it cannot pop the keyboard; not run on a device (no /dev/kvm).

## Suites (flutter test -j 1)
- test/core, test/navigation, test/text_book/view, test/find_ref, test/search: dev 7951 passed / 20 skipped / 3 failed; fix 7958 / 20 / 3 (+7 = 4 tests of 8051f + 3 new). The 3 failures are identical on both and come from running as root (app_paths_test write-protected folder ×2, navigation_repository_test unreadable DB).
- test/plugins/services, test/shortcuts, test/tabs: dev 3679 passed / 12 skipped / 0 failed; fix the same.
- dart analyze (touched files), dart format: clean. tool/ui_lint_cli.dart: 0 new violations. pubspec.lock not touched.
