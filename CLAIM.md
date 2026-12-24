claim: fix-btn-readerB
worker: 99-U1
started: 2026-12-24T14:20:40Z
what: btn-readerB perf (notes/btn-areas.md section btn-readerB) — reader toolbar + context menu
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-readerB)
wip: wip/fix-btn-readerB (not yet)
done so far: -
next: ledgers + probe scenario for right click menu / submenus

heartbeat: 2026-12-24T14:23:17Z
done so far: worktree on upstream/dev 6e4af49ce (branch perf/readerB-scout, local), scenario integration_test/action_probe/readerb_test.dart (4 actions: right click, report dialog, export dialog, about dialog). Area = 22 files 11,597 lines + lib/book_common (40 files); 165 handler lines in the 22 files.
running: probe normal 1 launch --count-builds → /home/user/ap/rb-try.tsv
next: read results, push scenario+ledger draft to wip/fix-btn-readerB

heartbeat: 2026-12-24T14:34:40Z
wip: wip/fix-btn-readerB (folder btn-readerB/: scenario readerb_test.dart, rb-try.tsv, rb-FILES.tsv ledger draft)
findings so far (normal, real v44, 1 launch x 4 reps, base upstream/dev 6e4af49ce):
- reader right click (menu shown): content 224-281 ms, UI block 40-90 ms, 3,619 widgets incl. 35 ReaderLineBlock (all visible lines). WITH btn-readerA's fix applied locally (perf/reader-click-btn-readerA fd68bff32, exitSelectionMode no-op notify): 1,983 widgets, 0 ReaderLineBlock → covered by btn-readerA, do not fix twice; tell readerA's VERDICT. Remaining ~2,000 widgets = the menu itself; UI block still 41-80 ms normal → next: take apart the menu build (reader_context_menu.dart, dictionary/plugin entries).
- report error dialog: content 261-305 ms, 6,984 widgets; process CPU 11.2 s in 15 s (vs 3.4 s for right click) = 22 frames of the blinking cursor in the dialog, each a full software raster (no GPU). Standard Flutter cursor → record only (no-GPU users pay it). Chain before the dialog (error_report_dialog.dart 950-1111): resolveReportSource (DB) → getBookDetails → refFromIndex(tableOfContents) [btn-toc's pattern 1] → readLibraryVersion (Isolate.run, opens DB) — sequential awaits; time each next.
- export dialog: exportWholeBook (reader_export_actions.dart:70) awaits DivineNamesRepository.spansFor (DB) BEFORE showing the dialog, only to know hasDivineNames → candidate: use state.divineNames when its load completed (check the state has a 'loaded' marker; comment L79 says the background load may not be done).
running: export/about dialogs (scenario fixed: overflow tooltip 'עוד פעולות') → /home/user/ap/rb-try2.tsv
next: weak numbers (probe >= 68c650bb3), the menu build breakdown, the export candidate with a count test; ledgers ACTIONS.tsv for 165 handler lines; FILES: 22 files 11,597 lines + lib/book_common 40 files, none read in full yet.

interrupted: 2026-12-24T14:49:48Z run time limit of this worker (about 3 h) — nothing lost, everything is pushed.
wip: wip/fix-btn-readerB 84c0991 (btn-readerB/: readerb_test.dart scenario with 4 actions, rb-try.tsv + rb-try2.tsv normal, rb-weak.tsv weak (probe >= 68c650bb3), rb-readerA.tsv = right click with readerA's fix, rb-FILES.tsv)
weak, 1 launch (median of 3 warm): right click content 398 ms, ui_block 116, lag_run 14-45; report dialog content 332 (cold 605), 22 frames/15 s (cursor blink); export 125; about 136. Normal: right click 224, report 267, export 110, about ~110.
export candidate REJECTED: DivineNamesRepository.spansFor keeps an LRU of futures; the reader's background load already filled it → the await before the export dialog is ~0 (export content 110-125 ms).
next (in order): 1) right click: the ~2,000 widgets of the menu itself after readerA's fix (build the menu lazily? which entries read DB: dictionary entries, plugin entries, commentators/sibling submenus) — take apart with the builds list in rb-readerA.work log; 2) report dialog chain timing (error_report_dialog.dart 950-1111: resolveReportSource, getBookDetails, refFromIndex [btn-toc], readLibraryVersion) — cold 605 ms on weak is over budget; 3) submenus with DB reads (commentators menu, sibling commentaries, parallel editions); 4) profile editor (lib/text_display/view, 41 handlers); 5) ledgers: ACTIONS.tsv for the 165 handler lines, read the 22 files + lib/book_common.

takeover: 2026-12-24T18:08:58Z from 0fbbd56 by worker 99-U7
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-readerB)
next: set up env (flutter + probe), fetch wip/fix-btn-readerB, continue next step 1 (right-click menu build breakdown)

