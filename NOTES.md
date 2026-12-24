btn-readerA2 WIP 99-U9: measuring tree = upstream/dev b95b92387 + merge of perf/reader-click-btn-readerA; scenario a2_test.dart (next/prev section, next/prev chapter, context menu); normal --count-builds 3 runs

## 99-U7 (24.12 20:35Z), ~25 min of work
Measuring tree: upstream/dev 1df534c09 + merge of perf/reader-click-btn-readerA fd68bff32 (local merge commit cb2647527, never pushed) + tool/perf_probe, integration_test from perf/action-probe-btn 6c34de0b1 + a2_test.dart (this branch). Script run-u7/a2run.sh.
Normal, 1 launch, --count-builds (run-u7/a2-normal.tsv, run-u7/log-a2-probe.txt):
| action | reaction warm ms | content warm ms | rebuilds |
|---|---|---|---|
| next chapter (ברכות) | 96-117 | 253-375 | 4,571 |
| previous chapter (ברכות) | 98-127 | 256-312 | 2,658 |
| context menu (right click on a line) | 121-125 | - | 2,348 |
| next / previous section (משנה ברורה) | FAILED: "Bad state: No element" in setup/act, 0 ms — fix the scenario first (likely firstItem() reduce on an empty list, or the tooltip 'הקטע הבא' differs; print the screen tooltips) |
Leads: a right click that opens a menu rebuilds 2,348 widgets (what rebuilds? --count-builds prints the types in the app log: run-u7 has only the probe lines); next chapter 4,571 vs previous 2,658 (why the asymmetry?).
Not done: weak, the other ~200 handler rows, FILES.tsv/ACTIONS.tsv continuation from text_range_edit.dart.
