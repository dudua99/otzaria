claim: fix-lib8012
time: 2026-12-23T16:04:21Z
worker: 99-U8
instructions: WORKER.md + notes/lib8012.md
next: read notes, inspect biographies data
progress 2026-12-23T16:06:11Z: years = biographies-app.json.gz (toldot-gedolei-yisrael v0.6.1) died.gregorian via otzaria-library/author_biographies.json (523 names). App parses only a plain year: 62 mapped names have "X (או: Y)"/"בערך" (incl. המאירי 1316 (או: 1306), ש"ך, טור, ר"ן, ראב"ע, ברטנורא), 11 have none. No toldot entry/link for בעלי התוספות. Downloading v44 DB seforim-schema7.db.zst parts to count books per author.
next: decompress DB, count books per era without year (40 biggest groups), check קובץ שיטות קמאי author, write prbody.
progress 2026-12-23T16:09:39Z: v44 DB analysed (/tmp only). תוספות=author "בעלי התוספות" unmapped, no toldot entry; מאירי mapped Q1920221 but died.gregorian "1316 (או: 1306)" rejected by LifeEvent.gregorianYear (app); קובץ שיטות קמאי author = editor הרב שלום מאיר יונגרמן Q7048013 d.2013. 72 unmapped catalog names have an exact-name toldot entry with plain year; preparing a conservative otzaria-library patch (author_biographies.json, ~37 names with a work-title match) + validator run.
next: build patch on otzaria-library main 061067cc, run validate_author_biographies.py, impact counts, write prbody/lib8012-fix.
done: prbody/lib8012-fix 25206492ddfa28e3c49b3025694905cf1e8ebdec (2026-12-23T16:12:34Z)
