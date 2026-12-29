claim: fix-split29c
time: 2026-12-29T12:31:25Z
worker: 99-U9
instructions: notes/round29.md (split29 rules) + FIX.md
plan: split lib/plugins/services/plugin_extended_validator.dart, plugin_correction_session_service.dart, lib/plugins/view/plugin_tab_page.dart; branch refactor/split-c-2912
wip: wip/fix-split29c 368b4021d (on upstream/dev 8a2758fb2)
done so far:
- 368b4021d: buildPluginTabWebViewSettings + pluginTabWebViewGestureRecognizers moved from lib/plugins/view/plugin_tab_page.dart to new lib/plugins/view/plugin_tab_webview_config.dart (move only; old file exports both names; android_webview_startup_probe.yml paths gets the new file). flutter analyze lib/plugins/view test/plugins/view clean; flutter test -j 4 test/plugins/view: +722 ~4 all passed.
- NOT movable: buildPluginTabBody (and the other two top-level helpers) are @visibleForTesting AND used inside plugin_tab_page.dart -> moving them to another library makes invalid_use_of_visible_for_testing_member (would need a logic change). The rest of plugin_tab_page.dart is one State class (~980 lines, mixin PluginWebViewHost) = one subject, leave and say why.
- plugin_correction_session_service.dart (1424): service class 42-1314 shares private _Session/_publicChange/_nativeMarkup everywhere; only PluginCorrectionException + PluginCorrectionDraftStatus (lines 25-36) are standalone. Splitting the class itself needs part/extension; decide per rule 3.
- plugin_extended_validator.dart (2262): one static class. Sections (line on dev 8a2758fb2): validate 145-347; manifest checks 349-944; startup contributions 945-1518 (~570); network 1519-1640; file collection 1648-1680; code scanning 1681-1996 (pure functions, public stripCommentsForScan is called as PluginExtendedValidator.stripCommentsForScan); design compliance 1997-2251 + _ApiUsage/_CssChunk. Private statics call each other -> moving needs renames to non-private names inside lib/plugins (list them) or part files.
next: continue extractions on wip/fix-split29c (one commit per new file), then the mandatory proofs of notes/round29.md (split_check.py, git grep counts, analyze/format/ui_lint, full flutter test branch vs dev in shards, Xvfb start), TABLE.tsv, prbody/split29c-fix.
paused: 2026-12-29T12:35:14Z run time budget of worker 99-U9 ends; no long job running. Takeover welcome.
resumed: 2026-12-29T12:35:28Z same worker 99-U9 continues on wip/fix-split29c (validator: code scanning section) until ~13:40Z
heartbeat: 2026-12-29T12:41:25Z wip/fix-split29c @ a73038137: +comment stripper (2817ba134) +design compliance; test/plugins/services +2366 ~12 pass
heartbeat: 2026-12-29T12:44:35Z wip/fix-split29c @ 7486187e0: +startup contributions part file (validator 2262->1165). NOTE for QA: prefixing inside strings needs ${...} (fixed, checked by whitespace-normalized compare)
