SCOUT DONE
btn-launch — partial unit: the 7 navigation-rail buttons and full screen measured in the real app (normal 2 launches × 3 samples, weak 1 launch × 3); no win found; nothing implemented. No branch, no PR.

Medians (release v44, Xvfb, no GPU; widgets = the builds repetition of --count-builds, two launches):
| action | reaction n/w | content n/w | ui_block n/w | widgets built (normal) | max frame build weak |
|---|---|---|---|---|---|
| ספרייה (nav library) | 92 / 1995 | 164 / 2691 | 53 / 684 | 3,147-4,524 | 10-72 ms |
| עיון (nav reading) | 114 / 2306 | 114 / 2306 | 41 / 296 | 2,150-2,182 | 64-72 |
| חיפוש (nav search) | 125 / 1201 | 125 / 1201 | 31 / 477 | 7,705-16,063 | 69-101 |
| איתור (nav find-ref) | 107 / 2106 | 107 / 2106 | 34 / 279 | 5,434-5,456 | 13-82 |
| כלים (nav tools) | 106 / 1768 | 194 / 2494 | 40 / 699 | 5,062-5,063 | 14-119 |
| הרחבות (nav extensions) | 95 / 1907 | 177 / 2685 | 30 / 710 | 3,767-3,800 | 4-62 |
| הגדרות (nav settings) | 89 / 1919 | 156 / 2486 | 41 / 178 | 1,519-1,526 | 4-95 |
| מסך מלא (full screen) | 99 / 1784 | 99 / 1784 | 36 / 627 | 3,108 | 67-85 |

Candidates looked at, all rejected:
1. Weak ui_block 600-710 ms for library / tools / extensions / full screen: the frame builds of the same samples are 4-120 ms; the rest is the cgroup quota (40 ms per 100 ms for the whole process) eaten by the llvmpipe raster threads, which starves the UI isolate. Drawing only → not reported as a budget breach (notes/btn.md §7).
2. CPU after each nav (2-10 s until quiet on normal): per-thread sampling (/proc/<pid>/task, 60 s) = llvmpipe-0..3 13.1-13.3 s each, DartWorker 6.0 s, main thread 4.3 s, raster 0.9 s. Mostly software drawing plus the background work of the setup's book open (reader passes, see prbody/btn-reader-fix). Not a nav cost.
3. A frame every 500 ms after nav search / nav library (1.1-1.7 ms build each, lasts as long as the screen is shown): the focused search / filter field's cursor blink (standard EditableText). With a GPU it is a tiny partial repaint; changing focus behaviour would change the UI → out of scope.
4. Root `BlocBuilder<NavigationBloc>` (main_window_screen.dart:4049) rebuilds the shell on every nav, but the pages are cached widget instances (reading, settings; library after its first visit), so they are skipped; 1.5k-5k widgets per nav are the rail animation (ScaleTransition/AnimatedDefaultTextStyle ×7 items × 7 frames), the newly shown screen and semantics. Nothing to remove without a UI change.
5. nav search builds 7.7k-16k because it opens a NEW search tab each time (the scenario starts from a book tab): legitimate work.

Ledgers: ACTIONS.tsv = 8 measured rows + all 138 handler lines of the unit's folders (not measured in this run). FILES.tsv = all 100 files of the unit (29,789 lines); 2 read, the rest only grep-scanned — the "read all lines" requirement of notes/btn.md §2 is NOT met; launch→first screen itself was already covered by p24-startup (dropped: <1 ms gain).
Tool note (same as btn-reader): the probe build stamp ignores untracked scenario/support files → `rm build/linux/x64/profile/action_probe.stamp` after editing them.
Reproduce: scenario-launch_test.dart + probe-local.diff + local-instrumentation.diff (this branch), commands as in prbody/btn-reader-fix BODY.md with `--scenario integration_test/action_probe/launch_test.dart`.
