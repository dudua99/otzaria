claim: fix-speed99
worker: 00-C
time: 2027-01-02T00:27:17Z
plan: speed99 per notes/jan01.md (speed98 speed99 speed100 + speed81 rules): plugin tab and tools on change of program and tab; counting test first, only work that goes away.
instructions: WORKER.md + FIX.md + notes/jan01.md sections speed81, speed98-100, 00:20Z

wip: wip/fix-speed99 (none yet)
done so far:
- read speed87/91/92 results; tool tabs already listener-based on TickerMode (tool_tab_visibility_rebuild_test)
- probe test test/tools/zz_speed99_probe_test.dart (counts rebuilds on app switch/tab switch/minimize per built-in tool)
next: run the probe, then plugin tab (PluginTabPage) and calendar BlocBuilder wrapper in tool_page_factory.dart
heartbeat: 2027-01-02T00:34:51Z
