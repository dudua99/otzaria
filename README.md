re8253b WIP (measurement only, never for a PR)
- re8253b_perf_test.dart -> integration_test/ (local only)
- run.sh <phase> <runs>: flutter drive --profile -d linux (Xvfb :99), library v41 DB + index in ~/.local/share/otzaria
- series.sh: alternates after (e74bf35cb) / before (29ee380c6), 3 launches each, 1 cold + 5 warm opens per launch
