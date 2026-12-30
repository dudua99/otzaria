QA ref8486 data (library v44-20261218123905, harness fv_harness_test.dart of wip/fix-ref8486-data, FV_RULES=1 FV_TOP=50).
base = upstream/dev bcaafd11b, otzaria = branch fix/find-ref-responsa-siman-8486 @ e059f3583.
qa.txt: 1,062 own queries (17 responsa books with BOTH סימן and תשובה/שאלה headings, 9 books with תשובה/שאלה in the title, 80 responsa books with סימן only, 60 non-responsa books with סימן), x {תשובה, שאלה, סימן, סי, bare number}.
prefix.txt: 2,266 typing prefixes of 100 queries containing תשובה.
chk.py dev.tsv branch.tsv: an added row is "bad" when the same query with סימן in place of תשובה/שאלה does NOT give that row on dev.
