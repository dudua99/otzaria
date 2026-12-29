READY
ANDROID-LOCAL-CHECK: Android (API 34, emulator or device), RTL, Hebrew UI, regular and compact density. Open a PDF and go 3→5→7→9. Tap at the edges of the back button (start edge, top, bottom, next to the divider) and at the edges of its arrow: every tap must act (back / list). Do the same in a text book (reader-back-location). Look at the bar width and the pill height (48) next to the 40/36 circles of plain icon buttons.
QA עצמאי (סשן 00-B, לא הכותב). ענף fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a, בלי קומיטים חדשים.
כותרת ה-PR: תיקון issue #8234 — רשימת מיקומים קודמים בכפתור החזרה של PDF. השורה בגוף ה-PR: Fixes #8234 (ה-issue פתוח, ואין PR פתוח אחר עליו).
כישלון על dev, נבדק בנפרד: בבדיקת שטח המגע, אחרי שהוסרו בדיקות הרוחב שתלויות ב-API, 8 מקרי המגע נכשלים בשלב הלחיצה (Expected 1, Actual 0) ו-12 מקרי המחשב עוברים. בענף כל 21 עוברות. pdf_page_keys_test של הענף על dev: 34 עוברות ו-2 נכשלות, והן החץ של #8234 והסף של 320, שהשתנה בכוונה.
סוויטה (-j 1) על 30 קבצים קשורים תחת test/: בענף 932 עוברות, 0 נכשלות, 0 מדולגות. ב-dev, על 29 קבצים: 906, 0, 0.
analyze ו-format נקיים על 18 קבצים. ui_lint: אין הפרות חדשות, ה-baseline לא השתנה. merge-tree מול dev 4cadac8d8 נקי (dev התקדם ב-17 קומיטים, אין צורך במיזוג). מול 54 PR-ים פתוחים אין התנגשות חדשה.
שורש: BarSplitButton בנה כל חלק בגודל קבוע גם במגע, ו-BarButton.icon ב-padded תופס 48. התיקון נמצא ברכיב עצמו. takePreviousAt נבדק: סדר ה-forward זהה לכמה חזרות ברצף, ורשימה ישנה לא מזיזה. PdfReadingLocation הוא Equatable.
בדיקות של Y-PLONI: רצף מהיר (התפריט פתוח וההיסטוריה משתנה) — הבחירה לא מבוצעת: ב-PDF דרך takePreviousAt, ובטקסט דרך identical ו-goBackTo(snapshot). העלות לאחרים: כל כפתור מפוצל במגע גדל מ-67/61 ל-101, ולכן בטלפון כפתורים עוברים ל"עוד" מוקדם יותר. זה כתוב עכשיו במדויק ב"להחלטת המתחזקים".
הסתייגות, לבעלים: הדרישה "בלי להזיז את שאר הכפתורים" (notes/new29.md) לא מתקיימת. זה בלתי אפשרי עם שני חלקים של 48. החלופה (כפתור אחד של 48 במגע, והרשימה בלחיצה ארוכה) כתובה ב-BODY ולא מומשה. זו החלטת מתחזקים, לא באג.
#8331: לא נדרש לקוד הזה. זה נכון.
צילומים: חסרים צילומי אמת (ההערה REAL SHOTS NEEDED נשארה ב-BODY): Linux לפני/אחרי על dev החדש, ו-Android.
