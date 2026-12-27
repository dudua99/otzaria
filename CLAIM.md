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
