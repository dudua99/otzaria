claim: lib-lib16r
started: 2026-12-17T03:06:48Z
instructions: cloud-notes LIB_BUILD.md + notes/lib16r.md (base: prbody/lib16b-seforim 5fb9898e)
wip: wip/lib16r (not yet)
done so far:
- claimed
next: apply 6805/6604/7556 patch sets on current SeforimLibrary otzaria head, tests, interplay
heartbeat: 2026-12-17T03:07:35Z
- branches pushed to dudua99/SeforimLibrary on upstream otzaria 616a2ab9 (git am --3way clean): 6805r 1ed0331f, 6604r 25ea3d52, 7556r c99568bc
next: unit tests per branch (sefariasqlite/otzariasqlite jvmTest), then interplay review
heartbeat: 2026-12-17T03:10:25Z
- interplay code review: 6805 '%' cleanup runs in SefariaBookPayloadReader walk (main + every edition walk), before encodeBareAngleBrackets (DirectImporter/VersionsImporter); Beit Yosef not in preferred_versions.txt. 7556: walk-level, Teshuvot Rashi not in preferred_versions.txt. 6604: no Havruta code change upstream; only #232 storage encode of '<' in Generator.kt — checking data (otzaria_latest.zip v43) for bare '<' in Havruta/Bavli books.
- running: /home/user/work/tests.sh (log /home/user/work/tests.out, tlog/*.log) = unit tests h6805/h7556/h6604/t*/combo/base
next: finish tests, data check, write PR_BODY files, prbody/lib16r
heartbeat: 2026-12-17T03:19:19Z
- tests so far: h6805 sefariasqlite 1315/0/0, h7556 sefariasqlite 1311/0/0; h6604 running
- data check (v43 inputs): no bare '<' in the 38 Havruta books (otzaria_latest.zip f8095103) nor in any Sefaria Bavli tractate / Yerushalmi Shekalim file (SefariaExport 2026-12-11_03-13-48688316753-1) -> #232 does not change Havruta pair inputs; no rebuild needed so far
next: finish tests, write PR bodies into wip/lib16r then prbody/lib16r
done: prbody/lib16r 4c4e1864 (2026-12-17T03:29:49Z) — 6805 READY, 6604 READY, 7556 READY; no rebuild (no interplay change)
