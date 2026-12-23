claim fix-lib7997
time: 2026-12-23T09:25:27Z
worker: 99-U1
instructions: WORKER.md + notes/olib23.md section lib7997 + notes/in/7997.md
next: download newest SeforimLibrary DB, check tractate ordering in categories
heartbeat: 2026-12-23T09:37:23Z
done so far:
- v44 seforim.db downloaded (sha ok) to /tmp/w/db (not durable; re-download from release v44-20261218123905 seforim-schema7.db.zst.part-000/001)
- scan script finds 19 shelves with tractate-order inversions; verifying each
next: classify shelves, write prbody/lib7997-fix
interrupted: 2026-12-23T09:42:58Z result finished in the session container but the final push of prbody/lib7997-fix was blocked by the session's auto-mode permission check; waiting for the owner.
done so far:
- v44 DB scanned (all shelves + seder sub-shelves vs tractate order). Reporter's shelf (מרדכי) already in order in v44.
- still wrong in v44: חידושי הרי״מ (Sefaria values, ב"ב before ב"מ, נזיקין before נשים); חידושי אגדות/סדר קדשים כריתות=30 (should be 34); אליהו רבא/סדר טהרות נדה=7 זבים=8 (should be 58/60); 10 works whose סדר-subfolders are alphabetical (category_order 5..30, מסכתות קטנות 35).
- Tosefta shelves: explicit Sefaria order differing from Mishna order, left as open question.
next: rebuild the patch on otzaria-library main (ForDB/book_order.csv +10, category_order.csv +42) and push prbody/lib7997-fix
