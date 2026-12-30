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
