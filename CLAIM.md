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
heartbeat: 2026-12-21T23:08:41Z
- debug (local print in _multiWordResults): correct hit 'תוספות על בבא קמא' rank=3 tail=[עד,ב]; competing hits via 'תוספות'/'רשבא' rank=1 tail=[בק,עד,ב] -> בק reversed (hebrewTokenAlternatives 2-letter swap) = daf קב. Checking full refs list (bloc state) whether correct result exists below.
next: write prbody/7973-fix research verdict (table)
heartbeat: 2026-12-21T23:14:41Z
wip: wip/fix-7973 46c1439ce (test 13080ee92 fails on dev, fix 46c1439ce)
- ROOT CAUSE d: _acronymSectionTokens (f2e34a53e) treats alias tail 'בק' of 'תוספות בק' (book 'תוספות על בבא קמא') as a section; TOC query [בק,עד,ב], 'בק' reversed (hebrewTokenAlternatives) = daf קב. Fix: tail that is the initials of the rest of the title (after 'על') is not a section.
- running: real-app fr5 on fix, suites test/find_ref + importers (paths /tmp/w/paths73.txt) branch vs dev
next: table + prbody/7973-fix (Refs #7973: b/a/c/f ok on dev, e untested, חזוא אוח = alias data)
heartbeat: 2026-12-21T23:19:16Z (loop)
done: prbody/7973-fix 063d93b315225f5a029cfd8ab6afa3e177ee0404 (2026-12-21T23:28:02Z) READY (Refs); branch fix/find-ref-acronym-initials-tail-7973 @ 46c1439ce; shots qa-shots/7973-real 400d411a9
