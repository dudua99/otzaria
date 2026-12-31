claim: qa-speed31e worker 00-A 2026-12-31T15:18:36Z
will do: independent QA per QA.md (+ notes/btn.md section 0 quality first) of prbody/speed31e-fix, branch perf/tools-3112 @ 037965104
next: read diff, look for children that read settings without watching
progress 2026-12-31T15:21:29Z:
done so far: diff reviewed (context.watch -> select of hiddenBuiltInToolIds + isOfflineMode). Checked every non-const tool page for settings read without a dependency in build: none (plugin page listens to the stream; calendar shortcuts in a handler; gematria settings via Settings.setValue, never via SettingsBloc). Author test fails on base, passes on branch. QA commit 201fba9de (test: offline toggle still rebuilds; mutation-checked). CI run dispatched on 037965104; dev baseline 52985300324 (df9820af5).
running: related tests test/tools test/shamor_zachor test/plugins/view + plugin_keyboard_focus (branch vs /home/user/base df9820af5)
next: compare, analyze, write prbody/speed31e-qa
