claim: fix-8036a
time: 2026-12-23T13:06:16Z
worker: 99-U10
what: #8036 first arrow press after opening a book selects the first passage
instructions: WORKER.md + FIX.md + notes/new2312d.md section 8036a + notes/in/8036.md
wip: wip/fix-8036a (none yet)
next: read notes
update 2026-12-23T13:09:02Z:
done so far: test 1st commit + fix on wip/fix-8036a (branch fix/first-arrow-selects-passage-8036); new tests fail on dev ([1], []) pass on fix
running: related tests (/tmp/w/b8036.log)
next: real-app focus check after opening from library with search field focused; base run; BODY/VERDICT
update 2026-12-23T13:19:27Z:
interrupted: worker 99-U10 reached its ~3h run budget (not a crash). Take over immediately (75-min rule not needed: this line is the marker).
wip: wip/fix-8036a-v2 d5254d79c (USE THIS; wip/fix-8036a has the same code with an older fix commit message; v2 has the corrected one: root cause 3ca4b15f9, 13.10, "current = widget.tab.index; target = current + delta")
branch to create at finish: fix/first-arrow-selects-passage-8036 (base upstream/dev 5d9aabf7e)
done so far:
- commit 1 (test): 3 tests in test/text_book/view/text_book_screen_actions_test.dart group 'חיצים בין קטעים בלי קטע נבחר (issue #8036)' (+ helper _loadedState got 'int? selectedIndex = 0'). On dev: fail ([1] instead of [0]; [] instead of [0]); 3rd (selected on screen -> 1) passes.
- commit 2 (fix): _scrollByLines in lib/text_book/view/text_book_screen.dart: selected passage visible -> as before; otherwise target = widget.tab.index (both directions). Analyze clean. All segment buttons/shortcuts (toolbar prev/next, page-shape SimpleTextViewer, CombinedView) go through this one function; fixed-page (Daf) and plugin 'advance' untouched.
- related tests (35 files that mention text_book_screen.dart/_scrollByLines/navNext/PrevSegment, -j 1) on the branch: 651 pass, 8 FAIL, all in text_book_screen_actions_test.dart, all because they encode the OLD rule (first press moves one line from the reading position):
  #6022 'ממשיכים מהקטע הנבחר שעל המסך ולא מראש התצוגה' (expected [12] got [11]; expected 10 got 1)
  #1516 'במצב רציף הקטע הבא/הקודם זז שורת מקור אחת' (41 vs 40), 'גלילה ידנית מבטלת יעד ניווט ממתין' (17 vs 16), 'לחיצות רצופות על הבא מתקדמות קטע בכל לחיצה'
  #3909 4 variants 'החזקת ← אחרי קישור היא נקודת חזרה אחת' (expected 120/121, got 100 = NO movement: the stub _TestTextBookBloc only records events and never applies UpdateSelectedIndex, so with the new rule every press selects tab.index again)
  base run of the same 35 files was NOT done yet.
