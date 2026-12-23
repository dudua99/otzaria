READY
WINDOWS-LOCAL-CHECK: on Windows, in 0.9.99 dev and in this branch: (1) open a plugin tab that has a text field and click into it, so the WebView holds the keyboard; open Find-ref with the title-bar button (mouse), with Ctrl+L, and from the library; type "ברכות" at once. Expected with the branch: the letters land in the Find-ref field and nothing reaches the plugin. On dev, every way except the plugin-forwarded shortcut may leave the keys in the WebView. (2) The same with the Search dialog (Ctrl+Shift+F / button). (3) Without a plugin: open a large book and press Ctrl+L at once, while it still loads. The cursor must stay in the Find-ref field after the book finishes loading.

Branch fix/search-dialog-focus-8051 @ 16f1d9b97 on upstream/dev 5d9aabf7e: 4c1324805 (failing test) + 16f1d9b97 (fix). `Fixes #8051`.

## What was proven here (Linux, widget/unit level)
- Single point: every dialog that takes focus registers in FocusRepository.registerActiveRestorer: find_ref_dialog.dart:268, search_dialog.dart:484, keyboard_dialog_navigation.dart:108 (read-only dialogs). Every way of opening (shortcut, title-bar button, menu, library, another window, tour) ends there.
- Root cause 1 (Flutter side, proven on dev by the new test): while a dialog is open, requestTabContentFocus moves the focus to the reading area. This also happens with a pending request of a tab that finishes loading under the dialog (registerTabContentFocusRequester post-frame). 2 of the 4 new tests fail on dev for this reason.
- Root cause 2 (native, Windows only): returnKeyboardToFlutterWhenItOwnsIt (#3759) runs only for a shortcut that a plugin forwarded (plugin_tab_page.dart:893). The fix calls the same Win32 reclaim (_focusFlutterViewWin32, no timer) from registerActiveRestorer. On Linux and macOS nothing changes: the reclaim is null there, as before. This part is checked only with a test hook (debugReturnKeyboardToFlutter); real proof needs Windows (steps above).
- Not covered by a widget test of each path × tab kind (time). The fix sits at the point that all paths share, and the related suites are green.

## Checks
- New test file: test/core/focus_repository_dialog_keeps_focus_test.dart (4 tests). On dev, 2 fail and 1 does not compile. With the fix, 4/4 pass.
- flutter test on test/core, test/plugins/services, test/find_ref, test/search, test/tabs: base upstream/dev 5d9aabf7e 7767 passed, 32 skipped, 2 failed; branch 7771 passed (+4 new), 32 skipped, 2 failed. The same 2 fail in both: test/core/app_paths_test.dart "תיקיית מסדים מוגנת מכתיבה" (write-protection tests that cannot pass when run as root).
- dart analyze + dart format --set-exit-if-changed on the touched files: clean. dart tool/ui_lint_cli.dart: exit 0.
- git merge-tree against 32 open PRs: no new conflict compared with dev.
