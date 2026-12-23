claim offB-fix (worker 99-U8)
start: 2026-12-23T10:27:56Z
instructions: WORKER.md + notes/off23.md section offB + notes/in/offl_<N>.md
plan: Otzaria_Offline_update old files #443 #444 #421 #427 #436 #445 -> prbody/offB-fix
heartbeat: 2026-12-23T10:33:57Z
done so far:
- plugins #443/#444/#421: main has #335 superseded-build pruning (ca3f721 + e54950c, 27.11, after v0.30.0 20.11): 7 days instead of 60
- #436: PC vectors CURRENT+PREVIOUS: Otzaria app dev bae402b4e (#2467) retires PREVIOUS after open; engine retire_previous_semantic_generation since 7.2.0
- #427: mirror keeps 10 releases; #386 292cc1f (6.12) drops jump patches
next: download flutter 3.47.2, run plugins_manager #335 tests on main + v0.30.0 scenario test; write prbody/offB-fix
done: prbody/offB-fix b2a774bc4 (2026-12-23T10:38:56Z)
