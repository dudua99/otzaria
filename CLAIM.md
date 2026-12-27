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
progress 2026-12-27T10:21:23Z:
- QA fix pushed: 62b8b87cc on perf/reader-font-buildwhen-load-hidden2 (LoadContent reads SettingsBloc live; test fails on 80e32f292: Expected 30 Actual 25)
- merge-tree clean vs dev e34af2750 and PRs 8318 8309 8306 8156 7528 3036; 6220 same conflicts as dev; ui_lint ok; analyze/format clean
- running: related tests (128 files from grep text_book_screen|reader_build_policy|per_book_display_settings + test/text_book/view) on 80e32f292 (/tmp/branch.log) and base c73895501 (/tmp/base.log); then same list on 62b8b87cc in /home/user/qa2
next: counts, prbody/load-hidden2-qa
progress 2026-12-27T10:40:42Z: related 128 files: base c73895501 1965 pass / 1 fail (new test), 80e32f292 1966 pass. running same on 62b8b87cc in /home/user/qa2 (/tmp/final.log)
next: counts of final head, write prbody/load-hidden2-qa
done: prbody/load-hidden2-qa 5494357 (READY, branch 62b8b87cc) 2026-12-27T10:47:37Z
