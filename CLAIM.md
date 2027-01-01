claim: fix-bm8237
worker: 00-E
time: 2027-01-01T12:16:05Z
what: check of two bookmark findings of rerepro0101 in #8237 (count PDF books with such bookmarks). No code.
instructions: notes/jan01.md section bm8237 + prbody/rerepro0101-fix
wip: wip/fix-bm8237 (not yet)
done so far: -
next: read rerepro0101 findings
2027-01-01T12:17:43Z heartbeat
done so far:
- rerepro0101 finding: personal PDF bookmark "סי' שא" not found by "סימן שא"; reversed visual order not found (p8237_test.dart)
- real PDFs of the library = talmud_bavli_latest.tar.zst (Otzaria/otzaria-library releases/latest, 470MB); HB catalog = Otzaria/otzar-HB_catalog
next: download, count outline titles with abbreviations (סי', ס', סעי') and reversed visual order (pdfium via python)
done: prbody/bm8237-fix 661ff6cea (READY check, no code: 0/5430 abbreviated or reversed bookmarks in the 38 library PDFs) 2027-01-01T12:19:06Z