heartbeat: 2026-12-24T18:10:42Z worker 99-U7: env setup running (flutter 3.50.1 /root/flutter, probe env, real library v44 fetch). Worktree /home/user/rb on upstream/dev 50143c7e2 + probe files from perf/action-probe-btn 6c34de0b1.
reading: report dialog chain = resolveReportSource (resolveBook + DbReadWorker.lines) -> getBookDetails (getBookInformation also queries generation, discarded) -> refFromIndex(tableOfContents) [btn-toc owns] -> readLibraryVersion (Isolate.run + DB open).
next: local Stopwatch instrumentation of the report chain (never committed), probe 'report error dialog' weak x3.

heartbeat: 2026-12-24T18:17:14Z env ready (flutter /root/flutter, library /root/.cache/otzaria-real-library/v44-20261218123905). running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb_test.dart --cpu weak --runs 1 --only "report error dialog" (profile build first, ~20 min) with LOCAL [RBT] Stopwatch prints in error_report_dialog.dart + book_details_service.dart (never committed).
next: read [RBT] lines in app.log -> which part of the report chain costs.

heartbeat: 2026-12-24T18:31:09Z
findings (weak, probe >= 6c34de0b1, instrumented locally, 3 launches, report error dialog on בראשית): chain parts are dominated by frame interleaving (a PK lookup shows 0.6-103 ms wall). Cold: source 1.0-2.3 s (first DbReadWorker/repository use). Warm: source 5-190, details 1-110, ref (whole TOC read via effectiveBook.tableOfContents) 18-135 ms, libver 4.5 ms (cold 92). Logs: wip/fix-btn-readerB btn-readerB/rbt-weak1-chain.log.
candidate 1 (implementing): error_report_dialog.dart currentRef uses the open reader's state.tableOfContents (same book instance, non-empty) instead of reading the whole heading tree again (btn-toc left this place in its 'next' list). Branch perf/report-dialog-toc-btn-readerB (local, worktree /home/user/fix). Test group 'ErrorReportHelper.resolveReportTableOfContents' in test/text_book/view/error_report_dialog_test.dart. No conflict with open PR hunks (#8079 touches the file elsewhere).
next: test fail-on-dev/pass, commit 2 commits, harness on real v44 big book (מיקרופדיה תלמודית) for the TOC read time weak/normal, probe before/after.

heartbeat: 2026-12-24T18:38:39Z branch perf/report-dialog-toc-btn-readerB pushed (4131aeba2 test fails on dev, c57366b1d fix; lib +15). BEFORE weak big book (מיקרופדיה תלמודית, line 3, 'report error dialog big' in btn-readerB/readerb_test.dart): ref (TOC re-read) 0.97-1.12 s, content 1.13-1.72 s. Running 5 launches -> /home/user/ap/big-before-weak.tsv.
next: after build (fix applied in /home/user/rb), 5 launches weak; normal both sides; equality check in app (RBT_EQ env, local).

heartbeat: 2026-12-24T18:53:14Z BEFORE weak big book 5 launches done (wip btn-readerB/big-before-weak.tsv): content median cold 1,547 / warm 1,591 ms. AFTER weak running (/home/user/ap/big-after-weak.tsv): first samples content 300-820 ms.
next: equality run RBT_EQ=1 (local instrumentation prints [RBT] EQ), normal after x5, normal before x5, related tests (19 files importing error_report_dialog.dart) branch vs base.

heartbeat: 2026-12-24T19:07:34Z AFTER weak 5 launches: content cold 1,547->367, warm 1,591->714 ms (medians; wip btn-readerB/big-*-weak.tsv). Equality in app (RBT_EQ=1): 6 books, 234,296 line addresses identical (btn-readerB/eq-summary.txt). Running normal after x5 (--no-build) -> /home/user/ap/big-after-normal.tsv.
next: normal before x5 (revert fix in /home/user/rb, keep [RBT]), related tests branch vs base, prbody.

heartbeat: 2026-12-24T19:28:04Z all 4 sides measured (5 launches each, wip btn-readerB/big-{before,after}-{weak,normal}.tsv). content medians: weak cold 1,547->367, warm 1,591->714; normal cold 587->414, warm 557->359. Draft BODY/FILES/ACTIONS in wip btn-readerB/.
running: related tests (19 files importing error_report_dialog.dart) branch /home/user/fix then base /home/user/base.
next: prbody/btn-readerB-fix (READY + PARTIAL, rest -> btn-readerB2).

done: prbody/btn-readerB-fix 099fec6 (READY, PARTIAL unit: rest -> btn-readerB2). branch perf/report-dialog-toc-btn-readerB @ c57366b1d. 2026-12-24T19:34:29Z
