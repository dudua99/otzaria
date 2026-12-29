claim: qa-re8307 by worker 00-B at 2026-12-29T06:13:51Z
instructions: QA.md + notes/new29.md section re8307
target: fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a
wip: wip/qa-re8307 (not yet)
done so far: (nothing)
next: setup flutter, check out branch, run touch target test on dev vs branch

2026-12-29T06:22:36Z
done so far: flutter 3.50.1 + libgtk-3-dev installed; touch target test: branch 21/21 pass; on dev (API-dependent width checks removed) the 8 touch cases fail at the tap step (Expected 1 Actual 0), 12 desktop pass
next: review visuals of touch split vs BarButton.icon, related suites branch vs base, analyze/format/ui_lint, merge-tree
