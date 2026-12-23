claim: fix-lib8012
time: 2026-12-23T16:04:21Z
worker: 99-U8
instructions: WORKER.md + notes/lib8012.md
next: read notes, inspect biographies data
progress 2026-12-23T16:06:11Z: years = biographies-app.json.gz (toldot-gedolei-yisrael v0.6.1) died.gregorian via otzaria-library/author_biographies.json (523 names). App parses only a plain year: 62 mapped names have "X (או: Y)"/"בערך" (incl. המאירי 1316 (או: 1306), ש"ך, טור, ר"ן, ראב"ע, ברטנורא), 11 have none. No toldot entry/link for בעלי התוספות. Downloading v44 DB seforim-schema7.db.zst parts to count books per author.
next: decompress DB, count books per era without year (40 biggest groups), check קובץ שיטות קמאי author, write prbody.
