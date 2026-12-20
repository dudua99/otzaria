claim: 2026-12-20T15:17:28Z worker U1
key: fix-6956v5
instructions: FIX.md + notes/6956v5.md (QUEUE line)
wip: wip/fix-6956v5 (none yet)
next: read notes, start from diag/link-target-6956v4 @ 35c7f4356
update 15:50Z:
done so far:
- read SDK 3.50.1 _window_win32.dart:417 (isActivated = GetForegroundWindow()==hwnd) and :558 (notify only on WM_SIZE/WM_ACTIVATE); engine host_window.cc HandleMessage -> window_manager.cc HandleMessage -> Dart synchronously.
- hypothesis: secondary created while app in background becomes thread-local active (WM_ACTIVATE with fg=stand-in -> activated=false x6); later mouse click only switches foreground queue, spwndActive already == secondary -> no new WM_ACTIVATE -> no notify. SetForegroundWindow after a deactivation does send WM_ACTIVATE.
next: fix = pointer-down in the view window marks it active (ViewWindowScope Listener); test in view_window_scope_test.dart; push to wip/fix-6956v5 and diag branch fast-forward.
update 2026-12-20T15:30:38Z:
wip: wip/fix-6956v5 31db6c123 (on diag 35c7f4356: test 9bb5c7463 + fix 31db6c123)
clean branch: fix/view-window-click-activates-6956 af60cb3aa on upstream/dev e928f85bb (test 14cb67e25 + fix af60cb3aa)
done so far: failing test 'לחיצה בחלון Dart מפעילה אותו גם בלי הודעת הפעלה מהבקר' fails on dev, passes with fix (view_window_scope_test 20/20)
next: run test/core/windowing + test/app_scope -j 1 on branch and base worktree ../base6956; analyze/format/ui_lint; merge-tree vs open PRs; push diag fast-forward; prbody/6956v5-fix
done: prbody/6956v5-fix aab5a25 (2026-12-20T15:38:18Z); branch fix/view-window-click-activates-6956; diag ff 31db6c123
