claimed 2026-12-17T12:36:55Z by worker 00-D: fix-7673b (granular plugin UI component permissions), per FIX.md + notes/7673b.md + notes/7673_issue.md
wip: wip/fix-7673b (not yet)
instructions: FIX.md + notes/7673b.md + notes/7673_issue.md
done so far: nothing yet
next: map plugin permission/contribution infrastructure, write failing tests
heartbeat 2026-12-17T12:40:29Z: design — area toggles already exist as permissions (reader.toolbar/reader.context_menu/app.shortcuts/search.dialog/search.field_actions); adding new host table plugin_ui_component_block (kept on upgrade, deleted on uninstall) + PluginUiComponentsPolicy (ChangeNotifier) filtered in registries getAll/actionsFor; UI: card "רכיבי ממשק" in PluginSettingsScreen with area tiles + per-component switches (>=2 components).
heartbeat 2026-12-17T12:44:49Z: wip: wip/fix-7673b d73b8f5f8 (implementation: policy + registries + DB table + bloc load + settings card, analyze clean)
next: tests (test/plugins) first-commit, then split commits, suites branch vs base, real shots
heartbeat 2026-12-17T12:53:53Z: wip: wip/fix-7673b-2 25075143c (2 commits: tests 759402b84, impl). Tests fail on dev (compile), pass on branch (45).
next: suites branch vs base: flutter test -j 1 test/plugins test/search test/tools test/shortcuts (logs /tmp/suite_*.log), then analyze/format/ui_lint, merge-tree, real shots
heartbeat 2026-12-17T13:06:06Z: wip: wip/fix-7673b-3 706685465 (bloc read made non-fatal: 26 bloc test fakes lack the new repo method). Suites restarted (/tmp/run_suites.sh). Real shots env ready (/root/work: WPE+lunar libs+libjpeg62, v41 lib+index); BEFORE run started (/root/work/run_phase.sh before), test file /root/work/shots_7673b_test.dart.
next: AFTER run (cherry-pick 2 commits on dev), push qa-shots/7673b-real, prbody/7673b-fix
heartbeat 2026-12-17T13:19:03Z: real shots DONE: qa-shots/7673b-real 801c80bd8 (before e0293da15 / after c3877dba8, 8 PNG + 2 composites, log facts OK). flutter analyze whole project clean. Suites: branch run near end, base run next.
next: compare suite counts, write prbody/7673b-shots REPORT + prbody/7673b-fix BODY/VERDICT, push feat/plugin-ui-component-permissions-7673
heartbeat 2026-12-17T13:32:42Z: final head 36716fb77 (wip/fix-7673b-4; only change vs shots build: separators/untitled items not listed as components). prbody/7673b-shots f39b27cfb pushed. Suites: base running (/tmp/suite_base2.log), branch re-run at final head (/tmp/suite_branch2.log). First branch run (706685465): +7274 ~20 -5 (4 non-test fixture files + 1 fs bridge test).
next: compare counts, push feat/plugin-ui-component-permissions-7673 and prbody/7673b-fix
heartbeat: 2026-12-17T13:47:29Z suites near end (base ~5577, branch ~5138)
2026-12-17T14:02:51Z done: prbody/7673b-fix 9e65eefbf (READY; branch feat/plugin-ui-component-permissions-7673 @ 36716fb77; shots qa-shots/7673b-real 801c80bd8, report prbody/7673b-shots f39b27cfb)
