claim: 2026-12-29T15:18:46Z UTC by worker 99-U10
item: shot8453
instructions: FIX.md + notes/new29c.md
wip: wip/fix-shot8453 1abbbbf53
done so far:
- root cause: report bar is inside MaterialApp's TapRegionSurface -> its pointer down = tap outside for MenuAnchor/autocomplete field/context menu; fix = TapRegionSurface around content in AppReportCaptureHost (moved out of app.dart)
- test/app_report/view/app_report_capture_host_test.dart: 3 fail on dev, 5/5 pass on branch
next: run test/app_report on branch + base, analyze, ui_lint, real shots per SHOTS.md (visual? behavior only), write prbody/shot8453-fix
heartbeat: 2026-12-29T15:32:21Z
done: prbody/shot8453-fix b01d59769 (2026-12-29T15:40:27Z)
