claim: 2026-12-29T05:05:51Z by worker 00-W7
item: re8307 (notes/new29.md section, FIX.md)
instructions: FIX.md + notes/new29.md#re8307
next: setup flutter, start

2026-12-29T05:09:30Z
wip: wip/fix-re8307 546e4a8e0
done so far: branch fix/pdf-back-touch-targets-re8307 = upstream/dev 2f553ff46 + cherry-pick of the 7 commits of PR #8307 (clean)
next: failing hit-test test (touch, 48x48 per part, both densities, RTL/LTR), then BarSplitButton touch targets

2026-12-29T05:14:55Z
wip: wip/fix-re8307 6d3f82ac2
done so far: BarSplitButton 48x48 per part when Theme.materialTapTargetSize==padded (android/iOS); toolbarWidth(compact,{touch}); ActionButtonData.touchToolbarWidth for the overflow math; test test/widgets/controls/bar_split_button_touch_target_test.dart (21 pass; touch cases fail on dev)
next: build clean final branch (test commit then fix commit), run related suites branch vs base, analyze, ui_lint, merge-tree vs open PRs (#8419), real shots

2026-12-29T05:31:10Z
heartbeat (loop): suites running: /tmp/w/run.sh (flutter test -j 1 on 129 related files, branch then base)

2026-12-29T05:42:36Z
wip: fix/pdf-back-touch-targets-re8307 5ce5ea96a (final branch, pushed)
done so far: 10 commits over dev 2f553ff46; branch suite 129 files: +2052 ~2 -4 (2 = tests tapping the split center, fixed in 5ce5ea96a, rerun 11/11 pass; 2 = support files without main); analyze/format clean; ui_lint no new; merge-tree vs 54 open PRs: no new conflict
next: base suite running (/tmp/w/run.sh second half), then BODY/VERDICT, prbody/re8307-fix

2026-12-29T05:46:12Z
heartbeat (loop): suites running: /tmp/w/run.sh (flutter test -j 1 on 129 related files, branch then base)

2026-12-29T06:01:14Z
heartbeat (loop): suites running: /tmp/w/run.sh (flutter test -j 1 on 129 related files, branch then base)

2026-12-29T06:05:52Z
done: prbody/re8307-fix 9f3c64a10 (branch fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a)
