# 7397 — facts from app reports ae4b89f5 + b5c5a070 (read by the coordinator; technical facts only)
Both: Windows 11 build 26300, app 0.9.98+99803, WebView2 runtime 158.0.4370.61, 1920x1080 DPR 1.5, total RAM 16009 MB (available 2358 / 2835 MB, app RSS 732 / 678 MB). Created 2026-12-15 01:22:13Z and 01:23:13Z.
Asked items:
(1) "Plugin WebView never created (silent blank)": NOT present. These reports carry NO app log at all (0.9.98+99803 diagnostics have no log tail), so (2) onWebViewCreated / onLoadStop / "network policy error" / lastAttachError and (3) servePluginResource timings are NOT available.
(4) Indexing state: diagnostics of this version have no indexing/IndexingBloc field and no frame timings — cannot confirm the merge phase or a UI freeze from the report.
(5) errors.txt: only two old entries (Library Update Error applyDeltaPlan + checkForUpdate, 2026-12-08). Nothing from msedgewebview2. minidump = null (none attached).
Other facts that ARE in the reports:
- state.webview2Prewarm = "skipped: no enabled plugin, ended +1070ms after launch". The store plugin (otzaria.plugins_directory 2.14.1, source packaged) has installedAt 2026-12-15T03:10:46 (local), i.e. it was installed/enabled DURING this session, ~10 minutes before the reports. So the first WebView2 environment of this run was created cold, after launch — not prewarmed.
- Widget tree at report time contains InAppWebView + PluginWebViewFocusRestorer under the store tab (the Flutter widget existed; whether the native WebView2 controller was attached is not recorded). In the 2nd report recentFocus shows kind "other" on a CustomPlatformView (focus inside the platform view).
- 17 tabs open (12 TextBookTab, 1 CommentatorsTab, 3 SearchingTab, 1 ToolTab = the store).
Do not guess the cause from this. Decide from code + measurement (cold WebView2 environment creation while the index merge runs; prewarm skipped when no plugin was enabled at launch), and state in BODY.md what the reports could not show.

## Addendum (answer to 7397s15b NEEDS REPORT)
- These diagnostics contain NO widget tree. There is no Visibility / LoadingIndicator / _awaitingFirstBoot information, so whether the host spinner was visible is NOT recorded.
- What exists is inputFocus.recentFocus, i.e. focus-owner chains. In ae4b89f5, during the ~70 s before the report, focus moved several times INTO the WebView: owners CustomPlatformView → InAppWebView → PluginWebViewFocusRestorer → AutoScrollBarrier → PluginTabPage, at msAgo 66816, 41267, 40913 and 32528, each followed by kind "none". In b5c5a070 the last focus is again kind "other" on CustomPlatformView.
  So the Windows platform view existed and took keyboard focus repeatedly; the user clicked into the white area several times.
- plugin_runtime_log (local plugin DB) is not part of the report. We have no access to the reporter's machine.
- Next step = the WINDOWS-LOCAL-CHECK in prbody/7397s15b-fix. The coordinator runs it on Windows when the PC is free; no further cloud round until then.
