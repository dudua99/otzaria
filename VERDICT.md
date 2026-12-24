READY
Branch: perf/action-probe-btn @ 7bdcdab4a (one commit on upstream/dev 4d8293300; files only under tool/perf_probe/ and integration_test/; nothing in lib/). Fast-forward history: wip/fix-btn-harness.
The tool works in the real app (Linux profile build, Xvfb, Hebrew, 1280x800, library v44 with the prebuilt index). Measured: 10 of 12 actions on normal, 11 of 12 on weak (the binary measured is the tree of 7bdcdab4a). 'choose commentator' fails on both; 'in-book search' works on weak and timed out on normal (unstable setup wait).

Commands for the other units (from a clean cloud container, root):
  tool/perf_probe/setup_linux_probe_env.sh                     # once, ~10 min (packages, WPE SDK + bookworm sonames, he_IL locale)
  python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile
  tool/perf_probe/fetch_real_library.sh --with-index           # once, 4.3 GB download, SHA-256 from the release .manifest.json files
  tool/perf_probe/run_action_probe.sh --cpu normal --runs 5 --out before.tsv [--count-builds] [--only 'a,b'] [--idle 60]
  tool/perf_probe/run_action_probe.sh --cpu weak --runs 5 --out before-weak.tsv --no-build
  python3 tool/perf_probe/compare_action_probe.py before.tsv after.tsv
New action = a few lines in a scenario file (see integration_test/action_probe/examples_test.dart, README tool/perf_probe/ACTION_PROBE.md).
Needs: disk ~10 GB data (DB 7.4 GB + index 2.4 GB) + ~6 GB build; RAM 15 GB machine is enough; first build 15-25 min, rebuilds 1-3 min; one launch of 12 actions x 3 repetitions ~11 min (normal), ~20 min (weak).

Weak profile here: cgroup v1 cpu.cfs_quota_us=40000/100000 + cpuset 0 + memory 4G (written to <out>.work/manifest.txt). Calibration loop: normal 37-39 ms, weak 196 ms.

Noise (normal, two launches of the same build, one sample each, 20 action/phase pairs): |run1-run2| median 16% reaction, 15% content, 15% CPU, 27% longest UI block (max 60-69%); frame counts equal (median 0%). So: use --runs 5 and compare medians; a win must clear ~20% (the round24 rule) only with 5+ launches per side.

Important caveat: no GPU here. Flutter draws with Mesa llvmpipe on the CPU, inside the same process and the same CPU limit. Every frame is over 50 ms on normal; on weak the software raster eats most of the 40% core, so weak reaction/content times are an upper bound far above a real weak PC with a GPU. UI-thread numbers (ui_block_ms, rebuilds) and before/after deltas on the same machine are what to trust. Next improvement: report CPU without the llvmpipe-* threads (per-thread /proc is already read for --idle).

Not done in this run:
- Proof item 2 (a deliberate 100 ms busy loop in one handler shows +100 ms only there) was NOT run: no time left. Next unit should do it first (one local edit in a handler, 2 launches each side).
- choose commentator: the click on the commentator row does not activate it (content never appears); in-book search: on normal the search view did not appear within the 10 s setup wait (it did on weak). Both need a fix in examples_test.dart (the log prints the screen texts/tooltips at the failure).
- DB statement counts: no counter exists without a lib/ change (read_kb/syscr given instead). RSS after a forced GC: needs the VM service.
- Keyboard shortcuts: LiveWidgetController key simulation fails (null check) in the normal binding; scenarios click buttons.

Findings for the btn-* units (normal profile, real library):
- After almost every action the app is not quiet within 15 s (2.5-11 s CPU of the process tree). A big part is software raster; the rest needs btn-idle.
- ~32,000 read syscalls (syscr) in every 15 s action window, also for trivial actions: steady background polling = a lead for btn-idle.
- The integration-test binding (used by the older probes) forces semantics and draws ~10 empty frames/s while idle: numbers taken with it carry that cost.
Idle (weak, בראשית open, 30 s, nothing pressed): 2,500 ms CPU (= 21% of the weak core budget), 350 wake-ups, 10 frames, raster thread 1,740 ms, UI thread 250 ms, writes 44 KB: btn-idle should start here.
Table of the 12 actions: BODY.md and TABLE-normal.md / TABLE-weak.md; raw TSV in this branch.
