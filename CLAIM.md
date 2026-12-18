claim: qa-7384v — worker 00-C
2026-12-18T04:09:56Z claimed: independent QA per QA.md of prbody/7384v-fix (fix/page-shape-unified-report-7384 @ 65b411e7d1) -> prbody/7384v-qa
instructions: WORKER.md + QA.md + QA_NOTES.md in prbody/7384v-fix
wip: wip/qa-7384v
next: setup flutter, read QA_NOTES, run tests
2026-12-18T04:14:48Z progress: flutter 3.50.1 at /root/sdk/flutter; diff reviewed (consistent with context_menu_utils commentary menu); running 71 related test files branch+base (list: grep -rlE 'page_shape/simple_text_viewer|reader_context_menu|context_menu_utils|link_target_report' test)
next: counts, fail-on-base, analyze/format/ui_lint, merge-tree, real shots per SHOTS.md
