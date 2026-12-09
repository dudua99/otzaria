# #6730 — REAL admin-report data (report 64e43cba, read by the orchestrator 9.12; private: do not quote beyond this)
Version 0.9.98+99803, Windows. Description only: "הגלגלת בעכבר לא עובדת, רק באוצריא". No steps, no screenshot. The reporter did NOT answer the bot questions (contactLog: one outgoing message only).
errors.txt sections (chronological, all before the report on 5.12):
- App hang 30.11 15:15:43 → recovered 15:15:44
- App hang 1.12 07:22:31 → recovered 07:22:35 (sample 8046ms into the hang)
- App hang 1.12 07:22:41 — the UI-thread stack is INSIDE EmbeddedBrowserWebView.dll (WebView2) called from flutter_inappwebview_windows_plugin.dll, i.e. a plugin WebView call blocks the UI thread.
- "Plugin WebView process gone" 1.12 19:21:52 and 2.12 00:08:35 (the WebView2 browser process of a plugin died).
- Several "Library Update Error (checkForUpdate)" (network, unrelated) and one Indexing run 29.11.
Hypothesis to TEST (not to assume): after the plugin WebView process dies, the plugin's native WebView2 child HWND (or its input/focus state in flutter_inappwebview_windows) stays alive/visible-to-input and swallows WM_MOUSEWHEEL, or keeps keyboard focus so Flutter never receives wheel events; restart fixes it. Find in upstream/dev what the app does on "process gone" (search the log string), whether the dead view is disposed/hidden and focus returned to Flutter, and whether wheel routing (windows/runner WM_MOUSEWHEEL handling / plugin_webview_focus.dart) can end up targeting a dead WebView HWND.
Earlier worker verdict (prbody/6730-fix) had NO report data — re-evaluate with this.
