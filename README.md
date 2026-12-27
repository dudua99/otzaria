qa-lib8187 WIP (00-G). Patches = wip/fix-lib8187 65a35bf (git am on SeforimAcronymizer dcbce5e and on PR #150 head e3663a4: both clean).
validate-db passes on both; ownership cases fail 4 on dcbce5e (test fails before fix).
base.pairs/qa.pairs: (title, acronym) of every BookAcronyms row before/after: 6 rows leave, 2 enter, nothing else.
DBs: v44 seforim.db (sha parts ok); patched.db = 6 deletes + 2 inserts in book_acronym (same as author); exp.db = patched minus bare one-word terms ראש/שיר/מע/נד/חג/חו/מנח/עבו/דיר/באר/לשם/מה/שג (to count their effect).
run.sh <db> <out>: fv harness (real worker) on upstream/dev 5d32e38bf, qall.txt (gen.py: all prefixes of 63 tractate names + suffixes, removed forms, BODY aliases).
RESULTS: base vs patched: 729 queries, 34 changed, all of them queries made of the removed forms (diff_base_patched.txt). patched vs exp: only the 24 bare alias queries change (pe.txt).
