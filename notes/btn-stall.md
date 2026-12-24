# btn-stall — a stall of about 0.7 s that hits random actions on a weak computer (24.12, coordinator)

Found by btn-findref (prbody/btn-findref-fix VERDICT, last paragraph). On the weak profile the longest UI block of the SAME action with the SAME
number of built widgets has two values: find-ref open 96 or 802 ms, history open 113 or 835 ms, open a result 220 or 1,302 ms. So about 0.7 s of
UI-thread silence that is not part of the action. For the user this is "sometimes the button does not answer".
Tool: `perf/action-probe-btn` @ 9e9398c50; rules notes/btn.md (section 0 and 7), notes/round24.md.

Find the source, in this order, each with a proof and not a guess:
1. **The measuring itself**: the CPU limit of the weak profile (cgroup quota: when the quota of a period is used up, ALL threads stop), the software
   raster (llvmpipe) holding the only core, the probe's reading of /proc. Repeat the same action with: quota off but one core; no /proc reading;
   a plain Flutter app with an empty busy window. If the stall appears there too → it is the tool: write how to subtract it, fix the tool
   (fast-forward commit on `perf/action-probe-btn`), and re-state the numbers of btn-harness/btn-reader/btn-findref that were touched. Done.
2. **Garbage collection** of the main isolate: `--verbose_gc` / the timeline's GC events against the stall; which allocation wakes it (big strings of
   whole books, JSON, the library tree). Old-generation mark-compact of 100+ MB on a weak core is ~0.7 s. Then: who holds/creates that memory.
3. **Synchronous work on the UI isolate** outside the action: a debounce or timer that fires (settings write, tabs save, history save, sync check,
   update check, plugin events, log flush), a big reply message from an isolate that is deserialized on the UI isolate, sqlite on the UI isolate.
   Take the CPU samples of the main isolate in the stall window (vm service getCpuSamples) → function names with file:line.
Then the fix by the ladder of notes/btn.md section 3. If the fix is in a file with an open PR → describe it in "next, after #N".
Deliver: prbody/btn-stall-fix with VERDICT (SCOUT DONE or READY), the raw data and a table "stall seen / where from / proof".

## 24.12 12:50 — btn-launch already has a strong lead for step 1
prbody/btn-launch-fix VERDICT, candidates 1-2: in the samples with a 600-710 ms "UI block" the frame builds were 4-120 ms; the four llvmpipe threads used
13 s of CPU each. So it looks like the cgroup quota. Prove it (cpu.stat: nr_throttled / throttled_usec inside the window), then change the tool:
report `ui_cpu_ms` = CPU time of the UI thread itself (/proc/self/task/<tid>/schedstat before/after, longest continuous part per frame) and the longest
frame build (FrameTiming), pin the raster/llvmpipe threads outside the quota or give the quota to the UI thread only, and keep ui_block_ms as a side
number. Then run again: open text book, switch tab (15), history open, search submit, calendar next month → a corrected table in the VERDICT, so that
the other units know which actions are really over budget.
