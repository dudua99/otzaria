NOT READY
MAINTAINER DECISION: since e963f3e35 (palmoni5, 18.10) a run that only ADDS books (personal / attached DB) no longer calls optimize (test "ספרים חדשים בלבד ברשימה — אינו מאחד"), and the engine's background merge never merges when the smallest segment is a singleton (engine #21, test the_background_writer_merges_only_the_smallest_level; the shipped v41 index has a lone 824-doc segment) -> segments pile up and every non-basic search slows (measured 1.3-2.3x at 42 vs 13 segments; basic unchanged; optimize restores). Fix ready: fix/index-compact-after-new-books-7783 @ 9e8ff3119 (test 4ea6fea0a, fix 9e8ff3119: optimize also after a run that wrote books; no-op up to 8 segments, measured 8 ms). Alternative: engine background policy uses select_level_to_compact.
NEEDS REPORT: number of segments in the reporter's index (<data root>/index/meta.json "segments" array length, or count of *.idx files). >8 (esp. dozens) confirms; <=8 rules this out.
מחקר שכבת האפליקציה של #7783 (7783c). אין PR.
- שכבת האפליקציה עצמה (gateway, ‏FRB, תבנית הדגשה, הדגשת 100 שורות, קריאת שורות מ-seforim.db): ‏5–30ms מעל המנוע בכל סוג חיפוש. אין בה עלות שקיימת רק בחיפוש לא-רגיל.
- dev זהה ל-0.9.98.3.
- הממצא: חיפושי ההרחבה מאטים עם מספר הסגמנטים, והחיפוש הרגיל לא. אותם 3,400 ספרים ממאגר מצורף: ב-13 סגמנטים ובהם 42 סגמנטים. ב-42 קידומות איטי פי 2.3, "חלק ממילה" פי 1.5–1.8, דקדוקיות, ארמיות, שגיאות כתיב ומקורב פי 1.3–2. אחרי optimize (‏21.8s, ‏42→8) הזמנים חזרו לרמה של 13 הסגמנטים ומתחת.
- נבדק שהמיזוג ברקע לא מאחד: מנוע עם writer פתוח ו-6 commits במשך 3 דקות, 42 סגמנטים נשארו 42.
- טסטים: test/indexing ‏541/0 ב-dev ו-542/0 בענף. analyze, ‏format ו-ui_lint נקיים. אין קונפליקט חדש מול PRs פתוחים (‏#6283 מתנגש כבר מול dev).
- לא נמדד: Windows, ציור ה-UI עצמו (המדידה היא דרך ה-repository האמיתי, לא דרך האפליקציה הרצה) ו-SearchPaintTrace.
- הרתמה, הלוגים והטבלה: wip/7783c.
- בדיקה ויזואלית: לא רלוונטי.
