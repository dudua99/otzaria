lib8187 WIP. SeforimAcronymizer patches on dcbce5e (git am 000*.patch): test case first, then data.
scan.py <acronymizer.sql>: one-word quoted acronyms that collide with tractate-name prefixes.
patched.db for app checks = v44 seforim.db (sha of parts verified) with book_acronym rows deleted:
(1565,'עיר'),(1540,'עיר'),(1543,'עיר'),(1544,'עיר'),(1545,'עי"ר'),(1542,'ע"י') and inserted (1544,'עי"ר קידושין'),(1540,'עי"ר ראש השנה').
Comparison: fv_harness_test.dart from wip/fix-8301 (FV_REAL_ACR=1, real worker) on upstream/dev 5d32e38bf, qall = q8187.txt + 8301 q1.txt + wide.txt (5443 queries), top 8.
base.tsv.zst = v44, patched.tsv.zst = patched.db; diff.txt = python3 cmp.py base.tsv patched.tsv: 7 queries changed, all intended.
