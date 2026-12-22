claim fix-7943
2026-12-22T06:56:46Z worker U1: fix per FIX.md + notes/7943.md -> prbody/7943-fix
instructions: FIX.md + notes/7943.md
wip: wip/fix-7943 (none yet)
next: locate plugin permissions dialog, failing widget test
2026-12-22T07:02:12Z progress:
wip: wip/fix-7943 1ef941da9 (test 1158f7089, fix 1ef941da9 on upstream/dev 61a147647)
fix: AppDialogFrame height: 560 in plugin_install_screen.dart
next: install gtk deps, run test fail-on-base/pass, suites test/plugins, analyze, shots
2026-12-22T07:19:02Z progress:
done so far: new test fails on 61a147647 (3 fail/1 pass), passes on 1ef941da9; test/plugins+settings_plugins_responsive branch 5357 pass/17 skip/1 fail (plugin_bridge_adapter atomic-write, root?); analyze/format/ui_lint clean; merge-tree vs 31 open PRs: no new conflicts
running: base suite in ../base; real-app BEFORE build (integration_test/shots_7943_test.dart local harness, env per SHOTS.md, library v41 at ~/.local/share/otzaria)
next: AFTER shots, qa-shots/7943-real, prbody/7943-fix
2026-12-22T07:29:25Z done: prbody/7943-fix f5dfcf023 (fix branch fix/plugin-permissions-dialog-fixed-size-7943 @ 1ef941da9, shots qa-shots/7943-real @ 911243d16)
