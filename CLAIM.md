claim qa-6988g
worker 00-A, started 16:58Z, heartbeat 2026-12-16T16:59:16Z
instructions: QA.md + notes/6988g.md
wip: none yet (QA commits go to fix/plugin-runtime-permission-prompt-6988)
done so far:
- flutter 3.50.1, pub get OK; diff reviewed
- finding: new handler otzaria_clipboard_read_text has no frame check; on Windows iframes get callHandler (no javaScriptHandlersForMainFrameOnly), so a third-party iframe reads the clipboard under the plugin grant. Fix: reject !data.isMainFrame
next: fail-on-base check of ae696337e tests, add frame-check commit + test, run test/plugins branch vs base
