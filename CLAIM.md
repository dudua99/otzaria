claim: fix-load-settings
time: 2026-12-27T14:52:55Z
worker: 00-W5
plan: queue row load-settings (measure area, LOADS.tsv, best 1-2 fixes over threshold)
instructions: FIX.md + notes/round24.md + notes/load27.md + queue row load-settings
wip: wip/fix-load-settings (not yet)
heartbeat: 2026-12-27T14:56:54Z
done so far:
- read load27/round24, btn-settings1/2/2b, btn-notes, btn-tabs VERDICTs (settings engine, settings tabs, shortcuts already measured: do not repeat)
- flutter 3.50.1 at /root/flutter, pub get ok, base upstream/dev 2eb9b4caa
- code read: history/bookmarks/workspaces all go through UserStateListStore.mutate: worker decodes JSON, sends raw list to UI isolate, UI runs fromJson of EVERY entry + apply + toJson of every entry (history cap 200 per group; workspaces decode every tab of every workspace)
next: probe test (test/zz_probe) timing one history save / workspace save / bookmark add with realistic sizes; then decide
heartbeat: 2026-12-27T15:02:03Z
wip: wip/fix-load-settings ee904ba23 (probe/ = scenario for tool/perf_probe/run_action_probe.sh + unit probes)
- unit probes (JIT, normal, 4 cores): history save with 200 entries = 4.2 ms UI isolate (fromJson+toJson of all), whole mutate 24 ms (mostly worker Isolate.run); workspace save 5 ws x 15 tabs = 2.6 ms UI
- installed libgtk-3-dev zstd xvfb openbox, he_IL locale; library v44 downloading to ~/.cache/otzaria-real-library; profile build of probe/loadsettings_test.dart running (/root/probe/build.log)
next: run_action_probe.sh --scenario integration_test/action_probe/loadsettings_test.dart --cpu normal --runs 3 and --cpu weak --runs 2 (write_kb/syscw per action), then LOADS.tsv
heartbeat: 2026-12-27T15:05:43Z
wip: wip/fix-load-settings 569643e3c
- env: tool/perf_probe/setup_linux_probe_env.sh done (from origin/perf/action-probe-btn, checked out uncommitted in /home/user/otzaria); library v44 ready (no index)
- lead: settings page is KeepAlivePage in the main PageView (main_window_screen.dart:4133): after the first visit it stays mounted, so its BlocBuilder<SettingsBloc> without buildWhen rebuild on every setting changed in the reader. Scenario measures font change before vs after a settings visit.
- running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/loadsettings_test.dart --cpu normal --data real --runs 3 --warm 2 --count-builds --out /root/out/before-normal.tsv
next: weak run (--cpu weak --runs 2), LOADS.tsv; if hidden settings rebuild is big -> failing count test + fix
heartbeat: 2026-12-27T15:26:19Z
- real app normal run 1 (/root/out/before-normal.tsv): history dialog open = 20,546 widgets built, bookmarks 17,913, workspace dialog 36,711, settings open only 1,588. Cause: text_book_screen.dart ModalRoute.of(context) in the BlocConsumer builder post-frame (line ~1125) and in _focusActiveTabSearchField (~665) subscribe every open reader to route changes -> each dialog open AND close rebuilds every reader (TextBookScaffold x15).
- writes per action are tiny (tab switch 20-76 KB, switch 4-8 KB, dialogs 0-20 KB); settings adds nothing after close (idle = reader idle). font change: hidden settings adds 1,316 of 35,071 widgets (small, no fix)
- branch perf/reader-dialog-rebuild-load-settings (local /root/br; also pushed as wip/fix-load-settings-branch): test commit + fix (Builder reads the route; lib +14 -3)
next: related tests branch vs base, then re-measure (after-normal + weak), merge-tree vs open PRs, prbody
heartbeat: 2026-12-27T15:49:42Z
- fix 1 measured (after1-normal, run 1-2): history dialog 20,546 -> ~4,090 widgets, max_build 30.6 -> 6.1 ms; bookmarks 17,913 -> ~1,440, 28.4 -> 4.3 ms; workspace dialog 36,711 -> ~20,250
- fix 2 found: text_book_screen.dart:530 WorkspaceScope.of(context, listen: true) = context.watch<WorkspaceBloc> in didChangeDependencies -> every WorkspaceState emit rebuilds every reader (dialog LoadWorkspaces emits 2x). Replaced with a stream subscription (same _updateBookBookmarks path). Test + fix committed.
- branch now 4 commits (wip/fix-load-settings-branch ae1883fd5), lib +24 -4. CONFLICT with open #8306 (ypl, same two ModalRoute lines -> isContentCovered(context), which still calls ModalRoute.of): variant on top of #8306 = wip/fix-load-settings-on8306 (fix 1 only so far)
next: after2 probe (both fixes) normal + weak for the 5 actions; related tests (/root/out/related.txt, 113 files) branch vs base; add fix 2 to the on8306 variant; prbody
heartbeat: 2026-12-27T16:06:39Z after2 normal done (history 4,059 / bookmarks 1,426 / workspace 3,680 widgets); weak after2 running; branch tests running
heartbeat: 2026-12-27T16:08:57Z
- branch suite on first version: 3,164 pass / 4 skip / 1 fail = plugin_reader_location_keeps_focus_test (mock WorkspaceBloc returns null stream). Fixed: subscription moved into WorkspaceScope.changes() (try/catch like WorkspaceScope.of). Final commit 4 = 1bbab3a8f (wip/fix-load-settings-branch2), lib +31 -4.
- after2 normal: history 4,059 / bookmarks 1,426 / workspace 3,680 widgets (before 20,546 / 17,913 / 36,711); max_build 6.2 / 4.1 / 6.4 ms (before 30.6 / 28.4 / 42.7). after2 weak max_build 4.4 / 4.4 / 5.8 ms
- running: branch suite (/root/out/tests_branch2.log, 119 files /root/out/related2.txt) + base suite (/root/base, tests_base.log) + before-weak probe (/root/out/before-weak.tsv, dev lib swapped in /home/user/otzaria; final lib saved /tmp/tbs_final.dart /tmp/ws_final.dart)
next: medians, LOADS.tsv, merge-tree, push perf/reader-dialog-rebuild-load-settings + on8306 variant + prbody/load-settings-fix
heartbeat: 2026-12-27T16:23:04Z
- weak: history react 201->129, block 123->54, max_build 61->4.4; bookmarks 172->127 / 107->48 / 30->4.4; workspace 205->120 / 160->93 / 94->5.8 (raw in wip/fix-load-settings probe/raw)
- conflicts: branch+#8306 and branch+#8320 conflict (dev+PR clean). Variants: wip/fix-load-settings-on8306b (df67e23a5), wip/fix-load-settings-on8320 (9b017053d); key tests (44) pass on both; the new tests fail on both PR heads (problem survives them)
next: wait suites (tests_branch2.log, tests_base.log), write prbody/load-settings-fix, push perf/reader-dialog-rebuild-load-settings + perf/reader-dialog-rebuild-on-8306 + perf/reader-dialog-rebuild-on-8320
done: prbody/load-settings-fix bb4ae70df (branch perf/reader-dialog-rebuild-load-settings @ 1bbab3a8f; variants perf/reader-dialog-rebuild-on-8306 @ df67e23a5, perf/reader-dialog-rebuild-on-8320 @ 9b017053d) 2026-12-27T16:30:43Z
