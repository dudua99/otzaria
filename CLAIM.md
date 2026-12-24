claim: fix-btn-nav4
time: 2026-12-24T20:22:04Z
worker: 99-U1
instructions: WORKER.md + notes/btn-nav4.md + notes/round24.md + notes/btn.md section 0
next: read notes, set up env
heartbeat: 2026-12-24T20:25:06Z
done so far:
- worktree /root/w4: branch perf/next-segment-rebuilds-btn-nav4 = upstream/dev 52d0fafb1 + merge of perf/reader-rebuilds-btn-reader3-qa (#8205) (local merge 98d0182b7)
- flutter 3.50.1 + pub get OK; setup_linux_probe_env.sh + fetch_real_library.sh --with-index running
next: build probe (nav_test.dart from prbody/btn-nav3-fix), weak --count-builds on next segment/next chapter; local debugPrintStack in buildOuterList
heartbeat: 2026-12-24T20:33:26Z
wip: wip/fix-btn-nav4 (scenario nav_test.dart with 'next segment warmed'/'next chapter warmed' + local-debug.diff, never committed to the perf branch)
done so far:
- step 1: dev+#8205 (98d0182b7) weak --count-builds 'next segment' = 14,307 / 13,992 widgets, ReaderLineBlock 161, ScrollablePositionedList 6 -> #8205 alone does NOT remove it
- CAUSE (NAV4DBG bloc onTransition + clear reason log): the probe's 'next segment' clicks ~0.7 s after opening בראשית; on weak the book-opening tail lands inside the action window: ApplyBookContentRange x2 + ApplyBookContentRanges (contentVersion+loadedLineFlags change) and _ApplyLinksWindow (links identity) each clear ALL reader items in buildOuterList -> 4 full rebuilds. The jump itself = 1 build (as on normal). The UI block at ~+1000 ms = the ApplyBookContentRange states.
next: confirm with 'next segment warmed' (book fully loaded + 3 s) weak count-builds; then candidate fix = per-item invalidation in buildOuterList when only flags/content ranges of other lines changed (and links window)
heartbeat: 2026-12-24T20:44:30Z
done so far:
- CONFIRMED: 'next segment warmed' (book fully loaded + 3 s) weak = 2,101 widgets, max_build 5.6 ms, no late block (vs 14,307 when the click lands in the opening tail). next chapter warmed 2,014. The jump itself is fine.
- the 4 extra full rebuilds = opening tail of the book: ApplyBookContentRange x2 + ApplyBookContentRanges (contentVersion/loadedLineFlags) + _ApplyLinksWindow (links). Three layers clear all items: text_book_screen rebuilds (TextBookScaffold x5), CombinedView.build() unconditional _readerItems.clear(), buildOuterList clear condition (held by perf/side-pane-reader-rebuild-btn-nav2 and #8205 hunks)
- now: measuring 'open text book' weak --count-builds base vs a LOCAL experiment (wipfiles/experiment-combined_book_screen.dart, never committed) to size the upper bound
next: write prbody/btn-nav4-fix (PARTIAL/SCOUT with the lead and numbers)
done: prbody/btn-nav4-fix 0f469b0bb (SCOUT DONE; tool repair perf/action-probe-btn 86f7a0766) 2026-12-24T20:59:20Z
