# speed34 notes (worker 00-D, 31.12)
- dev 7c7efc06c, Linux profile, Xvfb, v44 (no index), probe perf/action-probe-btn f1509e686 + quiet.patch + probe-frames.patch (local: per-BUILD-block log)
- library open: content ~330 ms, ui_cpu ~520 ms, but quiet ~8.5 s / process CPU ~8 s.
  Cause: RtlTextField's own cursor blink (Timer.periodic 500 ms, stops after 8 s, lib/widgets/text/rtl_text_field.dart:332):
  one frame every 500 ms, each rebuilds RtlTextField (69 widgets). threads: llvmpipe ~6.5 s (software GL), UI 0.5 s.
  = drawing of a designed blink; on a GPU this is cheap. Not a target (behaviour).
- library expand large (שו"ת > אחרונים): 12,950 widgets built; LibraryPanel rebuilt whole twice
  (+0 ms tap: _toggleCategory setState, 4,413; +286 ms drawer end onRowsChanged setState, 5,383).
- settings: open + every tab 100-215 ms ui_cpu, quiet 1-2 s.
