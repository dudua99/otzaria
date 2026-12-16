NOT READY
ALREADY FIXED: Otzaria/LinkerToOtzaria main e6aeaa8 (palmoni5, 8.12: fix(linker) ציון "בפירקין דלעיל (דף יז:)" #6778) + 5c63fc4 (ypl, 10.12, PR #25 review fixes); relink 66ea4b1 (11.12 22:13Z) ran with engine_src=20e38687 = after 5c63fc4.
- הקישורים בגוף הטקסט מגיעים מ-LinkerToOtzaria (NER של ספריא + שחזורים ב-src/link_books.py), ולא מ-OtzariaLinker. OtzariaLinker הוא כלי ידני לקובצי _links.json.
- השורה שדווחה (ספר 2982, שורה 1315): רשימות שיעורים על יבמות כו. שמצטט את רש"י "ובפרקין דלעיל (דף יז:)".
  - השורש: ה-NER מחזיר NAMED "ובפרקין דלעיל" + NUMBERED, והמפענח של ספריא נכשל בזה. נוסף על כך "בפירקין" אינו שם פרק מזוהה.
  - e6aeaa8 מוסיף שחזור (‎_OWN_CHAPTER_RE, link_books.py:9487-9491, ‏6224) ובודק אותו מול ה-NER והמפענח האמיתיים: נוסף Yevamot 17b.
  - לפי הודעת ה-commit: על 576 שורות קורפוס לא אבד שום קישור קיים.
- "דלעיל (ד." בלי "פירקין" כבר היה מטופל לפני כן (tests/test_citation_plausibility.py:310, ‏208, ‏76).
- אימתתי על LinkerToOtzaria main @ 66ea4b1:
  - pytest tests/test_chapter_daf_recovery.py tests/test_own_chapters_attribution.py tests/test_citation_plausibility.py → 101 passed, 550 subtests passed.
  - הבדיקה test_own_chapters_before_the_relative_word_link_the_printed_address מכסה את #6778.
  - meta.json: engine fingerprint engine_src=20e38687fefd629a. לפי baseline/output_affecting_fingerprint_changes.json זה "after main 5c63fc4", כלומר כולל את PR #25.
- לא נדרש patch חדש ולא נדרש PR. אין באפליקציה שום סינון שמסתיר קישור LINKER לאותו ספר (ראו prbody/6778-fix).
- מה שנשאר לרכז, ולא הצלחתי לבדוק כאן: לא היה לי קובץ שחרור של הספרייה שנבנה אחרי 11.12. הדף releases/latest של github.com מחזיר 403.
  - הבדיקה: לפתוח otzaria://open/book/2982?index=1315 בספרייה שיובאה אחרי ה-relink של 11.12, ולוודא ש"דלעיל (דף יז:)" מקושר ליבמות יז:.
  - אם כן: לסגור את #6778 עם e6aeaa8 / PR #25.
  - אם לא: הבעיה בייבוא הספרייה ולא בלינקר.
- הערכת כמות של קישורים חדשים בקורפוס מחייבת relink על GPU (NER חי). הנתון הקיים היחיד הוא 576 השורות שבהודעת e6aeaa8.
