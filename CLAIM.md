claim shots-7961r
time: 2026-12-21T21:29:43Z
worker: 99-U7
what: real-app repro for #7961 on dev with library v44 (notes/linuxshots/7961r.md)
instructions: notes/linuxshots/7961r.md + notes/linuxshots/SHOTS.md
wip: wip/shots-7961r (none yet)
done so far: -
next: setup per SHOTS.md (flutter 3.50.1 at /opt/fl already installed), download library v44
heartbeat: 2026-12-21T21:31:07Z — setup running (apt/WPE: /tmp/w/env/setup.sh; library v44 download+sha: /tmp/w/lib/dl.sh). Harness plan: integration_test/shots_7961r_test.dart based on prbody/7977-shots harness; A daf-yomi button tooltip "פתח דף יומי", B alt-toc tab "כותרות" + Tur button, C SearchDialog via nav rail "חיפוש" then double-tap result card
heartbeat: 2026-12-21T21:34:35Z — env ready, library v44 verified+installed, first build+run started: bash /tmp/w/run.sh r1 ABC 900 (harness /home/user/base/integration_test/shots_7961r_test.dart, not pushed yet)
heartbeat: 2026-12-21T21:47:59Z — FINDINGS so far: A reproduced (ערכין לד: lands topLine 1236, "דף לד." is line 1239, TOC index correct 1239, title "דף לג:"); B not reproduced fresh (lands 2722 "סימן שיט", Tur opens שיט). Running r4 (trace + C via onDoubleTap). Logs /tmp/w/shots_r*/log.txt
heartbeat: 2026-12-21T21:54:49Z — A cause: ערכין לד is the last daf; list clamped at book end (1400x2000 lands 1216). C reproduced: search jump lands 1853@0.35 (title דף עד:) then reading position recomputed from 5% line 1849 -> title דף עד. ; B not reproduced. Final run: bash /tmp/w/run.sh final ABC 900
done: prbody/7961r-shots 64b575e + qa-shots/7961r-real 02a677281 (2026-12-21T22:00:44Z)
