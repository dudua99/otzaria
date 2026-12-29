claim fix-hang-ticker
started: 2026-12-29T16:18:48Z
worker: U10
instructions: FIX.md + notes/hang29.md section hang-ticker + notes/in/5994.md
heartbeat: 2026-12-29T16:20:36Z
done so far:
- listener adds on TickerMode notifier: only Flutter mixins + reading_screen.dart:956 (paired remove) -> listeners == mounted ticker-provider states (census)
- acronyms case (#5994 comment 4.12, 0.9.98.3): dev has ec1339862 (per-card TickerMode, 9.11, #4705) + 392ec8ba7 (SuperListView, far jump builds <200 cards, #4766, 22.11); both not in 0.9.98.3
next: census test on ReadingScreen harness (test/tabs/reading_screen_scrollbar_tab_switch_test.dart copy): scroll/tab switch/open-close tabs, numbers per step; acronyms scroll census; N/2N/4N teardown timing
wip: wip/fix-hang-ticker 68f8b2ddd
done: prbody/hang-ticker-fix (NOT READY: no leak; acronyms covered by ec1339862+392ec8ba7)
