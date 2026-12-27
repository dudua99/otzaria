claim: qa-load-hidden2
time: 2026-12-27T10:09:12Z
worker: 00-C
will: independent QA of prbody/load-hidden2-fix (perf/reader-font-buildwhen-load-hidden2 @ 80e32f292) per QA.md + notes/load27.md
instructions: WORKER.md + QA.md + notes/load27.md + notes/round24.md
wip: wip/qa-load-hidden2 (none yet)
next: read QA.md, notes, the diff; audit every SettingsState reader in the reader builder
progress 2026-12-27T10:15:39Z:
- diff reviewed: buildWhen fontSize-only skip; SettingsState props/copyWith complete; settingsState in kept BlocConsumer closure used only in TextBookInitial LoadContent where _pendingFontSizes wins (UpdateFontSize via _settingsSub)
- new test fails on base c73895501 (Expected 0), env: flutter 3.50.1 /root/flutter + apt libgtk-3-dev
next: related tests branch vs base (worktree /home/user/base)
