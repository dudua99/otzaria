READY
שורש: ResponsiveActionBar מחליט לפי toolbarWidth המוצהר. כפתור בן הזוג (8d5db0628) וכפתור טור/שו"ע (b5eda3de5) הצהירו 132 קבוע; כשבן הזוג פתוח הכפתור נבחר והתווית מודגשת (bar_button.dart) ורחבה יותר → גלישה של 9.4px ב-maxWidth 220.
תיקון: BarButton.labeledToolbarWidth (TextPainter עם סגנון התווית כולל ההדגשה + ריפוד + אייקון + הריווח של FilledButton.icon); שני הכפתורים משתמשים בו. אין הגדרה חדשה.
ענף: fix/action-bar-narrow-overflow-7967 @ 251cb6c42 (3 קומיטים מעל upstream/dev a1ec75174: בדיקה 6a1bb5218, תיקון e0df57eab, ריפוד חוזר לבנייה לשמירת baseline של ui_lint 251cb6c42).
כותרת PR: תיקון issue #7967 — כפתור "ביאור הלכה" מצהיר בסרגל את רוחבו האמיתי. Fixes #7967.
fail-on-base: הבדיקה החדשה (12 מקרים, רוחב מוצהר = רוחב בפועל ±1) לא מתקמפלת על dev (אין חישוב). שחזור ה-9.4 עצמו לא נעשה בבדיקה (גופן הבדיקות אחיד ולכן לא מראה את ההבדל בהדגשה) — הוא מהדיווח באפליקציה האמיתית.
בדיקות -j 1 (35 נתיבים: responsive_action_bar, widgets/controls, bar_split_button, app_top_bar_merged_menu, ui_lint_test, text_book/companion, כל מי שמייבא text_book_screen.dart): ענף 710/~1; dev 698/~1.
ריצה רחבה יותר (כל test/widgets + ייבואים, 58 נתיבים) נעצרה בגלל זמן הריצה; עד העצירה: ענף 3471/~4/-3, dev 3478/~4/-1 — ה-2 הנוספים היו ui_lint_test (מפתח baseline) ותוקנו בקומיט 251cb6c42 (ui_lint_test עובר אחריו); השלישי (fixtures/clean_uil_024.dart, לא קובץ בדיקה) זהה ב-dev.
analyze/format נקיים; ui_lint CLI 0 הפרות חדשות; baseline לא השתנה.
התנגשויות: merge-tree מול dev נקי; אין התנגשות חדשה מול ה-PR-ים הפתוחים (3036, 6220, 7528, 7956 נוגעים באותם קבצים בלי התנגשות חדשה).
REAL SHOTS NEEDED (מצבים ב-BODY): משנה ברורה סימן א משולב, טור צר — לפני גלישה, אחרי כפתור עובר ל"עוד".
