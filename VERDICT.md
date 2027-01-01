READY
speed67: עוד 16 בוני הגדרות בלי buildWhen (הרשימה שנשארה ב-TABLE.tsv של speed62). ענף perf/settings3-0101 @ efd7f7222 על perf/settings2-0101 @ da076c0f1. יש בו 14 commits, 7 זוגות של בדיקת ספירה ואחריה שינוי של שורה אחת, וכל זוג עומד לבד.
כותרת PR (לזוג הראשון): ביצועים: שמירת הגדרה שאף ספר לא מציג אינה בונה מחדש את חלונית הקישורים. אין issue, ולכן אין Fixes. שייך ל-PR המאוחד של הביצועים.
לפני/אחרי ב-14 שמירות: קישורים 574->0, חיפוש בספר 1,386->0, טאב מפרשים 4,774->0, כרטיס בתצוגה המשולבת 5,292->0, מפרשי PDF 1,246->0, שורות צורת הדף 6,398->0, טורי מפרשים בצורת הדף 38,276->0. הספירה ב-debug ולא במילי-שניות. החיסכון הוא בטאבים הפתוחים בזמן שמירה, כמו ב-speed62.
3 מקומות נשארו מחוץ לענף כי היו יוצרים התנגשות חדשה עם PR פתוח. הזוגות שלהם עובדים ושמורים ב-wip/fix-speed67:
- pdf_search_screen (1,064->0): PR #8693 כותב מחדש את SearchResultTile. זוג 904c941fb + 61e3e4116.
- tabbed_commentary_panel (6,132->0) ו-talmud_daf_strategy (2,758->0): PR #8606 של Y-PLONI מעביר את הבונה הראשון ומוחק את _commentaryPane. #8620 יושב עליו. זוגות 26227bae3 + a00520cdc ו-c2408e130 + 808a5acec.
אחרי שהם ימוזגו צריך לבדוק שוב את הקוד החדש (שורה אחת במקום החדש).
איכות: חיפשתי מקרה אחד שבו המשתמש רואה משהו אחר. 22 השדות שמדלגים עליהם לא נקראים בכלל ב-lib/text_book, ‏pdf_book, ‏widgets, ‏tzurat_hadaf ו-text_display. כל בדיקה מוודאת שהגדרה שהמקום מציג עדיין בונה אותו. בונים שקוראים מצב מבחוץ (מצב הספר, רוחב) עדיין נבנים כשההורה נבנה. גופן המפרשים התחתונים בצורת הדף: נקרא מ-Settings, ושינוי שלו טוען מחדש דרך onSettingsChanged, בלי תלות ב-SettingsBloc.
בדיקות: test/text_book, ‏test/settings, ‏test/widgets/commentary, ‏test/tools/dictionary, ‏test/pdf_book ו-test/tzurat_hadaf עם -j 2. ענף ‎+8053 ~11 -2, בסיס ‎+8046 ~11 -2. אותם שני כשלים של root בשני הצדדים (personal_books_import_service, ‏orphan_library_service).
flutter analyze על כל הפרויקט: נקי. format: נקי. ui_lint --check: אין הפרות חדשות. pubspec.lock לא שונה.
merge-tree: נקי מול dev 32216a1b2. אין התנגשות חדשה מול 82 ה-PRs הפתוחים. נקי גם מול perf/round-0101, ‏refactor/round-0101, ‏refactor/split-round-0101 ו-tests/flaky-0101.
בדיקה חזותית: אין שינוי חזותי.
