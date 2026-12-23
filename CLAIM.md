claim: fix-8040e
time: 2026-12-23T12:54:37Z
worker: 99-U10
instructions: WORKER.md + FIX.md + notes/new2312b.md section 8040e + notes/in/8040.md
wip: none yet
next: failing widget test for Enter after typing in tab_search_menu.dart, then fix

update 2026-12-23T12:56:59Z:
wip: wip/fix-8040e 334d924a8 (= fix/tab-search-enter-first-8040)
done so far: test c(1) fails on dev; fix + 2 updated Y-PLONI assertions; tab_search_menu_test 31/31
next: suites branch vs base, analyze, merge-tree, shots, BODY/VERDICT

update 2026-12-23T13:01:07Z:
done so far: suites branch 396/0 vs dev 394/0; analyze/format/ui_lint clean; merge-tree no new conflict; BODY draft in session.
next: real-app shots per notes/linuxshots/SHOTS.md (env setup running: apt+WPE+lunar libs+libjpeg); harness integration_test/shots_8040_test.dart (local only); BEFORE=dev 5d9aabf7e, AFTER=334d924a8

done: prbody/8040e-fix abbbfec (READY; branch fix/tab-search-enter-first-8040 @ 334d924a8; shots qa-shots/8040-real 21c0b8a20) 2026-12-23T13:24:16Z
