claim: fix-7673a
worker: 00-W2
started: 2026-12-17T12:33Z
heartbeat: 2026-12-17T12:43:05Z
instructions: FIX.md + notes/7673a.md + notes/7673_issue.md
branch: feat/plugin-permission-hibernation-7673 from upstream/dev e0293da15; result prbody/7673a-fix
wip: wip/fix-7673a (not yet pushed)
env: flutter 3.50.1 in /home/user/work/flutter; needs apt libgtk-3-dev + rustup toolchain 1.99.0 (super_native_extensions hook); unset RUST_BACKTRACE
design: new table plugin_hibernation (+meta last_active_day) in plugin system DB via PluginHibernationStore (lib/plugins/services/plugin_hibernation.dart); recordActiveDay in PluginSystemBloc._onLoadPlugins (owner process) BEFORE startup sync; revocation = real grants -> gate enforces; use marked at toolbar/context-menu/shortcut/openToolTab
done so far:
- store + store tests (test/plugins/services/plugin_hibernation_test.dart) 
next: bloc wiring, use tracking, manager UI, combined notification, tests, shots
