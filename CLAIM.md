claim qa-rv24a
started: 2026-12-24T04:49:00Z
by: worker 99-U1
instructions: QA.md + notes/rv24a.md (review PRs #7939, #8144)
next: fetch PR heads, review diffs

heartbeat 2026-12-24T04:56:15Z: flutter 3.50.1 ready; PR #7939 new tests 36/36 pass. next: check zero-height regressions in line_scroll_controller for regular books; then #8144
heartbeat 2026-12-24T04:58:45Z: #7939 reviewed (no conflicts new, analyze/format/ui_lint clean, probes: empty lines non-zero height, hidden lines not in visibleLines). next: fail-on-base + related suites, then #8144 review
heartbeat 2026-12-24T05:01:47Z: #8144 new tests 29/29, analyze/format/ui_lint clean, no new conflicts with open PRs (3036 6220 6319 7528 7801 8046 8114 8118 8120). running: /tmp/runsuite.sh (test/text_book + test/data_providers, branch 7939 then base). next: fail-on-base both PRs, write prbody/rv24a-qa
heartbeat 2026-12-24T05:26:20Z: 7939 suites branch 4767/~3 vs base 4731/~3 (test/text_book+test/data_providers); fail-on-base: both PRs' new tests fail to compile on base. running /tmp/runsuite2.sh for 8144 vs base. next: VERDICT
done: prbody/rv24a-qa 32555c5 (2026-12-24T05:46:00Z)
