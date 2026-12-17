claim: fix-7022f
worker: 00-D
claimed: 2026-12-17T09:42:16Z
what: fix CI red on PR #7649 (branch fix/report-send-owned-operation-7022) per notes/7022f.md, FF push same branch, result prbody/7022f-fix
instructions: FIX.md + notes/7022f.md
wip: wip/fix-7022f (none yet)
next: setup flutter, reproduce failing test
2026-12-17T09:53:10Z progress
wip: wip/fix-7022f 5b442b93c
done so far:
- reproduced: test 'returning from the app report form refreshes its tab badge' fails on 73c1601b4 (Flutter 3.50.1; needs apt libgtk-3-dev)
- root cause: test pops AppReportDialog with synthetic AppReportDeliveryResult; since 0437f6516 showAppReportDialog returns bloc result not pop value; no prod code pops with a result
- fix: test now fills the form + taps app-report-queue (real AppReportService); mutations (panel ignores result / showAppReportDialog returns null) fail it
next: suites test/settings test/app_report test/reports branch vs base, analyze, format, ui_lint, push FF to fix/report-send-owned-operation-7022, prbody
heartbeat: 2026-12-17T10:08:28Z (loop, suites running: /home/user/suite.sh)
heartbeat: 2026-12-17T10:23:30Z (loop, suites running: /home/user/suite.sh)
2026-12-17T10:33:49Z done: prbody/7022f-fix d88088e46c6aa95df69a21b384fd1158a466b828 (branch fix/report-send-owned-operation-7022 @ 5b442b93c, FF pushed)
