claim qa-6956v5
time: 2026-12-20T15:48:04Z
worker: U7 (99-U7)
what: independent QA per QA.md of prbody/6956v5-fix (fix/view-window-click-activates-6956 @ af60cb3aa)
instructions: QA.md + notes/6956v5.md
heartbeat: 2026-12-20T15:55:41Z
instructions: QA.md + notes/6956v5.md
wip: none (QA; branch fix/view-window-click-activates-6956 @ af60cb3aa)
done so far:
- new test fails on upstream/dev e928f85bb (LastActiveWindow stays primary, line 716)
- Linux needs libgtk-3-dev for super_native_extensions native build
next: flutter test -j 1 test/core/windowing test/app_scope on branch and base (worktree ../base)
done: prbody/6956v5-qa 42131ddf2 (READY; QA commit 27f5583cd on fix/view-window-click-activates-6956) 2026-12-20T16:04:59Z
