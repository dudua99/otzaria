# 7385 — facts from app report 593bad18 (read by the coordinator; technical facts only)
Report collected 2026-12-14 20:40Z, Windows 11 Pro build 26300, app 0.9.98+99803 — the fields exist, so the build INCLUDES d14c18b9a.
Window: physical 1920x1008, DPR 1.5 → logical width 1280. Reader: view "pageShape", commentators 3, lines 4507, removeNikud true. 2 TextBookTabs open.

## panZoomGestures (10, all tab=TextBookTab)
All ten are VERTICAL scrolls — none is a horizontal swipe attempt. minScale = maxScale = 1 in all (so (a) pinch rejection is NOT involved), swiped=false in all.
dx/dy/maxStepDx/maxStepDy/events/ms: 24/-242/6/65/25/375 · 34/-574/4/107/22/326 · 55/-583/6/78/19/304 · 14/-448/2/76/12/195 · 69/-536/7/53/31/448 · 9/-139/1/31/16/254 · 8/-184/1/10/36/512 · 21/90/2/82/76/1300 · 2/-74/0/11/17/260 · -3/-102/1/17/19/291.

## tabSwipes (5, all kind=trackpad, tab=TextBookTab, tabs=2, from 0 → to 0: NONE switched)
dx / dy / velocity / startPage / page:
1. -174 / 0 / 0 / 0 / 0
2. -333 / 13 / 0 / 0 / 0
3. 49 / 55 / 0 / 0 / 0.32
4. 723 / 39 / 0 / 0 / 0.28
5. 1044 / 95 / 0 / 0 / 0.36
Observations (facts, not a diagnosis): velocity is 0 in ALL five, and in #4/#5 the PageView moved only 0.28–0.36 of a page for 723–1044 px of finger travel at logical width 1280 → below 0.5 with zero velocity, so it snapped back. #1/#2 went toward the side with no page (page stayed 0). #3 has page > dx/width — record semantics may differ; check how dx/page are computed in the recorder before relying on the ratio.
For contrast only (different user/machine, split view, report of #7404): trackpad swipes dx -609 → page moved 0.51 and dx 1044 → 0.87, velocity ±8000, and they switched tabs.
So the question to answer from code + a measured test: in pageShape, why does the PageView receive only part of the horizontal pan and end with velocity 0 (e.g. another horizontal recognizer/scrollable in PageShapeScreen taking part of the arena or the drag delta; the drag starting late; PointerPanZoomEnd velocity lost)? Reproduce with a real PointerPanZoom stream shaped like #4/#5 (dx ~700–1000 over ~20–30 events) inside PageShapeScreen vs the regular view, and compare page progress + end velocity.

## errors.txt (not related to the swipe; do not chase here)
- 36× FlutterError "Null check operator used on a null value" at _LockSelectionEdgeAction._hasRtlSelectionEdges (lib/widgets/text/rtl_selection_shortcuts.dart:432, via :402 invoke), 2026-12-09..10. Only check read-only whether upstream/dev still has that null-check; report it in VERDICT as a separate item, do not fix it in this branch.
- Native crash / App hang entries exist — palmoni5's area, NOT analysed, do not touch.
