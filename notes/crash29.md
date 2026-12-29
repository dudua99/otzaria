# 29.12: #8447 (crash) and #8458 (hang). The owner asked for these two ONCE, although crash/hang reports normally belong to palmoni5. Public file: no private report data.
No PR, no comments. Result prbody/<K>-fix, VERDICT.md + BODY.md (hebrew, factual).

COORDINATOR: the owner approved (29.12) opening the PR for crash8447 from our account, after READY + independent QA. PR in Otzaria/flutter_inappwebview first; the pin in otzaria only after it is merged there. Workers still open no PR.

## crash8447 (#8447) — decoded by the coordinator with real symbols
Engine symbols: palmoni5/flutter release otzaria-3.50.1-native.1 (exact). Plugin / runner symbols: two later builds with the same plugin pin (d56dcc4eb), both give the same functions for all addresses; not the exact PDB.
```
FlutterDesktopMessengerSetCallback      flutter_windows.cc:450   GetEngine() == nullptr -> message_dispatcher() at null+0x1e8
BinaryMessengerImpl::SetMessageHandler  core_implementations.cc:130
ChannelDelegate::UnregisterMethodCallHandler
FindInteractionChannelDelegate::dispose                          <- InAppWebView::~InAppWebView
FlutterWindowsEngine::Stop              (plugin registrar destruction callbacks)
~FlutterWindowsEngine                   messenger_->SetEngine(nullptr) FIRST, then Stop()
FlutterDesktopViewControllerDestroy <- FlutterViewController dtor <- Win32Window::WndProc
```
So whenever the engine is destroyed while a WebView is alive, the plugin unregisters a handler on a messenger that already has no engine. Same code in 7db7001 (dev pin). #90/#91 of the fork are Linux only and do not cover it. Also reachable the same way: printJobManager, web message channels/listeners, web notifications, CustomPlatformView (custom_platform_view.cc:226), in_app_browser, headless.
UNKNOWN: who destroyed the window. The normal close hides the window and ends with TerminateProcess / exit(0), it never gets WM_DESTROY. Look for a path; do not invent one.
Do:
1. Reproduce on a real Windows (temporary workflow windows-2025, tmp/* branch, time limit, delete at the end): smallest Flutter app with this plugin and a live WebView, DestroyWindow on the top window -> crash with the same stack. Also with a print job / web message listener.
2. Fix at the root in the fork flutter_inappwebview, small: one place (ChannelDelegate::UnregisterMethodCallHandler and the CustomPlatformView one), do not touch the messenger once the engine is going away. Compare two options and choose one: (a) the plugin marks the shutdown at the start of ~FlutterInappwebviewWindowsPlugin, (b) FlutterDesktopMessengerIsAvailable. Check that a normal WebView close still unregisters. Alternative in the engine fork (Stop() before SetEngine(nullptr)): only describe, with what upstream says.
3. Permanent test in the plugin's windows/test. Branch fix/windows-engine-teardown-8447 on the base of the fork's current default branch. Check overlap with the open #92 and #93.

## hang8458 (#8458)
One sample, 13.6s, 0 CPU: win32u!NtUserMessageCall <- RealDefWindowProcW <- uxtheme OnDwpSysCommand <- DefWindowProcW <- our runner's window proc <- DispatchMessage. A plugin tab (WebView2) was open; memory was NOT under pressure (load 53%), unlike the similar reports that were closed as external. The wait is inside the kernel during WM_SYSCOMMAND (minimize / restore / maximize / move / menu). HYPOTHESIS, not proven: minimize/restore/activation sends synchronous messages to the WebView2 child window, which belongs to another process that does not answer.
Do:
1. Test the hypothesis on a real Windows (temporary workflow, time limit): a window with a child window of another process whose thread sleeps 10s; send SC_MINIMIZE, SC_RESTORE, SC_MAXIMIZE, SC_MOVE; which block, and is the stack the same? Then with a real WebView2 in composition mode and in host-window mode, with a busy renderer / suspended browser process.
2. If a case in our own code is proven (e.g. the visible host window during minimize) -> failing test + small fix.
3. If not: small diagnostics for the next report, in hang_monitor.cpp: the last WM_SYSCOMMAND (wParam & 0xFFF0) with its age, and GetThreadWaitChain (WCT) for the UI thread, which names the process/thread it waits for in SendMessage. The WCT call must run on the watcher thread, never on the UI thread, with a time limit. No message text, no window titles.
