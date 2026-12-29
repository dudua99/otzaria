claim: 2026-12-29T05:05:36Z worker 00-W5
item: 8385q (FIX.md + notes/new29.md)
instructions: FIX.md + notes/new29.md section 8385q
wip: wip/fix-8385q (to be created)
done so far:
- v44 db at ~/lib44/seforim.db (SeforimLibrary release v44-20261218123905 seforim-schema7.db.zst parts)
- PR #8385 head 796630d78 (base 68c5cad04) merges clean with dev 2f553ff46; cherry-picked on dev locally
- harness = wip/fix-8379:wip-8379/fv_harness_test.dart (FV_DB/FV_Q/FV_OUT env)
next: build >=5000 queries in families, run dev vs branch, diff, classify
heartbeat: 2026-12-29T05:09:08Z
- harness+12493 queries (families.tsv) on wip/fix-8385q @ ad90cabd5; needs apt libgtk-3-dev
- running: FV_DB=~/lib44/seforim.db FV_Q=queries.txt FV_OUT=full_{dev,br}.tsv flutter test test/fv/fv_harness_test.dart in worktrees of dev 2f553ff46 and dev+fix (cherry-pick)
- first finding: "מסכת שקלים דף יח" -> branch offers "מאירי על מסכת שקלים" (no plain Bavli Shekalim book?) = suspicious
next: diff full_dev vs full_br, classify
heartbeat: 2026-12-29T05:15:13Z
- round 1: 3891/12493 changed (3889 were empty on dev). labels: 3807 right, 47 wrong, 37 doubtful. Wrong classes: rank-2 'title contains' picks (מסכת שקלים->מאירי, מסכת תמיד->באורי הגרא, רי"ף על X->הגהות הב"ח, ש"ך יו"ד->הקדמת הש"ך), plus picks that equal dev's own top for the bare name (רש"ש X -> on Mishna, יד דוד -> on Rambam)
- fix: no partial offer when best rank == 2. test+fix: on dev wip-8385q 907dd4f10/552465105; on PR head: branch fix/find-ref-rosh-daf-8379-q a6faf039c/181a98070 (not pushed yet)
- wip/fix-8385q @ 473da12dd has data
next: full rerun dev vs new (full_br2.tsv), find_ref suite, analyze, push branch, prbody
heartbeat: 2026-12-29T05:32:29Z
done: prbody/8385q-fix 44f00af (READY; branch fix/find-ref-rosh-daf-8379-q @ 181a98070; wip/fix-8385q @ f6d49d576)
