claim: qa-enpanel0101 by worker 00-G at 2027-01-01T23:59:58Z
what: independent QA per QA.md of prbody/enpanel0101-fix, branch fix/english-page-shape-0102 @ 01afe0832
instructions: QA.md + notes/jan01.md section enpanel0101
wip: wip/qa-enpanel0101 (none yet)
done so far: -
next: setup flutter, checkout branch, fail-on-base proof
2027-01-02T00:07:43Z progress:
- flutter 3.50.4 at /work/flutter; needs apt libgtk-3-dev (super_native_extensions build)
- fail-on-base: page_shape_settings_panel_test.dart base 60bc48b3b +24 -2 (new test + updated This Sefer count), branch 26/26 pass
- diff reviewed: all Hebrew literals in panel go through settingsText; arb no duplicate keys; generator output unchanged
next: related suite (/work/related.txt = l10n + page_shape + importers) branch vs base -j 1, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
2027-01-02T00:13:37Z progress:
- FOUND: branch conflicted with dev d568bacbf in settings_catalogs.g.dart (author said clean). Merged dev + regenerated: ec199c2b0 on wip/qa-enpanel0101
- FOUND: English text cut with ellipsis at real panel content width 318 (350 - 32 padding), Arial metrics: 'Highlight Related Commentaries', 'Second Bottom Commentary', 'No Commentary'. Scratch test test/zz_qa_scratch_test.dart (not committed)
- running: related suites (/work/suite.sh) branch (dev+8740+ours) vs base (dev merged into 60bc48b3b + new test)
next: shorten 3 translations ('Highlight Related', '2nd Bottom Commentary', 'None'), update test, re-measure, rerun panel tests; BODY/VERDICT
2027-01-02T00:20:10Z progress:
- pushed on wip/qa-enpanel0101: 1eea5eb56 test (no text cut in English at content width 318 with Rubik; fails before), d72196c41 shorter translations (Highlight Related, Right/Left/Bottom/2nd Bottom Column, None, Apply Page Width), 67dfe6bb0 en0101 test expects Apply Page Width
- panel test file 27/27 pass
running: related suites branch (/work/suite-branch.log) vs base (/work/suite-base.log), /work/suite.sh <wt> <name>
next: counts, merge-tree vs open PRs on final head, push to fix/english-page-shape-0102 (ff), BODY/VERDICT prbody/enpanel0101-qa
done: prbody/enpanel0101-qa 18b826bbaf46979fe4010b922815c870bdcc0103 (READY, branch fix/english-page-shape-0102 @ 67dfe6bb0) 2027-01-02T00:27:24Z
