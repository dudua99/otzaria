claim: fix-wincaret30
started: 2026-12-30T23:12:23Z
worker: 99-U8
what: wincaret30 feature: system caret follows the Dart caret on Windows (notes/pal30.md qa3012b)
wip: wip/fix-wincaret30 (not yet)
done so far: -
next: read notes
instructions: FIX.md + notes/pal30.md section qa3012b (wincaret30) + prbody/winreader30-fix TABLE row 5
findings: engine 3.50.1 text_input_manager.cc MoveImeWindow calls SetCaretPos only when ime_active_; Windows TextInputPlugin ignores TextInput.setCaretRect (framework sends it). flutter/flutter: no open issue found (search: windows caret magnifier / SetCaretPos / setCaretRect; #188274 closed = IME candidate for custom client).
plan: app-side: lib/core/windowing/windows_system_caret.dart (persistent frame cb, focused EditableText caret rect in physical px, send on change, park on blur) + runner channel otzaria/system_caret (SetCaretPos only if GetFocus is FLUTTERVIEW of that window, not while IME composing).
branch: feat/windows-system-caret-3012 from upstream/dev 87075345d
heartbeat: 2026-12-30T23:16:01Z
wip: wip/fix-wincaret30 713f6014d (branch feat/windows-system-caret-3012 pushed, 2 commits: test 3dbbf9f05, fix 713f6014d)
done so far:
- Dart service + runner system_caret.cpp; test/core/windowing/windows_system_caret_test.dart 9/9 pass
- Windows probe: tmp/caret30-run1 @ a8081d42b, run 52861509281 (matrix before/after) -> results tmp/caret30-out-{after,before}-52861509281 (caret.tsv)
next: read caret.tsv of both, related tests branch vs dev, merge-tree open PRs, BODY/VERDICT, delete tmp/caret30-* branches
heartbeat: 2026-12-30T23:24:45Z
- fix commit 3 baa38971f: runner files were ignored by .gitignore (run1 after failed at cmake). run2 52862696849 (after only) on tmp/caret30-run2; run1 before job still running.
- tests test/core/windowing: branch 489 pass 2 skip, dev 480 pass 2 skip. merge-tree 37 open PRs: no new conflict. ui_lint: 0 new. bench 5000-line field: no measurable cost.
next: read caret.tsv (tmp/caret30-out-before-52861509281, tmp/caret30-out-after-52862696849), write BODY/VERDICT, delete tmp/caret30-*
heartbeat: 2026-12-30T23:36:57Z
- commit 4 80dcd3992: resend on AppLifecycleState.resumed (engine recreates caret at 0,0 on WM_SETFOCUS). test 10/10.
- probe run4 52864644450 on tmp/caret30-run4 (both variants, ASCII driver, notepad step). runs 1-3 cancelled/failed (gitignore, PS 5.1 encoding).
next: read tmp/caret30-out-{after,before}-52864644450 caret.tsv; BODY/VERDICT; delete tmp/caret30-*
heartbeat: 2026-12-30T23:45:58Z
- run4 52864644450 after: driver never focused a text field (Ctrl+O focuses a button) -> inconclusive. run5 52867443551 on tmp/caret30-run5: clicks the MSAA 'editable text' node (settings search, find-ref, search).
- BODY draft ready (Windows table pending).
next: read tmp/caret30-out-{after,before}-52867443551 caret.tsv; finish BODY/VERDICT; delete tmp/caret30-*
heartbeat: 2026-12-31T00:05:56Z
- run5 after (tmp/caret30-out-after-52867443551 caret.tsv): caret follows in the real exe (settings search field, inside field rect, typing/home/end/arrows, park on tab, restored after notepad, hidden state 0x8000, LOCATIONCHANGE events). run6 52868088822 = before (dev) still building.
next: read before caret.tsv, finish BODY/VERDICT, push prbody/wincaret30-fix, delete tmp/caret30-*
heartbeat: 2026-12-31T00:24:40Z
- before run6 (dev): caret jumps once to field start bottom on click (engine IME path, ime_active_ from WM_IME_SETCONTEXT), then stuck while typing and after leaving.
- found race: engine moves caret on setMarkedTextRect (post-frame of EditableText) after our persistent cb. commit 5 72a4d8303: sync in post-frame registered in persistent phase. new test fails before / passes after. 11/11.
- run7 52871559524 (after only) on tmp/caret30-run7.
next: read tmp/caret30-out-after-52871559524, finish BODY/VERDICT (save caret.tsv files into prbody), delete tmp/caret30-*
heartbeat: 2026-12-31T00:35:07Z
heartbeat: 2026-12-31T00:47:59Z run7 building

takeover: 2026-12-31T08:02:40Z from 214ae73f2 (worker 00-A)
next: read run7 after + run6 before caret.tsv, finish BODY/VERDICT, push prbody/wincaret30-fix
heartbeat: 2026-12-31T08:03:24Z (00-A) run7 after read: caret follows (settings search field: type/home/end/arrows/back from notepad, parked on tab); run6 dev: stuck at field start. installing flutter for related tests on head 72a4d8303 vs dev aa70ad07f
heartbeat: 2026-12-31T08:29:25Z (00-A) related tests (test/core/windowing + main importers): branch 72a4d8303 508 pass 2 skip, dev aa70ad07f 497 pass 2 skip. analyze/format/ui_lint clean. merge-tree 42 open PRs: no new conflict. running cost bench (5000-line field); next: BODY/VERDICT -> prbody/wincaret30-fix
done: prbody/wincaret30-fix 370294238 (READY, feat/windows-system-caret-3012 @ 72a4d8303; tmp/caret30-* NOT deleted: branch delete 403 here) 2026-12-31T08:35:36Z (00-A)
