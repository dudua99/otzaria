lib8187 WIP. SeforimAcronymizer patches on dcbce5e (git am 000*.patch): test case first, then data.
scan.py <acronymizer.sql>: one-word quoted acronyms that collide with tractate-name prefixes.
patched.db for app checks = v44 seforim.db (sha of parts verified) with book_acronym rows deleted:
(1565,'עיר'),(1540,'עיר'),(1543,'עיר'),(1544,'עיר'),(1545,'עי"ר'),(1542,'ע"י') and inserted (1544,'עי"ר קידושין'),(1540,'עי"ר ראש השנה').
