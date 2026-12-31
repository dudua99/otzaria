claim: qa-draft8581
start: 2026-12-31T12:38:26Z
worker: 00-D
instructions: QA.md + notes/dec31.md section draft8581 + SHOTS.md
plan: independent QA + real shots of fix/book-report-draft-saved-notice-8581 @ abdc03e3a
wip: none yet (QA, fix branch fix/book-report-draft-saved-notice-8581 @ abdc03e3a)
done so far:
- code read: _leave paths X/Esc/outside (onDismissRequest) + cancel + handoff -> message if hasContent; send -> none; discard -> none
- settings path checked: SystemSettingsTab -> ReportsCard('דיווחים') -> ReportDraftsSection; EN System/Reports ok
- finding: UiSnack.showSuccess without window: (second window) -> plan: capture AppWindowKeys.of(context) before pop
next: env setup (apt + WPE + library v41) running; then fail-on-base, related tests, shots
heartbeat: 2026-12-31T12:44:45Z
wip: wip/qa-draft8581 5f1f4d37f (QA tests: every way out + queued shows nothing)
done so far:
- new test fails on dev aa70ad07f (line 1320, notice not found), passes on branch
- QA test added: Esc / X / click outside -> notice; discard -> none; EN text; queued link report -> none
- env: apt deps installed, library v41 db unpacked to ~/.local/share/otzaria/books
running: /tmp/w/run_related.sh (related tests branch then base, logs /tmp/w/*.log) — re-run: flutter test -j 1 on the list in this script
next: WPE SDK + linux build for real shots (SHOTS.md), merge-tree vs open PRs
heartbeat: 2026-12-31T12:53:34Z
heartbeat: 2026-12-31T13:08:27Z (loop)
done: prbody/draft8581-qa d34734cdb (fix branch head 5f1f4d37f, shots qa-shots/draft8581-real 720fa1935, prbody/draft8581-shots 23c46a5a4) 2026-12-31T13:13:43Z
