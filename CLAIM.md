claim: fix-btn-search
time: 2026-12-24T09:31:26Z
worker: 99-U10
what: btn-search perf (every button of the reader area)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-search + prbody/btn-harness-fix
wip: wip/fix-btn-search (none yet)
next: read notes, set up env + harness
heartbeat: 2026-12-24T09:32:53Z
done so far:
- env setup running in background (setup_linux_probe_env.sh, flutter 3.50.1 to /opt/flutter, fetch_real_library.sh --with-index); base worktree = upstream/dev b872addec + uncommitted tool files from perf/action-probe-btn
- reading lib/search/bloc/search_bloc.dart (submit flow), view/full_text_facet_filtering.dart
next: build probe binary, run search actions normal; find candidates
heartbeat: 2026-12-24T09:37:23Z
done so far:
- env ready (/opt/flutter 3.50.1, probe env, v44 library+index in ~/.cache/otzaria-real-library)
- scenario integration_test/action_probe/search_test.dart (8 actions: open, type key, submit, submit large, load more, facet click, sort order, open result) - will be pushed to wip
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/search_test.dart --cpu normal --runs 3 --count-builds --out /tmp/w/ap/before-normal.tsv
next: read results, pick candidates
heartbeat: 2026-12-24T09:52:25Z (loop)
progress 2026-12-24T10:02:53Z: wip: wip/fix-btn-search 949dc7a (scenarios/search_test.dart + search_diag_test.dart; copy to integration_test/action_probe/, delete build/linux/x64/profile/action_probe.stamp before each run: untracked scenario files are not in the runner's stamp)
- finding: every open of the search dialog -> ~10 s CPU of the process (normal), not quiet for 9-15 s; per-thread: llvmpipe ~400ms/500ms for ~8 s, UI thread ~7% -> continuous frames. Diagnosing which widget animates (search_diag_test.dart).
- normal (1 launch): submit 'גמילות חסדים' content 230-290 ms, block 26-45; submit 'אמר רבי' content 250-344, block 39-103; facet click content 225-337, block 27-37.
next: diag result -> if a needless animation after dialog open: fix + count test; else SCOUT on rebuilds
heartbeat: 2026-12-24T10:07:26Z (loop)
progress 2026-12-24T10:20:26Z:
- rejected: cursor blink after the dialog opens (RtlTextField setState every 500 ms for 8 s, lib/widgets/text/rtl_text_field.dart:323): UI build 1.4 ms per blink frame (normal, unprofiled); the 10 s CPU is llvmpipe raster of the blink frames (drawing only).
- lead: 'search open' UI block 93-146 ms in about half of the opens (others 20-35). Next: VM CPU samples (search_prof_test.dart + /tmp/w/profdrive.sh: setFlag profiler=true over the VM service, getCpuSamples).
- NOTE: run b1 launch 1 is contaminated from 'search type key warm#3' on (profiler turned on by hand); use launch 2 only.
running: run_action_probe.sh search_test.dart --cpu normal --runs 2 --count-builds --out /tmp/w/ap/b1.tsv
heartbeat: 2026-12-24T10:22:28Z (loop)
progress 2026-12-24T10:36:42Z: wip 52453b9
- 'search open' CPU profile (6 opens, 112 s, VM service getCpuSamples; prof-search-open.txt in wip): app code tiny (blink 43 ms, SessionContextSnapshot 34 ms, FrameStatsOverlay 28 ms); the sync file reads are the probe's /proc sampling. The 150 ms block did not reproduce (29-35 ms) -> rejected, no app cause.
running: search_prof2_test.dart (submit, submit large, scroll to end, facet click, sort order) with the profiler on
next: decide candidates from prof2; clean baseline normal+weak for the table
heartbeat: 2026-12-24T10:37:30Z (loop)
heartbeat: 2026-12-24T10:52:32Z (loop)
progress 2026-12-24T11:02:44Z:
- profile of submit/facet/scroll/sort (prof2, 385 s): Dart side lean (list layout 162 ms total, parasha labels 51, filePath map 37 ≈ 2 ms per new tab); engine time is Rust (#8018, Y-PLONI) -> nothing in the app.
- FINDING: click on a result with the preview pane on waits for the double-tap timeout (InkWell onTap+onDoubleTap, tantivy_search_results.dart:1555/1566): content ~540 ms vs reaction ~125 ms (normal). Needs a UX decision (preview first, open on 2nd click = visible flash) and the file is in #8046 -> report only.
- scope filter typing: author LIKE < 1 ms on v44 (1180 authors); UI block at baseline.
running: base-normal (10 actions, 2 launches, --count-builds); next: weak 1 launch, then prbody/btn-search-fix SCOUT DONE
heartbeat: 2026-12-24T11:07:34Z (loop)
progress 2026-12-24T11:18:21Z: wip 1e2e9fb has VERDICT.md/BODY.md drafts (SCOUT DONE), FILES.tsv, ACTIONS.tsv, TABLE-normal.md, profiles.
running: weak run (search_test.dart, --cpu weak --runs 1 --warm 2 --out /tmp/w/ap/base-weak.tsv)
next: add TABLE-weak.md, push prbody/btn-search-fix (orphan: VERDICT.md, BODY.md, FILES.tsv, ACTIONS.tsv, tables, scenarios/)
heartbeat: 2026-12-24T11:22:36Z (loop)
done: prbody/btn-search-fix 905f89c70bdd52c48eff13dc92007e4edfef0166 2026-12-24T11:28:41Z (SCOUT DONE; wip/fix-btn-search has the same files + history)
