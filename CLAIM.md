claim btn-readerA3
started: 2026-12-25T09:09:43Z
worker: 00-W6 (unit 3)
instructions: WORKER.md + notes/round24.md + notes/btn.md + prbody/btn-readerA2-fix FILES.tsv
progress 2026-12-25T09:10:54Z: scenario a3_test.dart (a2 + 'copy paragraph', 'note from menu') in /home/user/w8168 on upstream/dev 6e64afe72; running normal --count-builds 1 launch
wip: wip/fix-btn-readerA3 5dad464
done so far:
- scenario a3_test.dart (a2 + copy paragraph + note from menu); 1 launch normal on dev 6e64afe72: copy paragraph 178 widgets / build 1.5 ms (fine); note dialog 3,308 widgets, build 11-20 ms, 36 frames = caret blink (fine); context menu 2,348 (known, A2 fix)
- FILES.tsv: commentary_copy_guard.dart, commentary_selection.dart read; combined_book_screen.dart ranges added
next: see HANDOVER.md in wip/fix-btn-readerA3 (highlight + dictionary need a selection first; page up/down via scroll-bar or Action; FILES from selected_text_restore.dart; weak numbers)
interrupted: 2026-12-25T09:23:37Z worker 00-W6 run budget (3 units, ~3 h) over; nothing uncommitted is needed; take over immediately
takeover: 2026-12-25T09:38:37Z from 31e19faa (interrupted, run budget)
worker: 00-D (unit 1)
next: read HANDOVER.md, continue
progress 2026-12-25T09:40:28Z: base upstream/dev 8e3de824c in /root/w/app (+probe files untracked from perf/action-probe-btn f1509e686); flutter 3.50.1 + setup_linux_probe_env.sh + fetch_real_library.sh --with-index running in background (/root/w/*.log); 5 reader agents reading the FILES.tsv "no" rows. next: highlight/dictionary/page up-down actions in a3_test.dart, then measure normal+weak
progress 2026-12-25T09:46:26Z: wip/fix-btn-readerA3 b34fca630: FILES.tsv complete (all rows yes). Candidates: C1 combined_book_screen.dart:3377/3506 hit test walks whole reader render tree on every mouse-down/right click (root = State context) -> itemContext; C2 :1892 eager buildReaderTextMarkSelection per right click. Base run going: /root/w/ap/base-n1 (normal, count-builds, a3_test.dart actions select drag/menu with selection/copy selection/page down/click line/context menu). next: numbers, then C1 fix + count test + 5x normal/weak.
progress 2026-12-25T10:02:25Z: base normal 1 launch pushed (wip a602a741a run00d/): select drag 120 widgets build<=12ms; menu with selection 1984 widgets build 5-7ms; copy selection 227 widgets; page down 1547 widgets build 4-7ms (probe expect fixed to leading edge); context menu 2348; click line 1570. Running instrumented local build (print in _findParagraphContaining, never committed) /root/w/ap/instr-n1 to size C1. Base bundle copy /root/w/bundle-base.
progress 2026-12-25T10:07:25Z: C3 implemented: wip/fix-btn-readerA3-branch 58ed1ea73 (2 commits on upstream/dev 8e3de824c: a6ee32398 test, 58ed1ea73 fix; lib +22 -1). Anchor hover preview open/close rebuilt every reader item (setState -> build clears _readerItems); now only the items of the old/new active anchor. Test 'חלונית עוגן בונה מחדש רק את שורת הסמן' in combined_book_screen_test.dart: dev 8/8 lines rebuilt, fix 1. next: instrumented C1 run (running), probe action 'anchor hover' on שולחן ערוך, אורח חיים base vs fix normal+weak 5 launches, related tests, merge-tree vs open PRs.
progress 2026-12-25T10:26:19Z: fix branch rebased hunk out of #8144 (didUpdateWidget line moved before super): wip/fix-btn-readerA3-branch 38ef186d2, merge-tree clean vs #8144 #8120 #8114 #7939. Related tests (84 files importing CombinedView) on fix: 1133 pass, 1 = helper without main. C1 rejected (67-150 us). Running base anchor open/close normal x5 --count-builds (/root/w/ap/anc-base-n). next: fix build same runs, then weak x5 both.
