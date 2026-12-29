claim: fix-8442b by worker 99-U7 (started 2026-12-29T14:49Z)
instructions: FIX.md + notes/round29.md section 8442 + prbody/8442-qa VERDICT + notes/8442-input.md
wip: wip/fix-8442b cb517b95c (on fix/ctrl-tab-focus-after-plugin-8442 @ bb69255a2)
done so far:
- fix: appWindowIsForegroundNow() in plugin_webview_focus.dart (Win32 GetForegroundWindow pid == ours; else appIsActiveNow), used in reading_screen listener
- tests: group #8442 now sends unfocused THEN inactive (engine order); new 25/25; old fix bb69255a2 23/25; dev 23/25 (same 2 fail)
- Windows proof: branch tmp/ctrltab8442 (integration_test/ctrl_tab_plugin_focus_windows_test.dart, child EDIT window takes focus => real WM_KILLFOCUS; notepad case), run 52547771957, variants new/old/dev
next: read run logs, delete tmp/ctrltab8442, final branch, BODY/VERDICT -> prbody/8442b-fix
heartbeat: 2026-12-29T15:03:23Z
heartbeat: 2026-12-29T15:13:09Z (Windows run 52547771957 building; related 18 files 315/315 pass on branch)
heartbeat: 2026-12-29T15:26:39Z (run 1: lifecycle=inactive confirmed on real Windows, but dev also returned focus in probe; run 52551826753 instruments who requests focus)
heartbeat: 2026-12-29T15:43:07Z (run 52551826753: on dev too a native focused event returns after tab switch without app request; control run 52554927940)
done: prbody/8442b-fix e93e20b (NOT READY: synthetic Windows probe confirms lifecycle=inactive and the new Win32 gate works, but dev also recovers focus ~0.7s later in the probe; real WebView2 probe needed). fix branch fix/ctrl-tab-focus-after-plugin-8442 @ cb517b95c, probe wip/fix-8442b-probe. tmp/ctrltab8442 could not be deleted (proxy).
2026-12-29T16:01:23Z
