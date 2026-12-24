claim: fix-btn-readerA
time: 2026-12-24T10:51:01Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-readerA)
what: measure and fix every button of the reader area (btn-readerA)
progress 2026-12-24T10:53:53Z: env setup running (pinned SDK via tool/ci/setup_flutter_sdk.py into /opt/fl, probe setup_linux_probe_env.sh, fetch_real_library.sh --with-index). Scenario integration_test/action_probe/readera_test.dart written (wheel, scrollbar drag, line click, select drag, font, nikud, continuous). Code already caches reader items across selection change (combined_book_screen.dart buildOuterList _readerItems).
next: build probe, run --count-builds normal on readera scenario; pick candidates by widget counts.
heartbeat: 2026-12-24T11:10:43Z (loop)
progress 2026-12-24T11:13:35Z: wip: wip/fix-btn-readerA 26069bc (scenario readera_test.dart, try1.tsv). Probe normal 1 launch: wheel down 300px = 3771 widgets/7 frames; line click content ~390ms (300ms = EnhancedGestureDetector multi-tap timer; coordinator: leave reader alone, record only) and 3250 widgets; select drag 108 widgets; font bigger 2302; nikud 2176. scrollbar drag scenario fixed (thumbKey).
next: histogram run (local HIST print in action_probe.dart) for wheel + line click; find owner of widgets.
heartbeat: 2026-12-24T11:25:45Z (loop)
progress 2026-12-24T11:30:13Z: wip: wip/fix-btn-readerA 799449f
FOUND: every mouse click on a reader line rebuilds ALL visible line items (probe: 3215 widgets, 36 SmartTextWidget). Cause: SelectableRegion tap-up -> onSelectionChanged(null) -> _clearSelectionState -> TextSelectionManager.exitSelectionMode() notifies even when not in selection mode -> _onSelectionModeChanged setState -> CombinedView.build clears _readerItems. Fix: guard in exitSelectionMode (fix.diff). Widget test: SmartTextWidget rebuilds 50 -> 1, widgets 1594 -> 392.
next: count test in test/text_book/view/combined_view/selection_item_rebuild_test.dart (fail on dev), run related tests, branch perf/reader-click-btn-readerA, probe before/after normal+weak 5 launches 'line click'.
progress 2026-12-24T11:39:45Z: branch perf/reader-click-btn-readerA @ fd68bff32 pushed (test commit e7a37a7de fails on dev, fix commit). 707 tests in test/text_book/view/{selection,combined_view,reader_line} pass with fix. Running probe AFTER normal 5 launches 'line click,select drag' (out /tmp/gh/sc/after-normal.tsv; re-run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readera_test.dart --cpu normal --data real --runs 5 --warm 3 --count-builds --only 'line click,select drag').
next: probe BEFORE (git stash the lib fix in the probe worktree) normal 5 + weak 3 each side; full test/text_book suite; ledgers ACTIONS.tsv/FILES.tsv; prbody.
heartbeat: 2026-12-24T11:40:47Z (loop)
heartbeat: 2026-12-24T11:55:49Z (loop)
progress 2026-12-24T11:59:48Z: wip 00e6d84; after-normal done (line click 1605 widgets, was 3215). before-normal running (lib fix reverted in /home/user/wA, fixed copy /tmp/gh/tsm_fixed.dart). next: weak 3+3 launches line click with frame build-sum log; prbody.
interrupted: 2026-12-24T12:45Z the 5-hour usage limit stopped the run (12:04Z), its container is gone
next: read the HANDOVER paragraph in notes/btn-areas.md (end) (cloud-notes), then continue with what it lists as left
