# speed34 notes (worker 00-D, 31.12)
- dev 7c7efc06c, Linux profile, Xvfb, v44 (no index), probe perf/action-probe-btn f1509e686 + quiet.patch + probe-frames.patch (local: per-BUILD-block log)
- library open: content ~330 ms, ui_cpu ~520 ms, but quiet ~8.5 s / process CPU ~8 s.
  Cause: RtlTextField's own cursor blink (Timer.periodic 500 ms, stops after 8 s, lib/widgets/text/rtl_text_field.dart:332):
  one frame every 500 ms, each rebuilds RtlTextField (69 widgets). threads: llvmpipe ~6.5 s (software GL), UI 0.5 s.
  = drawing of a designed blink; on a GPU this is cheap. Not a target (behaviour).
- library expand large (שו"ת > אחרונים): 12,950 widgets built; LibraryPanel rebuilt whole twice
  (+0 ms tap: _toggleCategory setState, 4,413; +286 ms drawer end onRowsChanged setState, 5,383).
- settings: open + every tab 100-215 ms ui_cpu, quiet 1-2 s.
- A/B real app normal (dev = c301c78bd with dev library_panel.dart; dev 4 launches, branch 5; warm medians; builds = count-builds rep):
  expand top: builds 3,833 -> 1,643; ui_cpu 130 -> 111; max_build 11.8 -> 4.7 ms
  expand large: builds 12,940 -> 6,593; ui_cpu 156 -> 150; max_build 20.7 -> 23.8 (noise)
  collapse large: builds 8,131 -> 3,235; ui_cpu 139 -> 145 (noise); lag_run 13.2 -> 3.9
- arrow key harness (zz_speed34_timing_test.dart, debug JIT, 15 rows, 3 runs each): dev 1,171 builds / ~25 ms per press; branch 184 / ~9 ms.
- run_action_probe.sh line 198 `| head -80` + pipefail = exit 141 with long logs: local `|| true`.
