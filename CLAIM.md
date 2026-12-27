claim: qa-load-hidden3
time: 2026-12-27T15:59:41Z
worker: 00-G
instructions: WORKER.md + QA.md + notes/btn.md section 0 + notes/load27.md; fix = prbody/load-hidden3-fix (perf/hidden-tab-font-load-hidden3 @ b65417696)
wip: none yet
next: setup flutter, check out branch, review diff vs 636ab8ad8
progress 2026-12-27T16:03:06Z:
done so far:
- diff review (lib +50/-7 text_book_screen.dart): buildWhen relies on SettingsState Equatable props = all fields (checked); applyBookFontDefaults also covers commentatorsFontSize; no other build-time read of SettingsState.fontSize under the outer builder (RenderSettings only)
next: new test fail-on-base (636ab8ad8) / pass on branch, own edge tests (split pane, font family + size while hidden, commentators size), suite branch vs base
progress 2026-12-27T16:08:56Z:
- new test: base 636ab8ad8 3 fail/1 pass, branch 4/4
- own edge tests (/root/qat, commentators size, current-but-ticker-off, split pane, select+deselect before frame, size+family, dispose): branch 6/6
- running: related suite (importers of text_book_screen/reading_screen/reader_build_policy/per_book_display_settings + test/text_book/view,bloc + test/tabs) flutter test -j 3 on branch and on 636ab8ad8
next: counts, merge-tree vs dev + open PRs, analyze/format, prbody/load-hidden3-qa
heartbeat: 2026-12-27T16:23:59Z (loop)
done: prbody/load-hidden3-qa c3e449c4c (READY; wip/qa-load-hidden3 e3930f8aa) 2026-12-27T16:25:48Z
