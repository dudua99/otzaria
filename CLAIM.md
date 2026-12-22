claim fix-7873
2026-12-22T07:29:39Z worker U1: fix per FIX.md + notes/7873.md -> prbody/7873-fix
instructions: FIX.md + notes/7873.md + notes/in/7873.md
wip: wip/fix-7873 (none yet)
next: read report_panel_widgets exportOfflineSendScript + 3 panels; design one script
2026-12-22T07:37:54Z progress:
wip: wip/fix-7873 af3cf34ea (test 2171c2ca7, fix af3cf34ea on upstream/dev 90016727e)
done so far: OfflineReportBatch + buildOfflineReportScript(batches) one script; services offlineSendBatch; header button in ReportsManagementDialog (trailing, maxWidth 280); per-panel export removed; new tests pass (bash+pwsh run vs local server)
next: fail-on-base, suites test/settings test/services test/app_report test/plugins/services test/reports (branch vs base), analyze/format/ui_lint, merge-tree, real shots of dialog header
