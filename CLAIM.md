claim: btn-reader3 perf
time: 2026-12-24T12:49:10Z
worker: 99-U8
instructions: notes/btn-reader3.md + notes/round24.md + notes/btn.md (sec 0, 11) + notes/btn-reader2.md
wip: wip/fix-btn-reader3 (none yet)
done so far: -
next: read notes, set up flutter + harness
heartbeat: 2026-12-24T12:54:52Z
wip: wip/fix-btn-reader3 86fe205fe (r3-local/: scroll scenario reader3_scroll_test.dart + instr.patch = local r3Counters in combined_book_screen.dart)
done so far:
- env: setup_linux_probe_env OK, flutter 3.50.1 in /opt/flutter, real library v44 + index fetched, app worktree on perf/reader-late-passes-btn-reader2 + probe files copied untracked
next: build+run instrumented scroll probe (normal, 1 launch) to measure waste: run_action_probe.sh --scenario integration_test/action_probe/reader3_scroll_test.dart --cpu normal --runs 1 --count-builds
heartbeat: 2026-12-24T13:09:54Z (loop)
heartbeat: 2026-12-24T13:13:50Z
done so far:
- MEASURED (instrumented, normal, 1 launch, 2,000 lines wheel scroll): ברכות 6,218 item builds, 4,218 identical to previous build (68%); 83 of 99 full clears = currentTitle change only (props diff idx 54). שו"ע או"ח 10,498 builds, 8,518 waste (81%), 216/232 clears = currentTitle. משנה ברורה 11,746 builds, 9,700 waste (83%) but via CombinedView.build() clear (_readerItems.clear() at top of build, ~line 4229) on every content range (502 content states).
- FIX 1 on perf/reader-scroll-batches-btn-reader3 @ 63ebf511d (test 9f16ffc67 fails before, passes after): currentTitle added to _withLineScopedFields (all readers of currentTitle in combined view read the live bloc state).
next: probe 5 launches dev b872addec / reader2 defe20601 / reader3 63ebf511d, --count-builds --warm 0, normal then weak; scenario r3-local/reader3_scroll_test.dart in wip (without the cv.r3Counters import for non-instrumented builds)
heartbeat: 2026-12-24T13:24:56Z (loop)
heartbeat: 2026-12-24T13:39:58Z (loop)
heartbeat: 2026-12-24T13:47:01Z
- counts (normal, --count-builds, 2,000 lines wheel scroll, line builds=SmartTextWidget): dev b872addec ברכות 6,889 / שו"ע 10,836 / משנ"ב 14,992; r3 63ebf511d ברכות 2,704 (-61%) / שו"ע 2,567 (-76%); all widgets ברכות 458,677->306,409, שו"ע 773,765->481,984. results in wip/fix-btn-reader3 results/
next: wait /root/w/measure2.sh (r3 normal timings, equality 200 places, weak both sides), then prbody/btn-reader3-fix
heartbeat: 2026-12-24T13:55:00Z (loop)
heartbeat: 2026-12-24T14:10:02Z (loop)
heartbeat: 2026-12-24T14:25:05Z (loop)
heartbeat: 2026-12-24T14:32:56Z
wip: wip/fix-btn-reader3 1cc2ff1ae
- r3 normal timings (5 launches): within noise vs dev (ui_cpu ברכות 10,884->10,803 ms, שו"ע 13,645->12,950; max_build 56->59, 54->47)
- related tests 85 files: 1,280 pass 0 fail on 63ebf511d
- equality scenario fixed (needs nav tap after AddTab); running 200 places on 63ebf511d
next: weak 5 launches r3 then dev: run_action_probe.sh --scenario integration_test/action_probe/reader3_scroll_test.dart --cpu weak --runs 5 --warm 0 --only 'scroll gemara,scroll shulchan aruch'; then prbody/btn-reader3-fix (draft results/BODY-draft.md)
heartbeat: 2026-12-24T14:40:07Z (loop)
heartbeat: 2026-12-24T14:55:09Z (loop)
heartbeat: 2026-12-24T15:10:11Z (loop)
done: prbody/btn-reader3-fix a04ca8f (branch perf/reader-scroll-batches-btn-reader3 @ 63ebf511d) 2026-12-24T15:13:38Z
done: prbody/btn-reader3-fix 5b6e2ae (+ weak numbers) 2026-12-24T15:32:12Z
