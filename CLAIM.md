claim: 2026-12-29T14:47:33Z UTC by worker 99-U10
item: crash8447
instructions: FIX.md + notes for crash8447
wip: dudua99/flutter_inappwebview branch fix/windows-engine-teardown-8447 @ 83477d3f8 (test commit 2946ff6a3 + fix)
instructions: FIX.md + notes/crash29.md section crash8447
done so far:
- root cause confirmed in flutter master flutter_windows_engine.cc: ~FlutterWindowsEngine SetEngine(nullptr) then Stop() -> registrar destruction callbacks -> plugin dtor -> UnregisterMethodCallHandler -> null engine
- fix option (b): EngineBoundMessenger (types/engine_bound_messenger.*) wraps registrar messenger, forwards only while FlutterDesktopMessengerIsAvailable; plugin gets the C messenger ref from the C API register function; all plugin->registrar->messenger() -> plugin->messenger.get()
- test: windows/test/engine_teardown_test.cpp (real engine from the example bundle, FlutterDesktopViewControllerDestroy with a live ChannelDelegate) + 2 unit tests
- workflow pushed: dudua99/otzaria tmp/crash8447-1798556100 (repro app base/fix x plain/listener/channel + native tests test-only/fix)
next: read the workflow results (gh api repos/dudua99/otzaria/actions/runs?branch=tmp/crash8447-1798556100), fix build errors, then write prbody/crash8447-fix; delete the tmp branch at the end
heartbeat: 2026-12-29T14:55:12Z
