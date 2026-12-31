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
