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
