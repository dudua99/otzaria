# 4278r real-app pixel harness (99-U1, 24.12)
- run: tool/perf_probe/setup_linux_probe_env.sh from perf/action-probe-btn (once), then qa4278r/run.sh <variant> with a worktree at /tmp/w/pw holding integration_test/qa4278r_reader_pixels_test.dart; library = any v4x seforim.db symlinked (run.sh uses /tmp/w/sg/compact43.db).
- dev: then_dev.sh swaps lib to upstream/dev for the run.
- First numbers (bytes, area ~1091x577 phys, Genesis dpr 1.25): dev changes every 4 steps of 0.1 px (half the lines, ~42k bytes, k=0 best) = the breathing; branch changes only every 8 steps (= 1 phys px), but the k=1 match is not clean (60k): something static in the area? -> badrows logging added.
- Noise: two grabs at the same offset differ by 0-793 bytes (control line).
