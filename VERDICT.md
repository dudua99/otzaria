SCOUT DONE
btn-search: nothing in the app side of search is worth a PR under the btn rules (each user action's Dart/UI work is far below 20 ms per action; the rest is the Rust engine (#8018, Y-PLONI) and drawing). One real finding needs a maintainer decision (S10 below). No branch, no code change in lib/.

Measured: real app, Linux profile build of upstream/dev b872addec + the action probe of perf/action-probe-btn (uncommitted), library v44 + prebuilt index, Xvfb 1280x800, Hebrew.
normal: 2 launches x (1 cold + 2 warm + 1 rebuild-count repetition) for 10 actions (TABLE-normal.md, base-normal.tsv); weak: 1 launch x (1 cold + 2 warm) (TABLE-weak.md, base-weak.tsv).
Weak caveat: every reaction/content on weak is 2.1-3.5 s, the same for trivial and heavy actions: one llvmpipe frame on 40% of one core. UI block on weak 89-1,086 ms with spreads of 108-802 inside the same action = the UI thread waiting for the core behind the raster threads, not app work. So weak gives no usable per-action number here; the decision rests on the normal numbers, the CPU profiles and the code (notes/btn.md 7: 'do not report a budget breach that is only drawing').
Scenarios: scenarios/search_test.dart (10 actions), search_diag_test.dart (frames/builds after the dialog opens), search_prof_test.dart + search_prof2_test.dart (VM CPU samples). Tools: thread_cpu_sampler.py (per-thread CPU of the app every 0.5 s), profdrive.sh + cpuprof_http.py (turns the VM profiler on over the VM service, reads getCpuSamples).

Ledgers: FILES.tsv (115 files, 37,301 lines; 12 files read in the hot paths, the rest NOT read in this unit, marked "no"), ACTIONS.tsv (10 measured user actions + all 141 handler lines of lib/search, lib/search_feedback, lib/indexing with a code triage; 11 of them are parameter declarations, 45 pass the callback up).

Candidates (normal profile unless said):
| # | action / place | number | verdict |
|---|---|---|---|
| S10 (= queue item btn-click300b, queued by the coordinator in parallel) | click on a result with the preview pane on (default): `InkWell(onTap, onDoubleTap)` lib/search/view/tantivy_search_results.dart:1555/1566 | click -> preview target set: 536 ms warm (565 cold), first frame 137 ms; ~300 ms of it is Flutter's double-tap wait (kDoubleTapTimeout) | NOT DONE: the only fix (preview on the first click, the reader on the second) shows the preview for a moment before a double click opens the reader = a visible change -> MAINTAINER DECISION; the file is in #8046 (mmichaelush) |
| S1 | open the search dialog: ~10.4 s CPU of the process and never quiet within 15 s | per-thread: llvmpipe ~0.4 s per 0.5 s for 8 s; UI thread 1.4 ms per blink frame (unprofiled FrameTiming) | rejected: drawing only. RtlTextField blinks by setState every 500 ms for 8 s (lib/widgets/text/rtl_text_field.dart:323, by design #af435688f); avoiding the rebuild saves ~1 ms per blink frame on the UI thread (< 20 ms per 8 s) |
| S1b | open the search dialog: UI block 93-152 ms in about half of the opens (two runs), 24-40 ms in the others | VM CPU profile of 6 opens (112 s): app code < 50 ms in total (blink 43, SessionContextSnapshot 34, FrameStatsOverlay 28); the sync file reads are the probe's own /proc sampling | rejected: no app cause found; did not reproduce with the profiler on |
| S5/S6 | submit (2,922 and 70,071 results) | content 271 / 255 ms warm, 533 / 443 cold; Dart side in the profile of 20 searches: facet counts 33 ms, filePath->Book map 37 ms (≈2 ms per new tab), parasha labels 51 ms | rejected: < 20 ms per action; engine = Rust, #8018 |
| S9 | sort order | 11,144 widgets built, content 255 ms | rejected: the cards are new content; the facet tree rebuilds 2-3x with equal output (executedQuery/isCounting in its buildWhen) but costs < 10 ms in the whole profile |
| S8 | facet click | 382 ms, 8,459 widgets | rejected: already client-side narrowing when all results are in hand, else one engine query |
| S3/S4 | scope filter typing | author LIKE < 1 ms on v44 (1,180 authors); block 26 / 70 ms (noise 39-117) | fine on normal; weak in TABLE-weak.md |
| S2 | typing in the query field | one Hive put + word split per key | fine |

Next (not done here):
- submit: the first frame of the results screen builds ~8,500 widgets (UI block 39 ms warm / 81 cold on normal, ≈5x on weak). A per-widget breakdown is the next step; the files (tantivy_search_results.dart, search_dialog.dart, search_navigation_tree.dart) are in #8046 / #8072, so change only after them.
- S10 after the maintainers decide and #8046 is merged. FILES.tsv rows marked "no" (lib/indexing, lib/search_feedback, export, history menu, regex) were not read; the actions history of searches, regex, result export and the in-book search screen were not measured.
