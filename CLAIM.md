claim: qa-re8307 by worker 00-B at 2026-12-29T06:13:51Z
instructions: QA.md + notes/new29.md section re8307
target: fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a
wip: wip/qa-re8307 (not yet)
done so far: (nothing)
next: setup flutter, check out branch, run touch target test on dev vs branch

2026-12-29T06:22:36Z
done so far: flutter 3.50.1 + libgtk-3-dev installed; touch target test: branch 21/21 pass; on dev (API-dependent width checks removed) the 8 touch cases fail at the tap step (Expected 1 Actual 0), 12 desktop pass
next: review visuals of touch split vs BarButton.icon, related suites branch vs base, analyze/format/ui_lint, merge-tree

2026-12-29T06:30:20Z
done so far: analyze/format clean on 18 touched files; ui_lint no new; merge-tree vs dev 4cadac8d8 clean; vs 54 open PRs no new conflict
running: related suite (30 files under test/ that mention BarSplitButton/reading_history_tooltip/responsive_action_bar/pdf_location_history/back-location), branch and base, flutter test -j 1, logs in scratchpad
next: compare counts, verify #8234 test fails on dev, write BODY/VERDICT (decision: touch width 67->101 for every split button)

2026-12-29T06:49:38Z
done: prbody/re8307-qa 091075e (READY, no new commits on fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a)
