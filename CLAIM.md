claim fix-7873
2026-12-22T07:29:39Z worker U1: fix per FIX.md + notes/7873.md -> prbody/7873-fix
instructions: FIX.md + notes/7873.md + notes/in/7873.md
wip: wip/fix-7873 (none yet)
next: read report_panel_widgets exportOfflineSendScript + 3 panels; design one script
2026-12-22T07:37:54Z progress:
wip: wip/fix-7873 af3cf34ea (test 2171c2ca7, fix af3cf34ea on upstream/dev 90016727e)
done so far: OfflineReportBatch + buildOfflineReportScript(batches) one script; services offlineSendBatch; header button in ReportsManagementDialog (trailing, maxWidth 280); per-panel export removed; new tests pass (bash+pwsh run vs local server)
next: fail-on-base, suites test/settings test/services test/app_report test/plugins/services test/reports (branch vs base), analyze/format/ui_lint, merge-tree, real shots of dialog header
2026-12-22T07:54:32Z progress:
branch feat/offline-send-all-reports-7873 @ 6f3e28850 (test 4cec62664, fix 185a875a8, format 6f3e28850) on upstream/dev 90016727e
done so far: fail-on-base ok; suites done (branch 4636/10/5 -> after plugin test fix all pass except 2 root-perm + flaky library_release_network_message (passes alone)); analyze/format/ui_lint clean; merge-tree: new conflict only with #7919 (plugin_reports_panel export callback)
running: real-app shots (local harness ~/shotenv/shots_7873_test.dart, not in repo)
next: shots before/after, qa-shots/7873-real, prbody/7873-fix
2026-12-22T07:59:26Z done: prbody/7873-fix fc2f9f85e (branch feat/offline-send-all-reports-7873 @ 6f3e28850, shots qa-shots/7873-real @ 390276e79)
