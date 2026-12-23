claimed: 2026-12-23T09:18:37Z by worker 99-U9
what: lib2514 — otzaria-library#2514 OCR suspects, start with שו"ת ושב הכהן (נ→ל)
wip: wip/fix-lib2514 (none yet)
instructions: WORKER.md + notes/olib23.md section lib2514 + notes/in/otzaria-library_2514.md
next: fetch CSV gist + sparse clone otzaria-library

update 2026-12-23T09:20:51Z:
done so far: CSV via 'git clone https://gist.github.com/9b158adcb6ac081d7d981d11c085b17f.git' (gist.githubusercontent blocked); otzaria-library main 90e972a00 (= CSV base, file unchanged since). 889 rows שות ושב הכהן: all words present at the line, all one-letter נ→ל. Read all 889: 16 doubtful (correct form needs a 2nd letter: נוטל/ללוי/לכלל/לקבל/בנטילת...) + 14 person names → left; 859 accepted.
next: apply patch (per-occurrence), verify line count, random 60 re-read, write prbody/lib2514-fix

update 2026-12-23T09:21:46Z:
done so far: wip: wip/fix-lib2514 5f59a1f = patch (859 נ→ל, verified char-diff: exactly 859 changes, 1449 lines kept) + full table TSV + scripts. Random 60 second reading: all fit.
next: book 2 חזון איש חו"מ נזיקין (206) same flow; then write prbody/lib2514-fix (BODY/VERDICT) with whatever books are done

done: prbody/lib2514-fix 1913ad755712986cf9249f90c7f8c38c7f24873f (2026-12-23T09:24:24Z) — READY PARTIAL 2/18 books (wip/fix-lib2514 8ef98a9)
