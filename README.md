ref8486 measurement: library v44-20261218123905, real worker, FV_RULES=1 FV_TOP=50, harness fv_harness_test.dart (from wip/fix-8437r-data).
queries = q8486.txt (1,054 targeted: random books with TOC "סימן N" / "תשובה N" / "שאלה N" / both, x {סימן, תשובה, שאלה, סי}, plus titles containing תשובה/שאלה) + q_all.txt of wip/fix-8437r-data (17,648) = 18,702.
dev = upstream/dev bcaafd11b; branch = fix/find-ref-responsa-siman-8486 @ e059f3583 (tree of wip/fix-ref8486 9cc90511f).
python3 cmp.py dev.tsv branch.tsv 0 cmp3.txt -> queries 18702 identical 18563 changed 139 (all contain תשובה/שאלה): 138 only added rows, 1 with dropped rows (תשובות מהרים שאלה ה: same order as dev gives for "סימן ה"). All 249 added rows are books under root category שו״ת.
