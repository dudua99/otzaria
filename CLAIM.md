claim fix-7735
claimed: 2026-12-17T22:19:16Z by worker 00-D
plan: FIX.md + notes/7735.md — economy-mode button during indexing
wip: wip/fix-7735 (none yet)
instructions: /tmp/FIX.md + notes/7735.md
next: investigate SetEconomyIndexing sender history

heartbeat: 2026-12-17T22:27:58Z
wip: wip/fix-7735 60aa007a9
done so far:
- failing test 81577db35 (test/indexing/indexing_resource_mode_listener_test.dart, compile-fails on dev)
- fix 60aa007a9: lib/indexing/indexing_resource_mode_listener.dart + main_window listener; root 5beb7e1cc
next: related tests branch vs base, analyze/format/ui_lint, merge-tree, BODY/VERDICT

done: prbody/7735-fix f0c6ea3 (branch fix/economy-indexing-toggle-7735 @ 60aa007a9) 2026-12-17T22:37:08Z
