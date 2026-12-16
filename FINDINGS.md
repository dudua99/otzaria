# 7316z interim findings (worker 00-B)
- Zayit app downloads latest release of kdroidFilter/SeforimLibrary (Zayit OnboardingBindings.kt:34). Otzaria app: Otzaria/SeforimLibrary.
- Otzaria/SeforimLibrary forked kdroid at 2026-06-18 (474 shared commits). Otzaria v1 (2026-06-25) was a first release with NO seed from kdroid buildstate (workflow: no prior release -> db_version=1).
- kd v1 (2026-06-01 catalog.pb) vs ot v1: ids 1..385 identical titles; from 386 differ (Chabad vs Breslov). Only 393 of 6923 unique titles share id.
- kd v3 (2026-10-12, current Zayit) vs ot v43: 393 of 7611 unique titles share id (5.2%).
- Zayit own stability kd v1->v3: 7125/7125 unique titles same id. Otzaria v1->v43: 6685/6699 same id; 14 books re-added with new id, old id deleted (not reused).
- zayit://book/X/line/Y: Y is a global line.id in Zayit; Otzaria maps it to ?index=Y (per-book index).
- Scripts: pbcat.py (catalog.pb decoder), extract.py, cmp.py, reuse.py
