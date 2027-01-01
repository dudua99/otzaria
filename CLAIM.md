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
