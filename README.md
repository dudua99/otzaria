ref8486b measurement: library v44-20261218123905, real worker, FV_RULES=1 FV_TOP=50, harness fv_harness_test.dart (same as wip/fix-ref8486-data).
all.txt = author set of ref8486 (q8486.txt + q_all.txt of wip/fix-8437r-data, 18,702) + qa.txt of wip/qa-ref8486 (1,062) = 19,764, same order on both sides, same machine.
all_dev.tsv = upstream/dev bcaafd11b; all_br.tsv = fix/find-ref-responsa-siman-8486 @ 6050520a9 (tree of wip/fix-ref8486b).
simvar_all.txt = every changed query with סימן in place of תשובה/שאלה; simvar_all_dev.tsv = those on dev.
python3 cmpstrict.py all_dev.tsv all_br.tsv simvar_all_dev.tsv -> queries 19755 changed 196 added rows 237 bad 0 with dropped rows 2.
python3 chk.py (wip/qa-ref8486) all_dev.tsv all_br.tsv -> bad 0.
p_dev/p_br = 2,266 typing prefixes (prefix.txt of wip/qa-ref8486), last run of each side.
