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
progress 2026-12-24T22:54:32Z: wip 776ab52
- A (one notifier, wide): system tab weak ui_cpu 213->173 ms (-19%), reaction 233->207; normal ui_cpu 247->219; builds 5804/7083 -> 4912/5744 (A-*.tsv in wip)
- B (split notifiers versions/backup, system_tab_split.diff): widget test late rebuilds 4,013 -> 1,170; real-app B-after running (runB.log)
- big finding for next: switch per-book rebuilds 8,225 widgets incl. reader+library behind settings (58 BlocBuilder<SettingsBloc> w/o buildWhen; list in VERDICT)
next: B results -> commits (test, change) on perf/settings-btn-settings1 -> push -> prbody; maybe library tab late pass (_defaultLibraryPath setState unused in build)
heartbeat: 2026-12-24T23:00:47Z (loop)
heartbeat: 2026-12-24T23:15:49Z (loop)
done: prbody/btn-settings1-fix 85f5ca2 (READY perf/settings-btn-settings1 @856768b0e) 2026-12-24T23:19:31Z
