READY
QA בלתי תלוי ל-7157rm (worker 00-C, 17.12). לא נדרשו קומיטים: הענף נשאר fix/remove-commentator-arrow-7157 @ ea4d42d37aa1864a6c9970152484fe8168b4863a (בדיקה bb48fa83f, הסרה ea4d42d37, מעל 389c137e4).
כותרת ה-PR: תיקון issue #7157 — הסרת החץ למפרש הבא מחלונית המפרשים. Refs #7157 (ה-issue מבקש חץ למפרש הקודם ועדיין פתוח; Y-PLONI ביקש בסגירת #7583 PR שמסיר את החץ).
שורש: 3f21f242d (#6223) הוסיף את החץ, ו-de07ed0bc (#7222) את החזרה מהאחרון לראשון. ההסרה מחזירה את חלונית ה-PDF בדיוק למצב שלפני 3f21f242d (headerIndexOut: {}). git grep נקי, כולל docs/integration_test/tool, וגם אחרי מיזוג עם dev העדכני.
scrollToCommentator נשאר בצדק: combined_book_screen.dart:4184 (הקליק ב"מפרשים מתחת") ו-commentary_list_base.dart:1287 משתמשים בו.
נשארו בכוונה, בלי שינוי התנהגות: (1) onPointerPanZoomStart → _cancelPendingNavigation (נוסף ב-8b2977c43 בשביל החץ). עכשיו הוא מבטל גלילת חיפוש/עוגן בתנועת משטח מגע, כמו onPointerDown/onPointerSignal. הבדיקות היחידות שלו היו בדיקות החץ שהוסרו, ולכן אין לו עכשיו כיסוי. (2) שתי שורות `_groupsReady = false` מ-3f21f242d בקורא הטקסט: הן מגינות על scrollToCommentator מפני אינדקסים ישנים. הסרה שלהן הייתה משנה התנהגות.
נכשל על dev: commentary_panel_toolbar_test.dart מהענף על upstream/dev e0293da15: 0 עברו ו-13 נכשלו. על הענף: 13 עברו.
סוויטות (flutter test -j 1 test/book_common test/pdf_book test/text_book/view test/settings/l10n): הענף אחרי מיזוג עם dev e0293da15 (מיזוג מקומי, לא נדחף): 4609 עברו, 0 נכשלו. dev: 4619 עברו, 0 נכשלו. ההפרש 10 = 11 בדיקות חץ שהוסרו (flat_items 2, toolbar 1, pdf 3 כולל 2 פרמטרים, anchor 5) פחות 1 שנוספה. ספרתי את זה בעצמי.
flutter analyze על כל הפרויקט אחרי המיזוג: נקי. dart analyze ו-dart format על 11 הקבצים: נקיים. ui_lint --check: תקין, ה-baseline לא השתנה.
התנגשויות: merge-tree מול dev e0293da15 נקי (dev התקדם 28 קומיטים מאז הבסיס, ולא צריך מיזוג). מול 48 ה-PR הפתוחים אין התנגשות חדשה. ‏#7528, #6554 ו-#3036 נוגעים באותם קבצים ומתמזגים נקי.
צילומים qa-shots/7157-real2 @ e98ebdba2, נבדקו בקוד בלי לפתוח תמונות: ההבדל בין לפני לאחרי (בהיר וכהה) כולו בתוך רצועה בגובה 20px של הסרגל (x 66–309, y 172–191). ספירת האייקונים ברצועה: 5 לפני ו-4 אחרי, בבהיר ובכהה.
להחלטת המתחזקים: אין. בדיקה ויזואלית מקומית לא נדרשת.
