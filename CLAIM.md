claim: 2026-12-29T14:47:33Z UTC by worker 99-U10
item: crash8447
instructions: FIX.md + notes for crash8447
wip: dudua99/flutter_inappwebview fix/engine-teardown-messenger-8447 @ 3c5fea1b7 (test e3343d6f8); old fix/windows-engine-teardown-8447 @ 83477d3f8 is superseded (test could not find the kernel)
instructions: FIX.md + notes/crash29.md section crash8447
done so far:
- root cause confirmed in flutter master flutter_windows_engine.cc: ~FlutterWindowsEngine SetEngine(nullptr) then Stop() -> registrar destruction callbacks -> plugin dtor -> UnregisterMethodCallHandler -> null engine
- fix option (b): EngineBoundMessenger (types/engine_bound_messenger.*) wraps registrar messenger, forwards only while FlutterDesktopMessengerIsAvailable; plugin gets the C messenger ref from the C API register function; all plugin->registrar->messenger() -> plugin->messenger.get()
- test: windows/test/engine_teardown_test.cpp (real engine from the example bundle, FlutterDesktopViewControllerDestroy with a live ChannelDelegate) + 2 unit tests
- workflow pushed: dudua99/otzaria tmp/crash8447-1798556100 (repro app base/fix x plain/listener/channel + native tests test-only/fix)
next: read the workflow results (gh api repos/dudua99/otzaria/actions/runs?branch=tmp/crash8447-1798556100), fix build errors, then write prbody/crash8447-fix; delete the tmp branch at the end
heartbeat: 2026-12-29T14:55:12Z
- run 52546315597: base crashes 0xC000041D every run, cdb: FlutterDesktopMessengerSetCallback+0x26 <- BinaryMessengerImpl::SetMessageHandler <- ~CustomPlatformView (cc:226) <- ~FlutterInappwebviewWindowsPlugin <- FlutterDesktopViewControllerDestroy <- ~FlutterViewController; fix exits 0 (plain, listener)
- native v2 run pushed (same tmp branch) for e3343d6f8 / 3c5fea1b7
heartbeat: 2026-12-29T15:05:28Z
done: prbody/crash8447-fix 11e81e54b (2026-12-29T15:18:29Z)
