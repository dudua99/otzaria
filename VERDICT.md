SCOUT DONE
btn-stall: the ~0.7 s "UI block" on weak is the measuring tool, not the app. Tool fixed: perf/action-probe-btn fast-forward e03f5e4f6 -> 68c650bb3 (3 code commits + doc, only tool/perf_probe and integration_test/support). No app branch, no PR.

Cause (step 1 of notes/btn-stall.md, proven, not guessed):
- On Linux the UI isolate runs on the GTK main thread (comm "otzaria"; engine fl_engine.cc FL_UI_THREAD_POLICY_DEFAULT = run on platform thread).
- There is no GPU: Flutter's raster thread (io.flutter.raster) draws with Mesa llvmpipe (in weak: no llvmpipe workers, cpuset = 1 core, so the raster thread rasterizes itself), inside the same cgroup quota (40 ms / 100 ms).
- During a stall the main thread is BLOCKED, not busy: new probe columns for the longest gap (UI thread schedstat + cgroup cpu.stat), e.g. history open warm#2: gap 812 ms = UI thread ran 18 ms, waited runnable 10 ms, the rest asleep; cgroup throttled 478 ms of it. External trace of the same moment (raw/trace-history-warm2-stall.tsv, 5 ms samples): main thread in futex (syscall 202) for 144 of 160 samples, raster thread used 310 ms CPU = the whole quota of 8 periods.
- gdb stacks taken when the main thread sat >250 ms in futex (4/4 captures, raw/stacks-main-and-raster.txt): gtk_main_do_event -> GTK draw -> libflutter_linux_gtk.so (FlViewRendererOpenGL draw: frame_mutex / wait_for_frame, fl_view_renderer_opengl.cc) -> glib futex; the raster thread at the same moment inside llvmpipe JIT code. I.e. the main thread waits for the raster thread's software frame, which is throttled with the whole process.
- Intervention: moving the raster thread (+ llvmpipe workers, LP_NUM_THREADS=3) out of the quota to cores 1-3 (stand-in for a GPU) removes the 0.5-2.2 s blocks: open text book ui_block median 1,254 -> 261 ms (10/10 -> 3/10 samples over 300 ms), reaction 2,855 -> 131 ms; history open 678 -> 193 ms (6/10 -> 0/10 over 300).
Steps 2-3 (GC, synchronous work on the UI isolate): not needed for the stall - in every gap the UI thread itself ran only 6-54 ms (lag_run_ms 1-54 ms in all 80 new-mode samples, raw/e-new.tsv + raw/w3.tsv), so no GC pause or sync job of 0.7 s exists. What is left of ui_block on weak is the UI thread waiting RUNNABLE (lag_wait_ms 66-236 ms median) while other threads of the app use the 40% core: CPU contention, real on a weak machine, mostly background work after the action (e.g. open text book: the gap is at ~3 s, after content at 0.3 s = reader passes, btn-reader2).

Tool changes (perf/action-probe-btn @ 68c650bb3):
1. 65c2a4c84 new columns: lag_ms, lag_at_ms, lag_run_ms, lag_wait_ms, lag_throttled_ms, ui_cpu_ms, max_build_ms, max_raster_ms, stalls_over100 (cost: 5 us per 2 ms tick = 0.25% of a core).
2. 859e7d714 + 82fd15f68 weak (cgroup v1): raster thread and llvmpipe workers in cgroup action_probe_gpu (no quota, cpus 1..n-1); --raster-in-quota = the old setup. manifest says which.
3. 68c650bb3 ACTION_PROBE.md: the columns, the GPU stand-in, how to read weak.
Tried and dropped: a 10 ms cgroup period (4/10 ms) instead of 100 ms, to remove the 60 ms pauses: no better (ui_block medians 236/248/136/167/220 vs 261/290/106/102/193 ms), raw/e-p10.tsv; not pushed.

Corrected weak table (5 actions of examples_test.dart, 2 launches x 5 samples, release v44, same binary; old = --raster-in-quota):
| action | ui_block median old -> new | >300 ms old -> new | reaction old -> new | content old -> new | max frame build new | UI thread CPU new | gap: ui ran / waited (new) |
|---|---|---|---|---|---|---|---|
| open text book | 1,254 -> 261 | 10 -> 3 | 2,855 -> 131 | 2,855 -> 310 | 98 | 541 | 22 / 223 |
| switch tab | 234 -> 290 | 1 -> 4 | 2,108 -> 335 | 2,108 -> 335 | 131 | 334 | 42 / 236 |
| search submit | 303 -> 106 | 5 -> 0 | 2,743 -> 258 | 2,743 -> 258 | 89 | 173 | 34 / 70 |
| calendar next month | 309 -> 102 | 6 -> 0 | 2,777 -> 155 | 2,777 -> 155 | 30 | 165 | 44 / 66 |
| history open | 678 -> 193 | 6 -> 0 | 1,964 -> 199 | 1,964 -> 199 | 89 | 546 | 15 / 158 |
findref_test.dart (raster out of quota, without llvmpipe workers yet; raw/w1 vs raw/w3): find-ref open 144 -> 98 (reaction 1,906 -> 655), find-ref open result 778 -> 386 (4,412 -> 640), history open 200 176 -> 108 (2,007 -> 642).
So which actions are really over budget on weak (UI thread work, not drawing): switch tab (frame build 131 ms, 290 ms block mostly waiting for the core) and open text book (98 ms build; the block is background CPU after the book is shown) -> btn-tabs2 / btn-reader2. search submit, calendar next month, history open: frame builds 30-89 ms, no stall.

Numbers to re-state: every weak reaction/content/ui_block in prbody/btn-harness-fix, btn-reader-fix, btn-findref-fix, btn-launch-fix, btn-tabs-fix, btn-library-fix was taken with drawing inside the quota: reaction/content are 3-20x too high and ui_block includes 0.5-2.2 s of waiting for software drawing. The bimodal values of btn-findref (96/802, 113/835, 220/1,302) are this stall. Normal-profile numbers and rebuild counts are not affected. Units that decide by ui_block on weak should re-run with perf/action-probe-btn >= 68c650bb3 (the probe prints the new manifest line "raster thread and LP_NUM_THREADS=3 llvmpipe workers outside the quota").

Reproduce: see BODY.md (commands); raw data in raw/, scripts in tools/.
