# speed45 (worker 00-C, 01.01)
Base upstream/dev ca66bd5a2. Scripts taken from wip/fix-idle32 + make_session3.py (book+pdf+calendar tabs) + run_idle3.sh.
build: measure/build.sh <worktree>; instrumented tree = measure/apply.sh on a copy (never commit).
run: measure/run_idle3.sh <bundle> <out.json> <0|1|2 current tab> launch:60,idle:600,hidden:180
lib v44 seforim.db sha256 71fa24b0dbc2cddfe24304faf365e788c23f80e2105a69500106cee35d905c2b (fresh download v44-20261218123905)
plain-cal: dev profile, tabs book+pdf+calendar, calendar visible, core 3: idle 600s 2.20 s CPU (0.37%, raster 1.80), hidden 180s 0.05 s
instr-cal: same + Zone counters: idle 600s 1.18 s CPU (0.20%), 4 frames; timers: session_context_snapshot 3s x200, report_queue_flush 5min x6, my_update_widget 2min+5min once; hidden 150s: snapshot x50 only, 0 frames
plain-book: current tab = book: idle 600s 0.97 s (0.16%), hidden 180s 0.05 s. Result: nothing to remove.
