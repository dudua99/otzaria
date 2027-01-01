claim: fix-chk8257
time: 2027-01-01T18:19:19Z
worker: 00-E (scheduled run)
will: chk8257 per notes/jan01.md section chk8257: which merged commit solves #8257 and #8179, reproduce before/after on windows-latest; no code
instructions: WORKER.md + notes/jan01.md chk8257 (+ 18:25Z) + FIX.md
wip: wip/fix-chk8257 (none yet)
next: read notes/in/8257.md, notes/in/8179.md (or -input), find candidate commits on dev 8bd2d6a126
2027-01-01T18:21:18Z progress:
- candidate fix: #8586 (4d037fe13) bumps flutter_inappwebview 7db7001 -> 1a6691c, which has Otzaria/flutter_inappwebview#92 (33f8bf43: releaseFocusFromHost when a composition-mode WebView is hidden/paused, "Otzaria/otzaria#8257"). #8598 = Windows system caret, not focus.
- plan: integration test on windows-2025 (composition mode, FLUTTER_INAPPWEBVIEW_WINDOWS_FORCE_HWND=0): InAppWebView with input, focus it natively, controller.pause() like PluginWebViewRuntime nativePause, then GetGUIThreadInfo focus == FLUTTERVIEW? + keybd_event reaches HardwareKeyboard. Run on dev 8bd2d6a12 and with the pins of 4d037fe13^1.
next: write integration_test/chk8257_focus_windows_test.dart + .github/workflows/tmp_chk8257.yml on tmp/chk8257-run1 (from dev)
2027-01-01T18:23:37Z progress:
wip: wip/fix-chk8257 ebc95730a (dev 8bd2d6a12 + integration_test/chk8257_focus_windows_test.dart + .github/workflows/tmp_chk8257.yml)
done so far: probe written; run1 = actions run 53179951523 on tmp/chk8257-run1 (dev pins, then 7db7001 pins); results pushed to tmp/chk8257-out-53179951523
next: read the P8257 lines of both steps; write prbody/chk8257-fix (FIXED/NOT per issue); delete tmp/chk8257-run1 and -out-* branches at the end
heartbeat: 2027-01-01T18:38:39Z (loop, waiting on actions run 53179951523)
2027-01-01T18:50:35Z progress: run1 53179951523 invalid (runner window hidden in a bare test app, click missed; results on tmp/chk8257-out-53179951523). run2 = 53183285669 on tmp/chk8257-run2 (wip @ a7d190e6b, ShowWindow first).
next: read tmp/chk8257-out-53183285669 dev.log / before.log P8257 lines; write prbody/chk8257-fix; delete tmp/chk8257-* branches
heartbeat: 2027-01-01T18:53:42Z (loop, waiting on actions run 53179951523)
heartbeat: 2027-01-01T19:08:44Z (loop, waiting on actions run 53179951523)
2027-01-01T19:12:24Z progress: run2 53183285669 inconclusive (window 224x201, click missed the page; keys reached Flutter in both, focus never left FLUTTERVIEW). run4 = 53185944547 on tmp/chk8257-run4 (window 1100x800, click on the input). run3 cancelled.
next: read tmp/chk8257-out-53185944547; write prbody/chk8257-fix; delete tmp/chk8257-run1..4 and tmp/chk8257-out-* (or list them)
heartbeat: 2027-01-01T19:23:47Z (loop, waiting on actions run 53179951523)
done: prbody/chk8257-fix 35b5907 (2027-01-01T19:36:52Z)
