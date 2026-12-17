claim: fix-7673a
worker: 00-W2
started: 2026-12-17T12:33Z
heartbeat: 2026-12-17T12:51:42Z
instructions: FIX.md + notes/7673a.md + notes/7673_issue.md
branch: feat/plugin-permission-hibernation-7673 from upstream/dev e0293da15; result prbody/7673a-fix
wip: wip/fix-7673a 6fec0962d (contains fixup! commits; squash with rebase --autosquash when creating feat/plugin-permission-hibernation-7673)
env: flutter 3.50.1 in /home/user/work/flutter; needs apt libgtk-3-dev + rustup toolchain 1.99.0 (super_native_extensions hook); unset RUST_BACKTRACE
design: new table plugin_hibernation (+meta last_active_day) in plugin system DB via PluginHibernationStore (lib/plugins/services/plugin_hibernation.dart); recordActiveDay in PluginSystemBloc._onLoadPlugins (owner process) BEFORE startup sync; revocation = real grants -> gate enforces; use marked at toolbar/context-menu/shortcut/openToolTab
done so far:
- 3 commits on wip/fix-7673a (test 7b7148fdb, format b38f294b4, impl f32bc8e3f); 22 new tests pass (test/plugins/services/plugin_hibernation_test.dart, test/plugins/bloc/plugin_system_bloc_hibernation_test.dart)
next: full analyze; suites test/plugins + test/settings/l10n + touched dirs branch vs dev (-j 1, detached, logs /home/user/work/suite_*.log); ui_lint; merge-tree vs open PRs (#7620); real shots (manager card + combined notice); prbody/7673a-fix
- 2026-12-17T13:03:05Z: fixups (notice text when nothing revoked; arb entries moved after "אין" to avoid append conflict with #7197; settings screen reads PluginUsageTracker.service because fake blocs in test/design_system/responsive/settings_plugins_responsive_test.dart implement PluginSystemBloc). merge-tree vs all 56 open PRs: no new conflict. flutter analyze clean; ui_lint no new.
- suites: base (upstream/dev) running in /home/user/base -> /home/user/work/suite_base.log; branch (6fec0962d) in /home/user/wt7673 -> /home/user/work/suite_branch.log; file list /home/user/work/suite_files.txt (test/plugins + 102 importers of touched files), script /home/user/work/run_suite.sh
- shots: a sub-run builds the Linux app in /home/user/shots_* -> qa-shots/7673-real + prbody/7673a-shots
next: wait suites + shots; build final branch (rebase --autosquash), push feat/plugin-permission-hibernation-7673, prbody/7673a-fix
heartbeat: 2026-12-17T13:11:01Z (loop; suites running: /home/user/work/run_suite.sh <dir> <log> on branch + ../base)
heartbeat: 2026-12-17T13:26:04Z (loop; suites running: /home/user/work/run_suite.sh <dir> <log> on branch + ../base)
heartbeat: 2026-12-17T13:41:08Z (loop; suites running: /home/user/work/run_suite.sh <dir> <log> on branch + ../base)

done: prbody/7673a-fix 82d0641c1bea3490c2218096460cc571ac702661 (branch feat/plugin-permission-hibernation-7673 @ 1df5a08f9, VERDICT READY; shots qa-shots/7673-real 37333e023, prbody/7673a-shots e1fe0e3a0) 2026-12-17T13:42:22Z
