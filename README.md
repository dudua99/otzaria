8437r measurement (v44-20261218123905, real worker, FV_RULES=1 FV_TOP=50, harness fv_harness_test.dart of wip/fix-8138c-data).
base = upstream/dev 26b643ca2; old = 8138c rebased on it (d37ffc36d); branch4 = fix/find-ref-tractate-initials-after-al-8138d (with the 8437r commits).
q_all.txt: 8195 writer queries (wip/fix-8138c-data) + 3601 QA queries (wip/qa-8138c, deduped) + 5852 new (names.txt x 10 section abbreviations x 4 forms), ranges in sets.txt.
cmp8437.py base.tsv old|branch4.tsv q_all.txt sets.txt detail.txt -> stats; (a) dev book with all query words (outside the section name) + full section name missing in branch; (b) new rows whose title lacks a non-section, non-number query word (heuristic, includes acronym matches); (c) top-1 transitions.
branch4 = final head 286166744 (repeat run identical). timing (base/branch in parallel): median 15.1 / 14.3 ms.
