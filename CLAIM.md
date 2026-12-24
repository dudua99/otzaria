claim: fix-btn-settings1
time: 2026-12-24T21:39:59Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-settings1
plan: probe every button of the settings1 area, scout + fix if worth it
wip: wip/fix-btn-settings1 9a53662
done so far:
- env: flutter 3.50.1 at /root/flutter, probe setup, library v44 fetched (no index)
- scenario settings1_test.dart (in wip): settings open / 7 tabs / search type / switch per-book, book בראשית behind
next: probe run normal x5 --count-builds -> /home/user/ap/before-normal.tsv (running 2026-12-24T21:45:23Z); then weak
heartbeat: 2026-12-24T22:00:39Z (loop)
heartbeat: 2026-12-24T22:15:40Z (loop)
progress 2026-12-24T22:18:14Z: wip 0800bb3
- normal probe (index present, run-2..): tab switches 2.7k-7k widgets; system tab rebuilt 3x after open (SystemSettingsTab=3), library 2x
- candidate A: system tab late setState -> ValueNotifier _loaded + ListenableBuilder on version card + advanced card (diff in wip system_tab_loaded.diff); test system_settings_tab_late_rebuild_test.dart: dev = 4 full passes / 3,900 widgets after first frame
next: test after-change; weak probe run (queued after normal); then before/after --only 'settings tab system' x5 normal+weak
heartbeat: 2026-12-24T22:30:43Z (loop)
heartbeat: 2026-12-24T22:45:45Z (loop)