- part 2 (focus after opening from the library with its search field focused) NOT verified: harness focus_8036_test.dart (this branch) runs in the real Linux app (flutter test -d linux, Xvfb, WPE SDK per notes/linuxshots/SHOTS.md); tapping find.text('עירובין').hitTestable().last did not open the book (screen stayed library) -> open the book via the grid item / Enter instead.
next:
1. Decide per failing test: either the stub bloc applies UpdateSelectedIndex (emit copyWith(selectedIndex)) so repeated presses advance, and expectations shift by the one 'select current first' press; or (if that contradicts #1516/#3909 intent) stop with NOT READY 'MAINTAINER DECISION: first arrow selects the current passage changes the tested #1516/#3909/#6022 behavior'. Keep #3909 'one return point' semantics.
2. Re-run the 35 files on branch and on base (git worktree add ../base upstream/dev).
3. Part 2 focus check, then BODY/VERDICT per FIX.md (Fixes #8036 only if part 2 is fine).
takeover: 2026-12-23T13:28:49Z from e61f77c40 by worker 99-U10 (new run)
update 2026-12-23T13:35:00Z:
wip: wip/fix-8036a-v2 c786911b2 (commit 3: old-rule tests adapted; _SelectingTextBookBloc applies UpdateSelectedIndex in the #1516 group)
next: run actions test file on branch + 35 related files branch/base; part 2 focus check
update 2026-12-23T13:40:48Z:
wip: wip/fix-8036a-v2 0d661bd18 — decision: adapt old-rule tests (#1516 group uses _SelectingTextBookBloc that applies UpdateSelectedIndex like the real bloc; #3909 expects tapped+21; #6022 off-screen selected -> [top]). #1516 group: 10/10 pass.
running: 35 related files (git grep -l 'text_book_screen.dart|navNextSegment|navPreviousSegment|_scrollByLines' -- test) on branch and base (worktree of upstream/dev)
next: counts; part 2 focus check (library search field focused -> open -> arrow); BODY/VERDICT
update 2026-12-23T13:46:48Z:
running: real-app focus check (part 2): Linux build of wip head 0d661bd18 in a worktree + harness integration_test/focus_8036_test.dart (scenarios: Enter in library search field / double click card / single click; then ← ← → and log selectedIndex+focus). Env per notes/linuxshots/SHOTS.md (WPE SDK + lunar libs + libjpeg62, clang-14, DB v41). Re-run: flutter test integration_test/focus_8036_test.dart -d linux --dart-define=SHOTS_DIR=/tmp/w/shots
also running: 35 related unit test files branch/base
next: read [F8036] log; BODY/VERDICT
update 2026-12-23T14:01:38Z:
done: 35 related files: branch 661 pass 0 fail; base 656 pass 0 fail (+5 = new #8036 tests).
part 2 REPRODUCED in the real Linux app (fix branch): library search 'מסילת ישרים' -> ↓ (card focused, preview) -> Enter opens the book; then ← ← → select nothing (selected null -> null), focus is an unlabeled FocusNode outside the reader. The reader's plain-arrow keys live only in CombinedView/SimpleTextViewer onKeyEvent (_handleSideArrowNavigation); global handler has Alt+↑/↓ only.
next: find which node holds the focus after open (harness logs ancestor chain), fix the root so the reader gets the focus, test, rerun.
update 2026-12-23T14:16:10Z:
ROOT CAUSE part 2 (real app, debug prints): opening a book with commentary markers -> InitialLinksCover (af0c46f6f0, PR #7218, #6610) wraps CombinedView in ExcludeFocus while awaitingInitialLinks; combined _focusNode.canRequestFocus=false, initial requests dropped, focus parks on TextBookViewerBloc's outer _bookContentFocusNode (MainWindow restoreFocus -> requestBookContentFocus); when the cover lifts nobody refocuses -> plain ←/→ (CombinedView onKeyEvent only) dead.
wip: wip/fix-8036a-v2 853b28b3bb: CombinedView._focusReaderAfterInitialLinks (post-frame when awaiting true->false; only if primary focus is a non-scope ancestor of the reader) + widget test 'ספר שנפתח בהמתנה לציוני המפרשים' (fails without, passes with).
running: real-app re-check with the fix (/tmp/w/app)
next: real-app result; rerun 35 related + cover tests; split commits (test first); BODY/VERDICT
update 2026-12-23T14:24:15Z:
final branch pushed: fix/first-arrow-selects-passage-8036 @ 0b8a44a679 (3 commits: test 9ef4ed3c5 fails on dev 5/6; fix _scrollByLines 985eb040e; fix focus after cover 0b8a44a67).
real app (Linux, Xvfb, DB v41, 'מסילת ישרים' library ↓+Enter): dev: ← ← → selected null->null; branch: null->0->1->0. Logs /tmp/w/before_run.log, after_run.log.
running: 144 related files (/tmp/w/related2.txt = 35 + importers of combined_book_screen/initial_links_cover/CombinedView/focus_repository) on branch /tmp/w/final and base /tmp/w/base
next: counts, analyze/ui_lint, conflicts with open PRs, BODY/VERDICT
heartbeat: 2026-12-23T14:34:15Z waiting for 144-file run
heartbeat: 2026-12-23T14:46:34Z waiting for 144-file run; BODY/VERDICT drafted
done: prbody/8036a-fix a8e55f61f0cbe31daa0ef36d12f37924dd99f6d8 (branch fix/first-arrow-selects-passage-8036 @ 0b8a44a67, READY)
