claim: fix-split40 by worker 00-C at 2027-01-01T06:26:53Z
instructions: notes/jan01.md section split40 + notes/dec31.md split31d/split32/split33 rules + FIX.md
wip: wip/fix-split40 (not yet)
done so far: -
next: read notes, pick files not touched by refactor/split-round-0101, split39, func42
progress 2027-01-01T06:33:40Z: base = refactor/split-round-0101 b81219b95 + merge split39 f2f30c489 + merge func42 e65c3d60a (local merges 93cf79ce1, 4f171bcbd, pushed on wip).
wip: wip/fix-split40 5b6dcc00d0
done so far:
- file 1 tikkun_pdf_exporter.dart 806 -> ~505: tikkun_export_options.dart, tikkun_export_column_selection.dart, tikkun_export_pagination.dart (3 commits, analyze clean)
- candidates (>=800, no open PR, not in stack / our branches since 27.12): developer_diagnostics.dart 830, app_report_service.dart 838, line_paginator 843
next: file 2 lib/core/diagnostics/developer_diagnostics.dart (frame stats top part), file 3, then proofs (split_check, refs, tests branch vs base 4f171bcbd)
progress 2027-01-01T06:35:35Z: wip/fix-split40 af454e4d26. 3 files / 6 commits done: tikkun_pdf_exporter 806->510 (options, column_selection, pagination), developer_diagnostics 830->653 (diagnostics_launch_mode, frame_stats; _round1 -> roundToTenth), app_report_service 838->795 (app_report_delivery_result). split_check: MISSING 7 = only the rename; names 34->34; ref counts equal for 24 names.
next: flutter analyze, ui_lint, related tests branch vs base 4f171bcbd (merge split39+func42 on split-round-0101), fork CI, Xvfb start, merge-tree vs 72 open PRs, prbody
progress 2027-01-01T06:40:28Z: branch refactor/split40 @ af454e4d2 pushed (final), base pushed as tmp/split40-base 4f171bcbd. flutter analyze whole project: No issues. ui_lint 0 new, baseline.json unchanged. merge-tree vs 72 open PRs: 0 new conflicts; clean with dev 1c6c0fe91.
running: fork CI Flutter Tests 53101641641 (branch) / 53101643560 (base); local 37 related test files -j2 branch then base (/tmp/w/both.sh, logs lost on takeover: re-run flutter test on test files importing the touched files)
next: compare counts, linux debug build + 80 s Xvfb start, TABLE.tsv, BODY/VERDICT -> prbody/split40-fix; delete tmp/split40-base after CI
done: prbody/split40-fix 9af18cfc8 (READY, branch refactor/split40 @ af454e4d2). Fork CI branch 53101641641 / base 53101643560: 18/18 jobs success each.
note: tmp/split40-base (4f171bcbd) could not be deleted from here (push delete: remote hung up; API delete: 403) - coordinator please delete.
