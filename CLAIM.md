claim fix-7973
started: 2026-12-21T22:56:48Z
worker: 99-U1
instructions: FIX.md + notes/7973.md
heartbeat: 2026-12-21T23:01:29Z
- dev a1ec75174 real-app probe (v44, harness integration_test/findref_7973_test.dart local): a OK (Bavli #2 'מגילה הקורא עומד'), b OK, c OK, f 'חזון איש אוח' OK, 'חזוא אוח' 0 results (alias data), d FAIL: 'תוספות בק עד ב' -> Tosafot Shabbat קב, 'תוספות במ עד ב' -> Berakhot מב ; e (personal book) not yet tested
next: root cause of d (numeral parse of reversed letters?), e with a personal book
heartbeat: 2026-12-21T23:04:15Z (loop)
heartbeat: 2026-12-21T23:05:52Z
- probe2: 'תוספות ב"ק עד ב', 'תוספות על בק עד ב', 'רשבא בק עד ב', 'מאירי בק עד ב', 'רשבא במ עד ב' all -> daf קב/מב (book right or wrong, 'exact location not found'); 'תוספות בבא קמא עד ב' OK; 'תוספות בק' OK. Hypothesis: alias token בק stays in the location tail, reversed alt קב read as daf.
next: find tail computation (find_ref_repository remainingTokens), decide fix vs NOT READY research
