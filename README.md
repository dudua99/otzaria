ref8486c QA (third round): library v44-20261218123905 (seforim-schema7.db.zst parts), real worker, harness of wip/fix-ref8486c-data with one extra column (A = isUnitAlias) on the branch, FV_RULES=1 FV_TOP=500.
q.txt = new QA set, 1,890 queries (gen seed 30121; 14 shared with both.txt of wip/fix-ref8486c-data).
own_base = upstream/dev bcaafd11b on q.txt; own_v3 = fix/find-ref-responsa-siman-8486 @ 93aae7dab on q.txt.
both_base / both_v3 = the same on both.txt (20,444, author + round-2 QA). both_base is identical to the author's both_dev2 (0 changed queries).
sim_own.txt / sim_own_dev = every changed query of q.txt with סימן instead of תשובה/שאלה, on dev.
python3 cmp.py own_base.tsv own_v3.tsv -> changed 451, devorder-broken 0, max 100 rows, 6 queries with dropped dev rows.
python3 cmpstrict.py own_base.tsv own_v3.tsv sim_own_dev.tsv -> bad 0;  cmpstrict.py both_base.tsv both_v3.tsv sim2_dev.tsv (of wip/fix-ref8486c-data) -> bad 0.
