claim: fix-speed62
time: 2027-01-01T07:26:57Z
worker: 00-C
what: speed62 per notes/jan01.md (settings: opening, moving between pages, changing a value)
instructions: FIX.md + notes/jan01.md speed61/62/63 + speed43 rules + notes/round29.md perf29 + round24.md; base = head of #8678 (perf/round-0101)
next: read older TABLE.tsv (speed47 etc.), setup flutter
heartbeat: 2027-01-01T07:44:17Z
wip: wip/fix-speed62 32346472a (base pr-8678 35ffe1b87)
done so far:
- count test test/text_book/view/text_book_hidden_tab_settings_test.dart ('שאף ספר'): base readerBuilds=44 rebuilt=25080, branch 0/0
- fix: SettingsState.changedForReader used in text_book_screen reader builder + combined_book_screen _shouldRebuildLineForSettings
next: check commentary item builders (commentary_list_items, commentary_content, links_list_view) for same pattern; related tests branch vs base; analyze; merge-tree; TABLE.tsv
heartbeat: 2027-01-01T07:48:03Z
wip: wip/fix-speed62 da076c0f1
done so far:
- win1 03d214fc6+32346472a reader/lines (base 44 builds/25080 el -> 0)
- win2 f9f964a26+da076c0f1 commentary items (base 1778 el -> 0)
- 100-line CombinedView probe: base 49 SmartText/295 el per save, branch 0/1
running: flutter test -j 2 test/text_book test/settings test/widgets/commentary test/tools/dictionary on branch and base worktree (pr-8678)
next: compare counts, analyze, ui_lint, merge-tree vs open PRs, TABLE.tsv, prbody
heartbeat: 2027-01-01T08:01:05Z suites running (~2700 tests each side); merge-tree clean vs dev and 78 open PRs; analyze/format/ui_lint clean
done: prbody/speed62-fix a3b7745 (branch perf/settings2-0101 @ da076c0f1) 2027-01-01T08:10:15Z
