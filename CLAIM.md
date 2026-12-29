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

== HANDOVER 2026-12-29T12:49:19Z (worker 99-U9) ==
wip: wip/fix-split29c 7cd0fe7d1 (6 commits on upstream/dev 8a2758fb2, each analyze-clean, each one file)
done so far (each commit: flutter analyze lib/plugins test/plugins clean; dart format clean on touched files):
- 368b4021d plugin_tab_page.dart 1224->1179: buildPluginTabWebViewSettings + pluginTabWebViewGestureRecognizers -> plugin_tab_webview_config.dart (54). Old file exports both. android_webview_startup_probe.yml paths +new file. test/plugins/view +722 ~4 pass.
- 2817ba134 validator: JS/HTML comment lexer -> plugin_script_comment_stripper.dart (271), class PluginScriptCommentStripper. RENAMES: _stripCommentsForScan->stripComments, _withoutHtmlComments->withoutHtmlComments (3 call sites).
- a73038137 validator: design compliance + DesignComplianceReport + _CssChunk -> plugin_design_compliance_check.dart (276), class PluginDesignComplianceCheck. RENAME: _checkDesignCompliance->PluginDesignComplianceCheck.check. Validator exports DesignComplianceReport.
- 7486187e0 validator: _validateStartupContributions (~570 lines) -> part plugin_startup_contributions_validation.dart (579) as a private top-level function; 17 class statics prefixed PluginExtendedValidator. ; inside strings ${PluginExtendedValidator._x} (a plain $PluginExtendedValidator._x would interpolate the TYPE: caught and fixed before commit). Whitespace/comma-normalized compare with the original block: identical.
- 77f574afc validator: _validateNetwork -> plugin_network_manifest_validation.dart (134), class PluginNetworkManifestValidation.validate. Normalized compare identical. Validator now 2262->1042.
- 7cd0fe7d1 correction service 1424->1315: private class _Session -> part plugin_correction_session.dart (112), zero line changes.
- test/plugins/services after each validator commit: +2366 ~12 all pass; the 24 test files importing the correction service: +562 pass.
- split_check.py upstream/dev HEAD: MISSING code 37 (all = the renames/prefixes above + formatter rewrap of those call lines), names gone 0, new names 4. Still to LIST line by line in VERDICT.
- Decided NOT to move: plugin_tab_page top-level helpers buildPluginTabBody/buildSetHostShortcutsScript/shouldHandleCreationFailure (@visibleForTesting + used inside the file -> moving = invalid_use_of_visible_for_testing_member); _PluginTabPageState (~980 lines, one State + mixin, one subject). Correction service write cycle _scheduleWrite/_write calls notifyListeners (protected) -> cannot go into an extension without a wrapper.
- TABLE.tsv rows (draft): plugin_tab_page.dart 1224->1179 plugin_tab_webview_config.dart 54 / plugin_extended_validator.dart 2262->1042: plugin_script_comment_stripper.dart 271, plugin_design_compliance_check.dart 276, plugin_startup_contributions_validation.dart 579, plugin_network_manifest_validation.dart 134 / plugin_correction_session_service.dart 1424->1315: plugin_correction_session.dart 112.
next:
1. Optional more splits: validator manifest checks (book filters .. context menu, ~590 lines, used by the startup part via prefixes) and correction service (still 1315: drafts listing/ack 994-1080, paragraph edit API 1082-1300?) - only where move-only is possible.
2. Mandatory proofs of notes/round29.md: split_check listing, git grep counts for every moved name (PluginScriptCommentStripper etc.), ui_lint, FULL flutter test branch vs upstream/dev in shards (3040 test files - too long for the rest of this run), Xvfb start with plugin tab opened, merge-tree vs open PRs.
3. TABLE.tsv (Hebrew) + VERDICT + prbody/split29c-fix.
interrupted: 2026-12-29T12:49:19Z run time budget of worker 99-U9; no process left running. Takeover welcome.

takeover: 2026-12-29T17:49:28Z from 314449e84 by worker U8 (routine 99-U8); claim was interrupted and >5h old
instructions: notes/round29.md split29 rules + FIX.md
wip: the 6 commits of wip/fix-split29c cherry-picked unchanged onto upstream/dev 26b643ca2 -> branch refactor/split-c-2912 (pushed as wip/fix-split29c-r)
done so far: split_check (MISSING 37 = listed renames/prefixes, names gone 0), grep counts, flutter analyze whole project clean, format clean, ui_lint --check 0, spec freshness + source-reading tests pass
next: full flutter test branch vs dev (/tmp/w/sc vs /tmp/w/base), Xvfb start, merge-tree vs open PRs, TABLE.tsv, prbody/split29c-fix
heartbeat: 2026-12-29T18:04:51Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
heartbeat: 2026-12-29T18:10:46Z
- proof 5 done: Linux WPE build (profile) of integration_test/installed_plugin_resource_probe_test.dart at 2f4b3a4ab, run_installed_plugin_linux.py: status passed, errors [], contractErrors [], 0 FLUTTER ERROR (real app.main, plugins installed from pinned store 2.13 = validator, PluginTabPage opened). Debug build of the app also OK.
- TABLE.tsv drafted; open-PR check: no new conflict; #8342 also touches .github/workflows/android_webview_startup_probe.yml (adjacent lines, merges clean)
next: wait for full suites (/tmp/w/full_sc.log, /tmp/w/full_base.log), compare, push refactor/split-c-2912 + prbody/split29c-fix
heartbeat: 2026-12-29T18:15:36Z full suite restarted on branch only, -j 4 (/tmp/w/full_sc4.log; cd /tmp/w/sc && flutter test -j 4 -r expanded); dev side = split29a's full run on the same dev sha 26b643ca2 (41,367 pass / 334 skip / 20 env failures, prbody/split29a-fix env_failures.txt)
heartbeat: 2026-12-29T18:19:54Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
heartbeat: 2026-12-29T18:34:57Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
heartbeat: 2026-12-29T18:50:00Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
heartbeat: 2026-12-29T19:05:03Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
heartbeat: 2026-12-29T19:20:06Z (loop; full suites: /tmp/w/full_sc.log vs /tmp/w/full_base.log, flutter test -j 2 -r expanded)
done: prbody/split29c-fix 13e93c48a; branch refactor/split-c-2912 @ 2f4b3a4ab (2026-12-29T19:21:04Z)
