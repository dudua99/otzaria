claim: fix-8038f
worker: U1
started: 2026-12-23T14:21:54Z
instructions: FIX.md + notes/new2312c.md section 8038f + notes/in/8038.md
wip: wip/fix-8038f (none yet)
done so far: -
next: read find_ref_dialog initState/dispose + find_ref_bloc, write failing test
heartbeat: 2026-12-23T14:35:06Z
done so far: root cause: dialog dispose clears results when a find-ref provider exists (333f587ba/bfe878774) + refresh after learned order change (497609df2) emits FindRefLoading, new dialog has empty _shownRefs -> loader; 3 tests written (not committed yet)
next: make tests finish (hang), commit test, fix in find_ref_bloc/find_ref_dialog/plugin_find_ref_service
interrupted: 2026-12-23T15:10:47Z — run time limit (3h) reached; nothing pushed to a fix branch, no prbody
wip: wip/fix-8038f e6ad65cb0 (one WIP commit over upstream/dev 5d9aabf7e: tests only, in test/find_ref/find_ref_dialog_view_test.dart)
key findings:
- Two flicker paths on reopen with the same query:
  (1) a find-ref plugin provider exists: _FindRefDialogState.dispose sends ClearSearchRequested whenever externalService.hasProviders (333f587ba search-maker, narrowed in bfe878774); initState then re-dispatches (hasProviders) -> idle/loader -> results -> external rows.
  (2) learned order (#5168): opening a result calls FindRefPreferenceStore.recordOpen -> revision++ -> on reopen shownOrderIsStale -> _dispatchSearch (intended, 497609df2 ypl). Bloc emits FindRefLoading; the NEW dialog State has empty _shownRefs (the BlocConsumer listener never saw the old success) -> _DelayedLoader -> list rebuilt.
- planned fix (not written yet):
  a. find_ref_bloc.dart _onSearchRefRequested: when the shown success is for the same normalized query/toggle/visibility (a refresh), do NOT emit FindRefLoading (keep the old success visible until the new one); if providers unchanged and the previous external search was complete, keep its externalRefs and skip the external re-search (order preferences only affect native refs).
  b. track the providers behind the shown results: List<PluginLibraryBookProvider>? _shownProviders (set with _shownNormalizedQuery, null on clear); add it to the early-return condition; new getter shownResultsAreStale = shownOrderIsStale || (_shownProviders == null ? hasProviders : providers differ by sameAs). plugin_find_ref_service.dart: add getter referenceProviders (_providers().where(referenceSearch)).
  c. find_ref_dialog.dart initState: dispatch iff _findRefBloc.shownResultsAreStale; dispose: ClearSearchRequested only when an external search is incomplete (keep test 'closing the dialog cancels its outstanding provider request').
- tests added (WIP): 'פתיחה חוזרת בלי שינוי אינה מאתרת שוב ואינה מהבהבת (#8038)', 'ספק-איתור שהשתנה מאתר שוב, והרשימה נשארת עד התוצאה (#8038)', 'סדר נלמד שהשתנה מאתר שוב בלי להעלים את הרשימה (#8038)' + helpers _reopenFrames/_drainReopen + _pumpDialog(existingBloc:).
- PROBLEM: on dev the first test 'did not complete' (hangs ~6 min until killed): DBG prints show the body reaches the end of _reopenFrames; the hang is after (drain/expect/teardown: _pumpDialog's teardown await bloc.close()). Check first whether it also hangs after the fix; otherwise find what keeps bloc.close() waiting (pending restartable handler / external search timer) and drain it in-test. Run: flutter test -r expanded test/find_ref/find_ref_dialog_view_test.dart --plain-name 8038
next: fix the hang, verify the 3 tests fail on dev and pass with the fix, implement a-c, then test/find_ref + test/plugins suites branch vs dev, analyze/format/ui_lint, merge-tree, real shots (notes/linuxshots/SHOTS.md, provider-less learned-order case), branch fix/find-ref-reopen-flicker-8038, prbody/8038f-fix.

takeover: 2026-12-23T15:27:29Z from 50e362a9ae0cd01eccf901bd04defe5671852ae4 by worker 99-U7
next: continue from next: above (fix the hang first)

update 2026-12-23T15:50:11Z (99-U7): the WIP test hang (existingBloc in find_ref_dialog_view_test) was abandoned: new tests in test/find_ref/find_ref_open_result_test.dart (reopen via the "open" button harness, _FakeRepository.searchTime 300ms, auto-responding provider): 3 tests all FAIL on dev 21adc85ec (rows vanish "- + -"). commit 74592a9fc on wip/fix-8038f-r (base dev 21adc85ec).
next: fix (dialog seeds _shownRefs from the bloc state; dispose clears only a pending external search; bloc tracks providers behind shown results, refresh keeps external rows when providers unchanged).

update 2026-12-23T15:52:10Z (99-U7): fix done, 3 new tests pass. commits (base dev 21adc85ec): test 74592a9fc, format 207175979, fix fa070b12a -> wip/fix-8038f-r2. RUNNING test/find_ref + plugin find-ref tests (105 files, bash /tmp/w/s8038.sh pattern: flutter test -j 4) branch then dev.
next: counts, ui_lint, merge-tree vs open PRs, real shots? (provider-less learned order), prbody.

update 2026-12-23T16:12:16Z (99-U7): branch fix/find-ref-reopen-flicker-8038 @ 0dbb71a1c pushed (test, format, fix; refresh no longer emits Loading). real app dev: reopen after opening a result -> rows=0 + spinner ~0.9s; branch: rows=5 every frame. RUNNING branch suite again (bloc changed).
next: rerun AFTER real app with final code, push qa-shots/8038-real, prbody/8038f-fix.

done: prbody/8038f-fix 6985059fecf78be32b99ad0a67af6e50182c6168 (READY; branch fix/find-ref-reopen-flicker-8038 0dbb71a1c7a2d5ddceb23a2e7657ac3879e8f212; shots qa-shots/8038-real dbdef1318) 2026-12-23T16:20:59Z
