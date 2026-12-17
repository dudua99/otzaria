claim: fix-7690c — worker 00-A
2026-12-17T23:53:43Z claimed: research 7690c per notes/7690c.md (compare our tab drag with Chromium public code; NO code) -> prbody/7690c-research
instructions: WORKER.md + notes/7690c.md
wip: wip/fix-7690c
next: writing BODY.md + VERDICT.md (findings in hand: threshold 1px vs 10px, Esc, capture-lost→dropOutside, multi-select, hysteresis, animation, keyboard move=new setting, single-tab window drag)
heartbeat: 2026-12-17T23:54:47Z
done so far:
- Chromium sources reachable via raw.githubusercontent.com/chromium/chromium/main/chrome/browser/ui/views/tabs/dragging/*.cc (tab_drag_controller.cc, tab.cc, tab_strip.cc read)
- our PR branch fix/tab-drag-no-activate-7690 @ 286767250 read (reading_tab_strip.dart, custom_title_bar.dart)
next: writing BODY.md + VERDICT.md (findings in hand: threshold 1px vs 10px, Esc, capture-lost→dropOutside, multi-select, hysteresis, animation, keyboard move=new setting, single-tab window drag)
heartbeat: 2026-12-17T23:56:51Z
