READY
ענף: fix/scrollbar-label-tooltip-theme-7728, ראש 75808b124a, 2 קומיטים מעל upstream/dev 796a8aa69 (בדיקה, תיקון).
כותרת PR: תיקון issue #7728 — תווית המיקום בסרגל הגלילה בעיצוב בועות המידע
שורש: bf8bd1ecb0 בנה את התווית עם inverseSurface/onInverseSurface קבועים. 04cf9cc78c העביר את בועות המידע ל-tooltipTheme בהיר, והתווית לא עודכנה.
תיקון: decoration מ-tooltipTheme.decoration, וטקסט bodySmall ממוזג עם tooltipTheme.textStyle (w500 נשמר). 5 שורות נוספו ו-11 נמחקו, ושני imports הוסרו.
בדיקה חדשה: scrollbar_target_label_test, 2 בדיקות (בהיר וכהה). בבסיס 0/2, בענף 2/2.
חבילה קשורה (19 קבצים, -j 1): בענף 227/0, בבסיס 225/2 (הבדיקה החדשה).
analyze ו-format נקיים, ui_lint --check תקין. אין "תאומים": אין עוד תווית צפה שבונה צבעים הפוכים בעצמה (נבדק inverseSurface ב-lib; נמצאו רק שכבת דיאגנוסטיקה ו-theme ל-JS).
קונפליקטים: merge-tree נקי מול dev. אף אחד מ-67 ה-PR הפתוחים לא נוגע בקובץ.
צילומים אמיתיים: qa-shots/7728-real @ b67945757 (Linux Xvfb, v41, DPR 2), בהיר וכהה, לפני ואחרי. מחוץ לאזור התווית 0 פיקסלים שונים. כל צילום נבדק בלוג של עץ הווידג'טים (צבעי רקע, מסגרת וטקסט). הלוג ובדיקת הצילום ב-shots_7728_test.dart כאן.
לפני: רקע inverseSurface. אחרי: surfaceContainerHigh + מסגרת קו האזורים + צבע onSurface, בדיוק כמו בועות המידע.
אין הגדרה חדשה. בדיקה מקומית ב-Windows: לא נדרשת (שינוי theme בלבד).
