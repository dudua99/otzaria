2026-12-16T15:26:02Z worker 00-D: fix 6988g per FIX.md + notes/6988g.md (branch fix/plugin-runtime-permission-prompt-6988)
instructions: FIX.md + notes/6988g.md
wip: wip/fix-6988g ae696337e
done so far:
- ROOT CAUSE (chromium main source): ClipboardHostImpl::ReadText returns u16string() when !IsPasteAllowed(); ChromeContentBrowserClient::IsClipboardPasteAllowed = HasRecentInteraction() (WebContentsImpl kMaxInterval = 5s) OR (stored permission GRANTED && frame focused). WebView2 one-time grant (SavesInProfile FALSE) -> after 5 s -> "".
- test commit pushed to wip (gate readClipboardText + script builder tests; do not compile before the fix)
next: fix commit = lib/plugins/view/plugin_clipboard_read_script.dart (Windows-only readText shim -> handler otzaria_clipboard_read_text) + PluginWebViewPermissionGate.readClipboardText + register handler in plugin_tab_page.dart
