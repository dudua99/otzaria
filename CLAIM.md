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
