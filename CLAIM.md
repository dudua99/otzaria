2026-12-16T15:33:20Z worker 00-D: fix 6988g per FIX.md + notes/6988g.md (branch fix/plugin-runtime-permission-prompt-6988)
instructions: FIX.md + notes/6988g.md
wip: wip/fix-6988g 155a193c4 (test ae696337e + fix 155a193c4 on top of 3d4403c32)
done so far:
- ROOT CAUSE (chromium main): ClipboardHostImpl::ReadText -> "" when !IsPasteAllowed(); ChromeContentBrowserClient::IsClipboardPasteAllowed = HasRecentInteraction() (5 s) OR (profile GRANTED && focused); WebView2 one-time grant (SavesInProfile FALSE).
- fix: Windows-only readText shim (lib/plugins/view/plugin_clipboard_read_script.dart) -> handler otzaria_clipboard_read_text -> PluginWebViewPermissionGate.readClipboardText (same gate, Flutter Clipboard). 33/33 gate+script tests pass; analyze/format clean; node check of the shim OK.
- RUNNING (~30-60 min): flutter test -j 1 test/plugins test/text_book/view/plugin_reader_location_keeps_focus_test.dart on branch and on 3d4403c32 worktree
next: counts, ui_lint, merge-tree vs upstream/dev + open PRs, push branch fix/plugin-runtime-permission-prompt-6988, BODY/VERDICT (WINDOWS-LOCAL-RECHECK 2/8/15 s)
done: prbody/6988g-fix f843b60 (branch fix/plugin-runtime-permission-prompt-6988 @ 155a193c43) 2026-12-16T15:55:02Z
