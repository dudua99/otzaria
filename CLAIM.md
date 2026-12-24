claim: fix-btn-nav3
worker: 99-U7
started: 2026-12-24T19:35:06Z
what: btn-nav3 perf (the rest of the navigation buttons)
instructions: WORKER.md + notes/btn-nav3.md + notes/round24.md + notes/btn.md
wip: wip/fix-btn-nav3 (not yet)
done so far: -
next: read notes/btn-nav3.md, env ready (flutter /root/flutter, library v44 cached, probe tools)

heartbeat: 2026-12-24T19:36:30Z wip: wip/fix-btn-nav3 (scenario btn-nav3/nav_test.dart with 3 new actions: toc search [N5], back after jump [N9], search result jump [N10]; ledgers copied from prbody/btn-nav2-fix). running: run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu normal --runs 2 --count-builds --only "next chapter,next segment,toc search,back after jump,search result jump" -> /home/user/ap/nav3-normal.tsv. Read so far: jump_aware_item_scroll_controller.dart (fine), reading_segment_navigation.dart 80-156 (fine), parallel_editions_service find (once per tab, fine), reader_back_button.dart (fine).
next: weak 2 launches, read remaining partial files.

heartbeat: 2026-12-24T19:51:55Z normal 1 launch done (wip btn-nav3/nav3-normal.tsv, --count-builds): toc search content 509 (220 ms debounce) 5,842 widgets = ~104 filtered rows; back after jump 135 ms 4,774 (84 reader lines); search result jump react 156 6,745 (70 reader lines; content n/a - expect fixed for weak); next chapter 101 / next segment 97, ~3,250 (40 new lines). All proportional to newly shown content.
running: weak 2 launches -> /home/user/ap/nav3-weak.tsv. Files read this run: toc_navigator_screen 200-744 (memoized, fine), companion_book_sync 120-407 (memoized, fine), split_book_next_part_button (Tanach parts only, fine), jump_aware..., reading_segment_navigation (fine), parallel_editions_service (once per tab).
next: weak results -> prbody/btn-nav3-fix (SCOUT DONE or PARTIAL).

heartbeat: 2026-12-24T19:57:53Z weak launch 1 partial: toc search content 475-565 (incl 220 debounce), max_build 10-88; back after jump reaction 514-595, max_build ~200, lag_wait 330-350 (background work after the setup's toc jump competes) -> lead for the next unit, not proven. Ledger draft /home/user/prb3/FILES.tsv.
next: rest of weak, write prbody/btn-nav3-fix PARTIAL with leads.

done: prbody/btn-nav3-fix 7d2c14c (PARTIAL, scout, no branch; lead -> next unit: weak next segment/chapter rebuild the reader list 4-5x). 2026-12-24T20:13:23Z
