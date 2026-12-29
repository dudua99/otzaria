qa-8437s (independent QA of prbody/8437s-fix), v44-20261218123905, real worker, FV_RULES=1 FV_TOP=50, harness wip/fix-8437r-data fv_harness_test.dart.
base = upstream/dev 26b643ca2; old = 286166744 (before 8437s); br = 0dd0e9fbc.
q.txt (2583, NEW set, classes in cls.tsv): every host of "X על <tractate/SA section>" in v44 (121) x extra word [nt = not a title: המבואר, מהדורא תנינא, ...; tw = IS a one-word title in the library: שבת, ברכות, טור, ב"ח, דרישה, פרישה, מזרחי, תמיד, הדרן, ...] x own sections + 2 foreign sections x random form (with/without quotes, with/without על) x random daf; commentary on a commentary ("X על רש"י/תוספות/הרי"ף/הרא"ש/השו"ע <sec>"); title word alone ("הגהות ב"ח ב"ק", "ב"ח ב"ק דף ל").
q2.txt (1445): short initial names (ב"ח, ב"י, מ"א, מ"ב, ש"ס, ר"ן, רש"ל, מהרש"א ...) x 17 sections/tractates x daf forms.
qfull.txt: the same queries with the initials replaced by the full tractate name (pairs.tsv): tells whether a new row is what dev already gives for the full name.
cmp.py dev.tsv br.tsv [cls.tsv] -> cmp1.txt (q), cmp2.txt (q2); fullcmp.txt = new titles not even in dev's full-name result.
