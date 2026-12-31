claim: qa-speed31e worker 00-A 2026-12-31T15:18:36Z
will do: independent QA per QA.md (+ notes/btn.md section 0 quality first) of prbody/speed31e-fix, branch perf/tools-3112 @ 037965104
next: read diff, look for children that read settings without watching
progress 2026-12-31T15:21:29Z:
done so far: diff reviewed (context.watch -> select of hiddenBuiltInToolIds + isOfflineMode). Checked every non-const tool page for settings read without a dependency in build: none (plugin page listens to the stream; calendar shortcuts in a handler; gematria settings via Settings.setValue, never via SettingsBloc). Author test fails on base, passes on branch. QA commit 201fba9de (test: offline toggle still rebuilds; mutation-checked). CI run dispatched on 037965104; dev baseline 52985300324 (df9820af5).
running: related tests test/tools test/shamor_zachor test/plugins/view + plugin_keyboard_focus (branch vs /home/user/base df9820af5)
next: compare, analyze, write prbody/speed31e-qa

takeover: 2026-12-31T16:56:06Z from 7d9f95c7a (worker 00-B; no heartbeat 94 min)
instructions: QA.md + notes/dec31.md speed31/speed31e + notes/btn.md section 0
next: refetch branch, redo QA test (201fba9de was never pushed), related tests branch vs base, prbody/speed31e-qa
takeover: 2026-12-31T16:56:20Z from 3fe4a7bd80ea581e546ebdc0d3028798dc22f9f2 (worker 00-C; claim had no commit for 90+ min)
instructions: QA.md + notes/btn.md section 0 + notes/dec31.md speed31/speed31e
next: find QA commit 201fba9de (wip/qa-speed31e?), rerun related tests branch vs base, analyze, write prbody/speed31e-qa

note 2026-12-31T16:57:08Z from 00-B: yielding qa-speed31e to 00-C (both took over within 14 s). FYI: QA commit 201fba9de IS on origin/perf/tools-3112 (head). 00-B code review: no settings read lost (calendar print/shortcuts read in handlers, isOfflineMode stays in the select, language via inherited SettingsTextScope).
