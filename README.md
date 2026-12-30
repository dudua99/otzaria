ref8486c measurement: library v44-20261218123905, real worker, harness fv_harness_test.dart (of wip/fix-ref8486b-data), FV_RULES=1 FV_TOP=200 (every row up to the 100 cap).
both.txt = all.txt of wip/fix-ref8486b-data (19,764, author) + qa_queries.txt of prbody/ref8486b-qa (680, QA) = 20,444 lines, same order, same machine.
both_dev2.tsv = upstream/dev bcaafd11b; both_br2.tsv = fix/find-ref-responsa-siman-8486 @ 097463bdf.
sim2.txt = every changed query with סימן in place of תשובה/שאלה; sim2_dev.tsv = those on dev.
python3 cmpstrict.py both_dev2.tsv both_br2.tsv sim2_dev.tsv -> queries 20426 changed 289 added rows 438 bad 0 with dropped rows 4 (explained in prbody/ref8486c-fix BODY.md).
p_dev*/p_br* = 2,266 typing prefixes (prefix.txt of wip/qa-ref8486), two runs each side.
