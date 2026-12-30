claim hang8537
time: 2026-12-30T15:32:42Z
worker: 99-U1
instructions: FIX.md + notes/pal30.md section hang8537
plan: read flutter_inappwebview windows reply path, measure on windows-2025 tmp/ branch, then decide

update 2026-12-30T15:35:43Z
wip: probe on tmp/hang8537-probe (dudua99/otzaria), workflow run 52782063042, results get committed to results/ on that branch
instructions: FIX.md + notes/pal30.md section hang8537
done so far:
- step 1: pinned flutter_inappwebview 7db7001ed windows: the ONLY PostWebMessageAsJson caller is InAppWebView::settleJavaScriptHandler (in_app_webview.cpp:4827); JavaScriptBridgeMessage::resolution embeds the reply JSON verbatim ("v":<json>), so WebView2 parses+rewrites every number of every handler reply (Map or JavaScriptHandlerJsonResult alike). Hidden page -> settleScript (ExecuteScript + JSON.parse) instead.
- probe app hang_probe: kinds map / json(JavaScriptHandlerJsonResult) / string (json as one JSON string, page JSON.parse = candidate fix) / chunks(1MB), shapes num/text, 1/5/20/50 MB; measures max Dart timer gap + max platform-thread round trip (Clipboard.hasStrings)
next: read results; decide fix in plugin (resolution as string + page JSON.parse) on a branch of the plugin fork, or NOT REPRODUCED + logging

update 2026-12-30T15:51:06Z
wip: wip/fix-hang8537 5696cf5cb (branch fix/plugin-reply-json-hang-8537 on dev 486fd4ace)
done so far:
- probe run 52782063042 results on tmp/hang8537-probe:results/ — one reply 50MB: UI block num 0.7s, text 1.1s; json/string forms same block (string does NOT help); chunks 1MB keep max gap <65ms. Edge WebView2 158.0.4370.61. => NOT REPRODUCED at a realistic size (report private 436MB).
- diagnostics: PluginBridgeHandler.encodeReply + PluginReplySizeLog (>=4M chars, once per plugin+method, no content); test 3/3
- running: test/plugins branch (/tmp/w/h) vs dev 486fd4ace (/tmp/w/sb)
next: compare suites, analyze/format/ui_lint, merge-tree, delete tmp/hang8537-probe, prbody/hang8537-fix (VERDICT READY diagnostics only, Refs #8537)
heartbeat: 2026-12-30T16:03:33Z (suites running; OOM killed 2 runs at ~16:03, restarted with fewer in parallel)
done: prbody/hang8537-fix 2ca2296f5b12bfd328f5230b94491f5a2aced1ef (2026-12-30T16:22:23Z); tmp/hang8537-probe deleted
