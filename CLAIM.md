claim: fix-btn-readerB2
time: 2026-12-24T20:59:40Z
worker: 99-U1
instructions: WORKER.md + notes/btn-readerB2.md + notes/round24.md + notes/btn.md section 0
next: copy prbody/btn-readerB-fix ledgers, read text_book_screen.dart from 1600
heartbeat: 2026-12-24T21:00:48Z
wip: wip/fix-btn-readerB2 (scenario wipfiles/readerb2_test.dart; ledgers copied from prbody/btn-readerB-fix)
env: /root/w4 = upstream/dev 52d0fafb1 + merge of #8205 (local), probe from perf/action-probe-btn 86f7a0766 (uncommitted)
done so far:
- scenario: commentators submenu, links submenu, display panel open, display panel punctuation (book settled first)
next: weak --count-builds 1 launch (running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu weak --runs 1 --warm 2 --count-builds --out rb2-weak-1.tsv); read text_book_screen.dart from 1600
heartbeat: 2026-12-24T21:10:19Z
done so far:
- weak (probe f1509e686 = +fix for /proc race, pushed to perf/action-probe-btn): 'links submenu' (בראשית line 2, right click -> קישורים) = 72,801 widgets (~946 menu items x ~77), max frame build 1,707-2,297 ms, reaction 1.8-2.6 s. commentators submenu 6,403 widgets / 23-59 ms. display panel open 2,085 / 4.5-6.7 ms = fine.
- DB v44 links per source line: בראשית p50 59 p90 165 p99 374 max 2,004; ברכות p50 15 p90 49 max 347; שו"ע או"ח p50 25 p90 70 max 356
- cause: otzaria_context_menu builds every submenu child eagerly (Flutter SubmenuButton menuChildren -> Column); each link row = MenuItemButton + labelWidget FutureBuilder + hover preview wrapper
next: normal numbers (running), then decide: lazy panel for big submenus (structural, shared package) vs document as candidate
done: prbody/btn-readerB2-fix c61d57688 (PARTIAL: links submenu candidate documented; tool fix perf/action-probe-btn f1509e686) 2026-12-24T21:17:34Z
